import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter101/src/data/discovery_repository.dart';
import 'package:flutter101/src/data/swipe_local_storage.dart';
import 'package:flutter101/src/domain/models/swipe_profile.dart';
import 'package:flutter101/src/logic/discovery_state.dart';

final discoveryRepositoryProvider = Provider<DiscoveryRepository>((ref) {
  return DiscoveryRepository();
});

final swipeLocalStorageProvider = Provider<SwipeLocalStorage>((ref) {
  return SwipeLocalStorage();
});

final discoveryNotifierProvider =
    StateNotifierProvider<DiscoveryNotifier, DiscoveryState>((ref) {
      final notifier = DiscoveryNotifier(
        repository: ref.read(discoveryRepositoryProvider),
        localStorage: ref.read(swipeLocalStorageProvider),
      );
      notifier.initialize();
      return notifier;
    });

final visibleDeckProvider = Provider<List<SwipeProfile>>((ref) {
  final state = ref.watch(discoveryNotifierProvider);

  return state.allProfiles
      .where((profile) {
        if (state.swipedIds.contains(profile.id)) {
          return false;
        }

        if (state.onlyOnline && !profile.isOnline) {
          return false;
        }

        if (profile.distanceKm > state.maxDistanceKm) {
          return false;
        }

        switch (state.filter) {
          case DiscoverFilter.all:
            return true;
          case DiscoverFilter.nearby:
            return profile.distanceKm <= 6;
          case DiscoverFilter.creatives:
            return profile.vibes.contains('Art') ||
                profile.vibes.contains('Music');
          case DiscoverFilter.gamers:
            return profile.vibes.contains('Gaming');
        }
      })
      .toList(growable: false);
});

final topProfileProvider = Provider<SwipeProfile?>((ref) {
  final deck = ref.watch(visibleDeckProvider);
  if (deck.isEmpty) {
    return null;
  }
  return deck.first;
});

final secondProfileProvider = Provider<SwipeProfile?>((ref) {
  final deck = ref.watch(visibleDeckProvider);
  if (deck.length < 2) {
    return null;
  }
  return deck[1];
});

final matchesProvider = Provider<List<SwipeProfile>>((ref) {
  final state = ref.watch(discoveryNotifierProvider);

  final matches = state.allProfiles
      .where((profile) => state.matchedIds.contains(profile.id))
      .toList(growable: false);

  return matches.reversed.toList(growable: false);
});

class DiscoveryNotifier extends StateNotifier<DiscoveryState> {
  DiscoveryNotifier({
    required DiscoveryRepository repository,
    required SwipeLocalStorage localStorage,
  }) : _repository = repository,
       _localStorage = localStorage,
       super(const DiscoveryState());

  final DiscoveryRepository _repository;
  final SwipeLocalStorage _localStorage;
  final List<_SwipeRecord> _history = <_SwipeRecord>[];

  static const int teachStepCount = 11;

  Future<void> initialize() async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final initialProfiles = await _repository.fetchInitialProfiles();
      final saved = await _localStorage.load();
      _history.clear();

