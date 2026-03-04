import 'dart:async';

import 'package:flutter101/src/domain/models/swipe_profile.dart';

class DiscoveryRepository {
  Future<List<SwipeProfile>> fetchInitialProfiles() async {
    await Future<void>.delayed(const Duration(milliseconds: 350));
    return _seedProfiles;
  }

  Future<List<SwipeProfile>> fetchMoreProfiles(int page) async {
    await Future<void>.delayed(const Duration(milliseconds: 700));

    return List<SwipeProfile>.generate(6, (index) {
      final id = 'extra_${page}_$index';
      final age = 20 + ((page + index) % 9);
      final distance = 2 + ((page * 3 + index) % 20);
      final allVibes = <String>[
        'Music',
        'Cafe',
        'Gym',
        'Gaming',
        'Art',
        'Travel',
      ];
      final vibeA = allVibes[(page + index) % allVibes.length];
      final vibeB = allVibes[(page + index + 2) % allVibes.length];
      final emojiPool = <String>['🎧', '🎮', '📸', '🏄', '🎨', '☕'];

      return SwipeProfile(
        id: id,
        name: 'Vibe ${page + 1}-$index',
        age: age,
        distanceKm: distance,
        bio: 'Late-night playlists, spontaneous plans, and good energy only.',
        vibes: <String>[vibeA, vibeB],
        avatarEmoji: emojiPool[(page + index) % emojiPool.length],
        isOnline: (page + index).isEven,
      );
    });
  }

  static const List<SwipeProfile> _seedProfiles = <SwipeProfile>[
    SwipeProfile(
      id: 'p_ava',
      name: 'Ava',
      age: 22,
      distanceKm: 4,
      bio: 'Street photography, sushi runs, and rooftop sunsets.',
      vibes: <String>['Art', 'Travel', 'Cafe'],
      avatarEmoji: '📸',
      isOnline: true,
    ),
    SwipeProfile(
      id: 'p_zayn',
      name: 'Zayn',
      age: 24,
      distanceKm: 6,
      bio: 'Indie gigs, basketball, and trying every matcha spot.',
      vibes: <String>['Music', 'Sport', 'Cafe'],
      avatarEmoji: '🏀',
      isOnline: true,
    ),
    SwipeProfile(
      id: 'p_nova',
      name: 'Nova',
      age: 21,
      distanceKm: 10,
      bio: 'PC gaming nights and city walks at 2AM.',
      vibes: <String>['Gaming', 'Nightlife', 'Memes'],
      avatarEmoji: '🎮',
      isOnline: false,
    ),
    SwipeProfile(
      id: 'p_mia',
      name: 'Mia',
      age: 23,
      distanceKm: 8,
      bio: 'Pilates, playlists, and vintage camera hunts.',
      vibes: <String>['Gym', 'Music', 'Art'],
      avatarEmoji: '🎧',
      isOnline: true,
    ),
    SwipeProfile(
      id: 'p_rex',
      name: 'Rex',
      age: 25,
      distanceKm: 14,
      bio: 'Startup chaos by day, beach volleyball by sunset.',
      vibes: <String>['Tech', 'Sport', 'Travel'],
      avatarEmoji: '🏄',
      isOnline: false,
    ),
    SwipeProfile(
      id: 'p_ella',
      name: 'Ella',
      age: 22,
      distanceKm: 3,
      bio: 'Poetry slam nights and spontaneous karaoke battles.',
      vibes: <String>['Music', 'Art', 'Nightlife'],
      avatarEmoji: '🎤',
      isOnline: true,
    ),
    SwipeProfile(
      id: 'p_jay',
      name: 'Jay',
      age: 24,
      distanceKm: 11,
      bio: 'Coffee snob, board game host, and weekend hiker.',
      vibes: <String>['Cafe', 'Gaming', 'Travel'],
      avatarEmoji: '☕',
      isOnline: false,
    ),
    SwipeProfile(
      id: 'p_kiara',
      name: 'Kiara',
      age: 20,
      distanceKm: 5,
      bio: 'Digital art drops and K-drama marathons.',
      vibes: <String>['Art', 'Movies', 'Music'],
      avatarEmoji: '🎨',
      isOnline: true,
    ),
  ];
}
