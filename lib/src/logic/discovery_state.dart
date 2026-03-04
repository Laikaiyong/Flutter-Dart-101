import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter101/src/domain/models/swipe_profile.dart';

part 'discovery_state.freezed.dart';

enum DiscoverFilter { all, nearby, creatives, gamers }

extension DiscoverFilterX on DiscoverFilter {
  String get label {
    switch (this) {
      case DiscoverFilter.all:
        return 'All vibes';
      case DiscoverFilter.nearby:
        return 'Nearby';
      case DiscoverFilter.creatives:
        return 'Creatives';
      case DiscoverFilter.gamers:
        return 'Gamers';
    }
  }
}

@freezed
sealed class DiscoveryState with _$DiscoveryState {
  const DiscoveryState._();

  const factory DiscoveryState({
    @Default(true) bool isLoading,
    @Default(false) bool isLoadingMore,
    String? error,
    @Default(<SwipeProfile>[]) List<SwipeProfile> allProfiles,
    @Default(<String>{}) Set<String> swipedIds,
    @Default(<String>{}) Set<String> likedIds,
    @Default(<String>{}) Set<String> passedIds,
    @Default(<String>{}) Set<String> matchedIds,
    @Default(false) bool onlyOnline,
    @Default(25) double maxDistanceKm,
    @Default(DiscoverFilter.all) DiscoverFilter filter,
    @Default(0) int teachStep,
    @Default('') String profileNote,
    @Default(0) int page,
    @Default(false) bool canUndo,
  }) = _DiscoveryState;
}
