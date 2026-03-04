import 'package:flutter/material.dart';
import 'package:flutter101/src/domain/models/swipe_profile.dart';

class SwipeProfileCard extends StatelessWidget {
  const SwipeProfileCard({super.key, required this.profile});

  final SwipeProfile profile;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          colors: <Color>[
            Color(0xFFFF5A7A),
            Color(0xFF7C3AED),
            Color(0xFF22D3EE),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Container(
        margin: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          color: Colors.white,
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  CircleAvatar(
                    radius: 28,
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
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(999),
                      color: profile.isOnline
                          ? const Color(0xFFDCFCE7)
                          : const Color(0xFFF1F5F9),
                    ),
                    child: Text(profile.isOnline ? 'Online' : 'Away'),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(profile.bio),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: profile.vibes
                    .map(
                      (vibe) => Chip(
                        label: Text(vibe),
                        backgroundColor: const Color(0xFFFCE7F3),
                      ),
                    )
                    .toList(),
              ),
              const Spacer(),
              Text(
                'Tip: swipe right to like, left to pass, or hit super-like for instant match.',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
