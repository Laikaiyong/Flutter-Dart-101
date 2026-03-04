import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter101/src/app/app_keys.dart';
import 'package:flutter101/src/domain/models/profile_media_bundle.dart';
import 'package:flutter101/src/domain/models/swipe_profile.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({super.key, required this.profile});

  final SwipeProfile profile;

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<_ChatMessage> _messages = <_ChatMessage>[];

  late ProfileMediaBundle _media;
  bool _isTyping = false;

  @override
  void initState() {
    super.initState();
    _media = generateRandomMediaBundle(widget.profile);
    _messages.addAll(<_ChatMessage>[
      _ChatMessage(
        author: widget.profile.name,
        text: 'Hey! I am into ${widget.profile.vibes.first.toLowerCase()}.',
        isMe: false,
      ),
      const _ChatMessage(
        author: 'You',
        text: 'Nice! What are you learning in Flutter these days?',
        isMe: true,
      ),
    ]);
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Chat with ${widget.profile.name}')),
      body: Column(
        children: <Widget>[
          _buildSharedMediaStrip(context),
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
              itemCount: _messages.length + (_isTyping ? 1 : 0),
              itemBuilder: (context, index) {
                if (_isTyping && index == _messages.length) {
                  return const _TypingBubble();
                }

                final message = _messages[index];
                return _ChatBubble(message: message);
              },
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
              child: Row(
                children: <Widget>[
                  Expanded(
                    child: TextField(
                      key: AppKeys.chatMessageField,
                      controller: _controller,
                      minLines: 1,
                      maxLines: 4,
                      decoration: const InputDecoration(
                        hintText: 'Type a message',
                        border: OutlineInputBorder(),
                      ),
                      onSubmitted: (_) => _sendMessage(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  FilledButton(
                    key: AppKeys.chatSendButton,
                    onPressed: _sendMessage,
                    child: const Icon(Icons.send),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSharedMediaStrip(BuildContext context) {
    return Card(
      margin: const EdgeInsets.fromLTRB(12, 12, 12, 4),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Expanded(
                  child: Text(
                    'Shared media',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ),
                TextButton.icon(
                  onPressed: () {
                    setState(() {
                      _media = generateRandomMediaBundle(widget.profile);
                    });
                  },
                  icon: const Icon(Icons.refresh),
                  label: const Text('Randomize'),
                ),
              ],
            ),
            const SizedBox(height: 6),
            SizedBox(
              height: 66,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: _media.imageUrls.length,
                itemBuilder: (context, index) {
                  return Container(
                    width: 88,
                    margin: const EdgeInsets.only(right: 8),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.network(
                        _media.imageUrls[index],
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) {
                          return Container(
                            color: const Color(0xFFE2E8F0),
                            child: const Icon(
                              Icons.image_not_supported_outlined,
                            ),
                          );
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 6),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _media.videoUrls
                  .map(
                    (url) => ActionChip(
                      avatar: const Icon(Icons.play_arrow, size: 16),
                      label: const Text('Video URL'),
                      onPressed: () {
                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(SnackBar(content: Text(url)));
                      },
                    ),
                  )
                  .toList(growable: false),
            ),
            const SizedBox(height: 6),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _media.audioUrls
                  .map(
                    (url) => ActionChip(
                      avatar: const Icon(Icons.audiotrack_outlined, size: 16),
                      label: const Text('Audio URL'),
                      onPressed: () {
                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(SnackBar(content: Text(url)));
                      },
                    ),
                  )
                  .toList(growable: false),
            ),
          ],
        ),
      ),
    );
  }

  void _sendMessage() {
    final value = _controller.text.trim();
    if (value.isEmpty) {
      return;
    }

    setState(() {
      _messages.add(_ChatMessage(author: 'You', text: value, isMe: true));
      _controller.clear();
      _isTyping = true;
    });
    _scrollToBottom();

    unawaited(
      Future<void>.delayed(const Duration(milliseconds: 700)).then((_) {
        if (!mounted) {
          return;
        }

        setState(() {
          _isTyping = false;
          _messages.add(
            _ChatMessage(
              author: widget.profile.name,
              text: _buildAutoReply(value),
              isMe: false,
            ),
          );
        });
        _scrollToBottom();
      }),
    );
  }

  String _buildAutoReply(String input) {
    final normalized = input.toLowerCase();
    if (normalized.contains('flutter')) {
      return 'Nice, lets pair on widgets and layout basics tomorrow.';
    }
    if (normalized.contains('dart')) {
      return 'Dart loops and async are my current practice topics too.';
    }
    return 'Sounds good. Want to review one beginner concept together tonight?';
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) {
        return;
      }
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent + 80,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
      );
    });
  }
}

class _ChatBubble extends StatelessWidget {
  const _ChatBubble({required this.message});

  final _ChatMessage message;

  @override
  Widget build(BuildContext context) {
    final align = message.isMe ? Alignment.centerRight : Alignment.centerLeft;
    final background = message.isMe
        ? Theme.of(context).colorScheme.primaryContainer
        : const Color(0xFFF1F5F9);

    return Align(
      alignment: align,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 300),
        child: Container(
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: background,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                message.author,
                style: Theme.of(context).textTheme.labelSmall,
              ),
              const SizedBox(height: 4),
              Text(message.text),
            ],
          ),
        ),
      ),
    );
  }
}

class _TypingBubble extends StatelessWidget {
  const _TypingBubble();

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: const Color(0xFFF1F5F9),
          borderRadius: BorderRadius.circular(14),
        ),
        child: const Text('Typing...'),
      ),
    );
  }
}

class _ChatMessage {
  const _ChatMessage({
    required this.author,
    required this.text,
    required this.isMe,
  });

  final String author;
  final String text;
  final bool isMe;
}