      state = state.copyWith(
        isLoading: false,
        allProfiles: initialProfiles,
        swipedIds: <String>{...saved.likedIds, ...saved.passedIds},
        likedIds: saved.likedIds,
        passedIds: saved.passedIds,
        matchedIds: saved.matchedIds,
        onlyOnline: saved.onlyOnline,
        maxDistanceKm: saved.maxDistanceKm.clamp(2, 50),
        teachStep: saved.teachStep.clamp(0, teachStepCount - 1),
        profileNote: saved.profileNote,
        canUndo: false,
      );
    } catch (error) {
      state = state.copyWith(
        isLoading: false,
        error: 'Could not load discovery feed: $error',
      );
    }
  }

  Future<void> loadMore() async {
    if (state.isLoadingMore) {
      return;
    }

    state = state.copyWith(isLoadingMore: true);

    try {
      final nextPage = state.page + 1;
      final extra = await _repository.fetchMoreProfiles(nextPage);

      state = state.copyWith(
        isLoadingMore: false,
        page: nextPage,
        allProfiles: <SwipeProfile>[...state.allProfiles, ...extra],
      );
    } catch (_) {
      state = state.copyWith(isLoadingMore: false);
    }
  }

  void swipeLeft(SwipeProfile profile) {
    if (state.swipedIds.contains(profile.id)) {
      return;
    }

    final swiped = <String>{...state.swipedIds, profile.id};
    final passed = <String>{...state.passedIds, profile.id};
    _history.add(
      _SwipeRecord(
        profileId: profile.id,
        action: _SwipeAction.pass,
        addedMatch: false,
      ),
    );

    state = state.copyWith(
      swipedIds: swiped,
      passedIds: passed,
      canUndo: _history.isNotEmpty,
    );
    _persist();
  }

  void swipeRight(SwipeProfile profile) {
    if (state.swipedIds.contains(profile.id)) {
      return;
    }

    final wasMatchedBefore = state.matchedIds.contains(profile.id);
    final swiped = <String>{...state.swipedIds, profile.id};
    final liked = <String>{...state.likedIds, profile.id};
    final didMatch = _isAutoMatch(profile);
    final matched = didMatch
        ? <String>{...state.matchedIds, profile.id}
        : state.matchedIds;
    _history.add(
      _SwipeRecord(
        profileId: profile.id,
        action: _SwipeAction.like,
        addedMatch: didMatch && !wasMatchedBefore,
      ),
    );

    state = state.copyWith(
      swipedIds: swiped,
      likedIds: liked,
      matchedIds: matched,
      canUndo: _history.isNotEmpty,
    );
    _persist();
  }

  void superLike(SwipeProfile profile) {
    if (state.swipedIds.contains(profile.id)) {
      return;
    }

    final wasMatchedBefore = state.matchedIds.contains(profile.id);
    final swiped = <String>{...state.swipedIds, profile.id};
    final liked = <String>{...state.likedIds, profile.id};
    final matched = <String>{...state.matchedIds, profile.id};
    _history.add(
      _SwipeRecord(
        profileId: profile.id,
        action: _SwipeAction.superLike,
        addedMatch: !wasMatchedBefore,
      ),
    );

    state = state.copyWith(
      swipedIds: swiped,
      likedIds: liked,
      matchedIds: matched,
      canUndo: _history.isNotEmpty,
    );
    _persist();
  }

  void undoLastSwipe() {
    if (_history.isEmpty) {
      return;
    }

    final last = _history.removeLast();
    final swiped = <String>{...state.swipedIds}..remove(last.profileId);
    final liked = <String>{...state.likedIds};
    final passed = <String>{...state.passedIds};
    final matched = <String>{...state.matchedIds};

    switch (last.action) {
      case _SwipeAction.pass:
        passed.remove(last.profileId);
        break;
      case _SwipeAction.like:
      case _SwipeAction.superLike:
        liked.remove(last.profileId);
        break;
    }

    if (last.addedMatch) {
      matched.remove(last.profileId);
    }

    state = state.copyWith(
      swipedIds: swiped,
      likedIds: liked,
      passedIds: passed,
      matchedIds: matched,
      canUndo: _history.isNotEmpty,
    );
    _persist();
  }

  void setFilter(DiscoverFilter next) {
    if (state.filter == next) {
      return;
    }

    state = state.copyWith(filter: next);
  }

  void setOnlyOnline(bool next) {
    state = state.copyWith(onlyOnline: next);
    _persist();
  }

  void setMaxDistance(double next) {
    state = state.copyWith(maxDistanceKm: next);
    _persist();
  }

  void updateProfileNote(String note) {
    state = state.copyWith(profileNote: note);
    _persist();
  }

  void goTeachStep(int index) {
    state = state.copyWith(
      teachStep: index.clamp(0, teachStepCount - 1).toInt(),
    );
    _persist();
  }

  void nextTeachStep() {
    if (state.teachStep >= teachStepCount - 1) {
      return;
    }
    state = state.copyWith(teachStep: state.teachStep + 1);
    _persist();
  }

  void previousTeachStep() {
    if (state.teachStep <= 0) {
      return;
    }
    state = state.copyWith(teachStep: state.teachStep - 1);
    _persist();
  }

  Future<void> clearAllProgress() async {
    _history.clear();

    state = state.copyWith(
      swipedIds: <String>{},
      likedIds: <String>{},
      passedIds: <String>{},
      matchedIds: <String>{},
      onlyOnline: false,
      maxDistanceKm: 25,
      teachStep: 0,
      profileNote: '',
      filter: DiscoverFilter.all,
      canUndo: false,
    );

    await _localStorage.clear();
  }

  bool _isAutoMatch(SwipeProfile profile) {
    final hash = profile.id.codeUnits.fold<int>(0, (sum, entry) => sum + entry);
    return hash % 3 == 0;
  }

  void _persist() {
    final snapshot = SwipeSavedState(
      likedIds: state.likedIds,
      passedIds: state.passedIds,
      matchedIds: state.matchedIds,
      onlyOnline: state.onlyOnline,
      maxDistanceKm: state.maxDistanceKm,
      teachStep: state.teachStep,
      profileNote: state.profileNote,
    );

    unawaited(_localStorage.save(snapshot));
  }
}

enum _SwipeAction { pass, like, superLike }

class _SwipeRecord {
  const _SwipeRecord({
    required this.profileId,
    required this.action,
    required this.addedMatch,
  });

  final String profileId;
  final _SwipeAction action;
  final bool addedMatch;
}
