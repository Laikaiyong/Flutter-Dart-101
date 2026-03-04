import 'package:freezed_annotation/freezed_annotation.dart';

part 'swipe_profile.freezed.dart';

@freezed
sealed class SwipeProfile with _$SwipeProfile {
  const SwipeProfile._();

  const factory SwipeProfile({
    required String id,
    required String name,
    required int age,
    required int distanceKm,
    required String bio,
    required List<String> vibes,
    required String avatarEmoji,
    required bool isOnline,
  }) = _SwipeProfile;
}
