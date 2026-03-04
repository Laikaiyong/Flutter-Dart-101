import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter101/src/app/app_keys.dart';
import 'package:flutter101/src/domain/models/profile_media_bundle.dart';
import 'package:flutter101/src/domain/models/swipe_profile.dart';
import 'package:flutter101/src/ui/pages/chat_page.dart';
import 'package:flutter101/src/ui/pages/pdf_lesson_page.dart';
import 'package:just_audio/just_audio.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:video_player/video_player.dart';

class ProfileDetailPage extends StatefulWidget {
  const ProfileDetailPage({super.key, required this.profile});

  final SwipeProfile profile;

  @override
  State<ProfileDetailPage> createState() => _ProfileDetailPageState();
}

class _ProfileDetailPageState extends State<ProfileDetailPage> {
  static const List<_PdfLesson> _pdfLessons = <_PdfLesson>[
    _PdfLesson(
      title: 'Flutter Layout Quick Notes',
      url:
          'https://www.w3.org/WAI/ER/tests/xhtml/testfiles/resources/pdf/dummy.pdf',
    ),
    _PdfLesson(
      title: 'Dart Practice Sheet',
      url: 'https://www.orimi.com/pdf-test.pdf',
    ),
  ];

  final PageController _pageController = PageController();

  late ProfileMediaBundle _media;
  int _imageIndex = 0;
  int _selectedVideoIndex = 0;
  int _selectedAudioIndex = 0;
  String? _activeVideoUrl;

  VideoPlayerController? _videoController;
  bool _videoInitializing = true;
  String? _videoError;

  AudioPlayer? _audioPlayer;
  StreamSubscription<PlayerState>? _audioStateSub;
  StreamSubscription<Duration>? _audioPositionSub;
  StreamSubscription<Duration?>? _audioDurationSub;
  bool _audioInitializing = true;
  bool _audioReady = false;
  bool _audioPlaying = false;
  Duration _audioPosition = Duration.zero;
  Duration _audioDuration = Duration.zero;
  String? _audioError;

  static const List<String> _fallbackVideoUrls = <String>[
    'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
    'https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4',
  ];

  @override
  void initState() {
    super.initState();
    _media = generateRandomMediaBundle(widget.profile);
    unawaited(_prepareMediaPlayers());
  }

