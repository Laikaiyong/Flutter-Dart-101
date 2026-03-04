import 'dart:math';

import 'package:flutter101/src/domain/models/swipe_profile.dart';

class ProfileMediaBundle {
  const ProfileMediaBundle({
    required this.imageUrls,
    required this.videoUrls,
    required this.audioUrls,
  });

  final List<String> imageUrls;
  final List<String> videoUrls;
  final List<String> audioUrls;
}

ProfileMediaBundle generateRandomMediaBundle(
  SwipeProfile profile, {
  int? seed,
}) {
  final random = Random(
    (seed ?? DateTime.now().millisecondsSinceEpoch) ^ profile.id.hashCode,
  );

  final imageUrls = List<String>.generate(4, (index) {
    final randomSeed = random.nextInt(999999);
    return 'https://picsum.photos/seed/${profile.id}_${index}_$randomSeed/900/600';
  });

  // Prefer Flutter-hosted demo assets because they are usually CORS-friendly
  // and encoded in a way that works across supported mobile/web/macOS targets.
  const videoPool = <String>[
    'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
    'https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4',
    'https://samplelib.com/lib/preview/mp4/sample-10s.mp4',
    'https://samplelib.com/lib/preview/mp4/sample-15s.mp4',
  ];

  const audioPool = <String>[
    'https://samplelib.com/lib/preview/mp3/sample-3s.mp3',
    'https://samplelib.com/lib/preview/mp3/sample-6s.mp3',
    'https://samplelib.com/lib/preview/mp3/sample-9s.mp3',
    'https://samplelib.com/lib/preview/mp3/sample-12s.mp3',
    'https://samplelib.com/lib/preview/mp3/sample-15s.mp3',
  ];

  final shuffled = videoPool.toList()..shuffle(random);
  final shuffledAudio = audioPool.toList()..shuffle(random);

  return ProfileMediaBundle(
    imageUrls: imageUrls,
    videoUrls: shuffled.take(2).toList(growable: false),
    audioUrls: shuffledAudio.take(2).toList(growable: false),
  );
}
