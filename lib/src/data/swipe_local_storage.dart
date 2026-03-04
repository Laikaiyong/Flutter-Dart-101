import 'package:shared_preferences/shared_preferences.dart';

class SwipeSavedState {
  const SwipeSavedState({
    required this.likedIds,
    required this.passedIds,
    required this.matchedIds,
    required this.onlyOnline,
    required this.maxDistanceKm,
    required this.teachStep,
    required this.profileNote,
  });

  final Set<String> likedIds;
  final Set<String> passedIds;
  final Set<String> matchedIds;
  final bool onlyOnline;
  final double maxDistanceKm;
  final int teachStep;
  final String profileNote;

  factory SwipeSavedState.empty() {
    return const SwipeSavedState(
      likedIds: <String>{},
      passedIds: <String>{},
      matchedIds: <String>{},
      onlyOnline: false,
      maxDistanceKm: 25,
      teachStep: 0,
      profileNote: '',
    );
  }
}

class SwipeLocalStorage {
  static const _likedIdsKey = 'swipe_liked_ids';
  static const _passedIdsKey = 'swipe_passed_ids';
  static const _matchedIdsKey = 'swipe_matched_ids';
  static const _onlyOnlineKey = 'swipe_only_online';
  static const _maxDistanceKey = 'swipe_max_distance';
  static const _teachStepKey = 'swipe_teach_step';
  static const _profileNoteKey = 'swipe_profile_note';

  Future<SwipeSavedState> load() async {
    final prefs = await SharedPreferences.getInstance();

    return SwipeSavedState(
      likedIds: (prefs.getStringList(_likedIdsKey) ?? const <String>[]).toSet(),
      passedIds: (prefs.getStringList(_passedIdsKey) ?? const <String>[])
          .toSet(),
      matchedIds: (prefs.getStringList(_matchedIdsKey) ?? const <String>[])
          .toSet(),
      onlyOnline: prefs.getBool(_onlyOnlineKey) ?? false,
      maxDistanceKm: prefs.getDouble(_maxDistanceKey) ?? 25,
      teachStep: prefs.getInt(_teachStepKey) ?? 0,
      profileNote: prefs.getString(_profileNoteKey) ?? '',
    );
  }

  Future<void> save(SwipeSavedState state) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_likedIdsKey, state.likedIds.toList());
    await prefs.setStringList(_passedIdsKey, state.passedIds.toList());
    await prefs.setStringList(_matchedIdsKey, state.matchedIds.toList());
    await prefs.setBool(_onlyOnlineKey, state.onlyOnline);
    await prefs.setDouble(_maxDistanceKey, state.maxDistanceKm);
    await prefs.setInt(_teachStepKey, state.teachStep);
    await prefs.setString(_profileNoteKey, state.profileNote);
  }

  Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_likedIdsKey);
    await prefs.remove(_passedIdsKey);
    await prefs.remove(_matchedIdsKey);
    await prefs.remove(_onlyOnlineKey);
    await prefs.remove(_maxDistanceKey);
    await prefs.remove(_teachStepKey);
    await prefs.remove(_profileNoteKey);
  }
}