  @override
  void dispose() {
    _pageController.dispose();
    unawaited(_audioStateSub?.cancel());
    unawaited(_audioPositionSub?.cancel());
    unawaited(_audioDurationSub?.cancel());
    unawaited(_audioPlayer?.dispose());
    unawaited(_videoController?.dispose());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final profile = widget.profile;

    return Scaffold(
      appBar: AppBar(
        title: Text('${profile.name} profile'),
        actions: <Widget>[
          IconButton(
            onPressed: _regenerateMedia,
            icon: const Icon(Icons.refresh),
            tooltip: 'Regenerate random media',
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: <Widget>[
          Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      CircleAvatar(
                        radius: 26,
                        child: Text(
                          profile.avatarEmoji,
                          style: const TextStyle(fontSize: 24),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              '${profile.name}, ${profile.age}',
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            Text('${profile.distanceKm} km away'),
                          ],
                        ),
                      ),
                      Chip(label: Text(profile.isOnline ? 'Online' : 'Away')),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(profile.bio),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: profile.vibes
                        .map((vibe) => Chip(label: Text(vibe)))
                        .toList(growable: false),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    'Profile media (random image + video + audio)',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 220,
                    child: PageView.builder(
                      controller: _pageController,
                      itemCount: _media.imageUrls.length,
                      onPageChanged: (index) {
                        setState(() => _imageIndex = index);
                      },
                      itemBuilder: (context, index) {
                        final imageUrl = _media.imageUrls[index];
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: Stack(
                              fit: StackFit.expand,
                              children: <Widget>[
                                Image.network(
                                  imageUrl,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, _, _) {
                                    return Container(
                                      color: const Color(0xFFE2E8F0),
                                      child: const Center(
                                        child: Icon(
                                          Icons.broken_image_outlined,
                                        ),
                                      ),
                                    );
                                  },
                                ),
                                Container(
                                  decoration: const BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: <Color>[
                                        Colors.transparent,
                                        Color(0xA0000000),
                                      ],
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                    ),
                                  ),
                                ),
                                Positioned(
                                  left: 10,
                                  bottom: 10,
                                  child: Text(
                                    'Image ${index + 1}',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: <Widget>[
                      ...List<Widget>.generate(_media.imageUrls.length, (
                        index,
                      ) {
                        final selected = _imageIndex == index;
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 180),
                          margin: const EdgeInsets.only(right: 6),
                          width: selected ? 18 : 8,
                          height: 8,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(999),
                            color: selected
                                ? Theme.of(context).colorScheme.primary
                                : const Color(0xFFCBD5E1),
                          ),
                        );
                      }),
                      const Spacer(),
                      Text('${_imageIndex + 1}/${_media.imageUrls.length}'),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Video preview',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: List<Widget>.generate(_media.videoUrls.length, (
                      index,
                    ) {
                      return ChoiceChip(
                        label: Text('Video ${index + 1}'),
                        selected: _selectedVideoIndex == index,
                        onSelected: (_) => _switchVideo(index),
                      );
                    }),
                  ),
                  const SizedBox(height: 8),
                  _buildVideoPanel(context),
                  const SizedBox(height: 12),
                  Text(
                    'Audio preview',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: List<Widget>.generate(_media.audioUrls.length, (
                      index,
                    ) {
                      return ChoiceChip(
                        label: Text('Audio ${index + 1}'),
                        selected: _selectedAudioIndex == index,
                        onSelected: (_) => _switchAudio(index),
                      );
                    }),
                  ),
                  const SizedBox(height: 8),
                  _buildAudioPanel(context),
                  const SizedBox(height: 10),
                  Text(
                    'Video URLs',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  const SizedBox(height: 4),
                  ..._media.videoUrls.map(
                    (url) => ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.play_circle_outline),
                      title: const Text('Random video URL'),
                      subtitle: Text(
                        url,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      trailing: PopupMenuButton<_LinkAction>(
                        tooltip: 'Link actions',
                        onSelected: (action) {
                          switch (action) {
                            case _LinkAction.open:
                              _openLink(url);
                            case _LinkAction.share:
                              _shareLink(url);
                          }
                        },
                        itemBuilder: (_) => const <PopupMenuEntry<_LinkAction>>[
                          PopupMenuItem<_LinkAction>(
                            value: _LinkAction.open,
                            child: Text('Open link'),
                          ),
                          PopupMenuItem<_LinkAction>(
                            value: _LinkAction.share,
                            child: Text('Share link'),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Audio URLs',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  const SizedBox(height: 4),
                  ..._media.audioUrls.map(
                    (url) => ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.audiotrack_outlined),
                      title: const Text('Random audio URL'),
                      subtitle: Text(
                        url,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      trailing: PopupMenuButton<_LinkAction>(
                        tooltip: 'Link actions',
                        onSelected: (action) {
                          switch (action) {
                            case _LinkAction.open:
                              _openLink(url);
                            case _LinkAction.share:
                              _shareLink(url);
                          }
                        },
                        itemBuilder: (_) => const <PopupMenuEntry<_LinkAction>>[
                          PopupMenuItem<_LinkAction>(
                            value: _LinkAction.open,
                            child: Text('Open link'),
                          ),
                          PopupMenuItem<_LinkAction>(
                            value: _LinkAction.share,
                            child: Text('Share link'),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: <Widget>[
                      FilledButton.tonalIcon(
                        onPressed: _openChat,
                        icon: const Icon(Icons.chat_bubble_outline),
                        label: const Text('Open chat with this profile'),
                      ),
                      FilledButton.tonalIcon(
                        key: AppKeys.profileOpenPdfButton,
                        onPressed: _openPdfLesson,
                        icon: const Icon(Icons.picture_as_pdf_outlined),
                        label: const Text('Open PDF lesson'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    'Learning in context',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  const Text('Components used on this page:'),
                  const SizedBox(height: 4),
                  const Text(
                    '- PageView + Image.network\n'
                    '- VideoPlayer + progress indicator\n'
                    '- Audio player + seek slider\n'
                    '- PDF viewer route\n'
                    '- ListTile, Chip, Wrap, and buttons',
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Basic logic sample: distance category = ${_distanceBucket(profile.distanceKm)}',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVideoPanel(BuildContext context) {
    if (_videoInitializing) {
      return const SizedBox(
        height: 200,
        child: Center(child: CircularProgressIndicator()),
      );
    }

    if (_videoError != null || _videoController == null) {
      return Container(
        height: 120,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(_videoError ?? 'Video preview unavailable.'),
      );
    }

    final controller = _videoController!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        AspectRatio(
          aspectRatio: controller.value.aspectRatio == 0
              ? (16 / 9)
              : controller.value.aspectRatio,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: VideoPlayer(controller),
          ),
        ),
        VideoProgressIndicator(controller, allowScrubbing: true),
        const SizedBox(height: 8),
        Row(
          children: <Widget>[
            FilledButton.tonalIcon(
              key: AppKeys.profileToggleVideoButton,
              onPressed: () async {
                if (controller.value.isPlaying) {
                  await controller.pause();
                } else {
                  await controller.play();
                }
                if (!mounted) {
                  return;
                }
                setState(() {});
              },
              icon: Icon(
                controller.value.isPlaying ? Icons.pause : Icons.play_arrow,
              ),
              label: Text(controller.value.isPlaying ? 'Pause' : 'Play'),
            ),
            const SizedBox(width: 8),
            OutlinedButton.icon(
              onPressed: () async {
                await controller.seekTo(Duration.zero);
                if (!mounted) {
                  return;
                }
                setState(() {});
              },
              icon: const Icon(Icons.replay),
              label: const Text('Restart'),
            ),
          ],
        ),
        if (_activeVideoUrl != null) ...<Widget>[
          const SizedBox(height: 4),
          Text(
            _activeVideoUrl!,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ],
    );
  }

  Widget _buildAudioPanel(BuildContext context) {
    if (_audioInitializing) {
      return const SizedBox(
        height: 64,
        child: Center(child: CircularProgressIndicator()),
      );
    }

    if (!_audioReady || _audioPlayer == null || _audioError != null) {
      return Container(
        height: 64,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(_audioError ?? 'Audio preview unavailable.'),
      );
    }

    final durationMs = math.max(1, _audioDuration.inMilliseconds);
    final positionMs = math.min(_audioPosition.inMilliseconds, durationMs);

    return Column(
      children: <Widget>[
        Slider(
          value: positionMs.toDouble(),
          min: 0,
          max: durationMs.toDouble(),
          onChanged: (value) {
            _audioPlayer!.seek(Duration(milliseconds: value.round()));
          },
        ),
        Row(
          children: <Widget>[
            FilledButton.tonalIcon(
              key: AppKeys.profileToggleAudioButton,
              onPressed: () async {
                if (_audioPlaying) {
                  await _audioPlayer!.pause();
                } else {
                  await _audioPlayer!.play();
                }
              },
              icon: Icon(_audioPlaying ? Icons.pause : Icons.play_arrow),
              label: Text(_audioPlaying ? 'Pause' : 'Play'),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                '${_formatDuration(_audioPosition)} / ${_formatDuration(_audioDuration)}',
                textAlign: TextAlign.end,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Future<void> _prepareMediaPlayers() async {
    await _initializeVideo(_media.videoUrls[_selectedVideoIndex]);
    await _initializeAudio(_media.audioUrls[_selectedAudioIndex]);
  }

  Future<void> _initializeVideo(String url) async {
    final previous = _videoController;
    _videoController = null;
    if (previous != null) {
      await previous.dispose();
    }

    if (mounted) {
      setState(() {
        _videoInitializing = true;
        _videoError = null;
      });
    }

    final candidates = <String>{
      url,
      ..._media.videoUrls.where((entry) => entry != url),
      ..._fallbackVideoUrls,
    };

    String? lastError;

    for (final candidate in candidates) {
      final controller = VideoPlayerController.networkUrl(Uri.parse(candidate));

      try {
        await controller.initialize();
        if (!mounted) {
          await controller.dispose();
          return;
        }

        setState(() {
          _videoController = controller;
          _videoInitializing = false;
          _videoError = null;
          _activeVideoUrl = candidate;
        });
        return;
      } catch (error) {
        lastError = '$error';
        await controller.dispose();
      }
    }

    if (!mounted) {
      return;
    }

    setState(() {
      _videoInitializing = false;
      _activeVideoUrl = null;
      _videoError =
          'Video preview unavailable. Check network/CORS/codec support.'
          ' Last error: ${lastError ?? 'unknown'}';
    });
  }

  Future<void> _initializeAudio(String url) async {
    await _audioStateSub?.cancel();
    await _audioPositionSub?.cancel();
    await _audioDurationSub?.cancel();
    await _audioPlayer?.dispose();

    if (mounted) {
      setState(() {
        _audioInitializing = true;
        _audioError = null;
        _audioReady = false;
        _audioPlaying = false;
        _audioPosition = Duration.zero;
        _audioDuration = Duration.zero;
      });
    }

    final player = AudioPlayer();

    try {
      await player.setUrl(url);
      if (!mounted) {
        await player.dispose();
        return;
      }

      _audioStateSub = player.playerStateStream.listen((playerState) {
        if (!mounted) {
          return;
        }
        setState(() {
          _audioPlaying = playerState.playing;
        });
      });

      _audioPositionSub = player.positionStream.listen((position) {
        if (!mounted) {
          return;
        }
        setState(() {
          _audioPosition = position;
        });
      });

      _audioDurationSub = player.durationStream.listen((duration) {
        if (!mounted || duration == null) {
          return;
        }
        setState(() {
          _audioDuration = duration;
        });
      });

      setState(() {
        _audioPlayer = player;
        _audioInitializing = false;
        _audioReady = true;
        _audioDuration = player.duration ?? Duration.zero;
      });
    } catch (_) {
      await player.dispose();
      if (!mounted) {
        return;
      }
      setState(() {
        _audioInitializing = false;
        _audioReady = false;
        _audioError = 'Audio preview unavailable in this runtime.';
      });
    }
  }

  void _switchVideo(int index) {
    setState(() => _selectedVideoIndex = index);
    unawaited(_initializeVideo(_media.videoUrls[index]));
  }

  void _switchAudio(int index) {
    setState(() => _selectedAudioIndex = index);
    unawaited(_initializeAudio(_media.audioUrls[index]));
  }

  void _regenerateMedia() {
    setState(() {
      _media = generateRandomMediaBundle(widget.profile);
      _imageIndex = 0;
      _selectedVideoIndex = 0;
      _selectedAudioIndex = 0;
      _pageController.jumpToPage(0);
    });

    unawaited(_prepareMediaPlayers());
  }

  String _distanceBucket(int distanceKm) {
    if (distanceKm <= 5) {
      return 'Nearby';
    }
    if (distanceKm <= 12) {
      return 'Mid-range';
    }
    return 'Far';
  }

  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  void _openChat() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ChatPage(profile: widget.profile),
      ),
    );
  }

  void _openPdfLesson() {
    final lesson =
        _pdfLessons[widget.profile.id.hashCode.abs() % _pdfLessons.length];

    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => PdfLessonPage(title: lesson.title, url: lesson.url),
      ),
    );
  }

  Future<void> _openLink(String url) async {
    final uri = Uri.tryParse(url);
    if (uri == null) {
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Invalid URL.')));
      return;
    }

    final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (launched || !mounted) {
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Could not open link on this device.')),
    );
  }

  Future<void> _shareLink(String url) async {
    await Share.share(url);
  }
}

class _PdfLesson {
  const _PdfLesson({required this.title, required this.url});

  final String title;
  final String url;
}

enum _LinkAction { open, share }
