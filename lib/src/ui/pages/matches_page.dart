import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter101/src/app/app_keys.dart';
import 'package:flutter101/src/domain/models/swipe_profile.dart';
import 'package:flutter101/src/logic/discovery_notifier.dart';
import 'package:flutter101/src/ui/pages/chat_page.dart';
import 'package:flutter101/src/ui/pages/profile_detail_page.dart';

enum MatchSort { newest, nearest, name }

extension MatchSortX on MatchSort {
  String get label {
    switch (this) {
      case MatchSort.newest:
        return 'Newest';
      case MatchSort.nearest:
        return 'Nearest';
      case MatchSort.name:
        return 'A-Z';
    }
  }
}

class MatchesPage extends ConsumerStatefulWidget {
  const MatchesPage({super.key});

  @override
  ConsumerState<MatchesPage> createState() => _MatchesPageState();
}

class _MatchesPageState extends ConsumerState<MatchesPage> {
  MatchSort _sort = MatchSort.newest;
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final matches = ref.watch(matchesProvider);
    final visibleMatches = _filterAndSort(matches);

    if (matches.isEmpty) {
      return const Center(
        child: Text('No matches yet. Super-like someone to spark a chat.'),
      );
    }

    return Column(
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: <Widget>[
                  TextField(
                    key: AppKeys.matchSearchField,
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.search),
                      hintText: 'Search by name or vibe',
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (value) {
                      setState(() => _query = value.trim());
                    },
                  ),
                  const SizedBox(height: 8),
                  SegmentedButton<MatchSort>(
                    segments: MatchSort.values
                        .map(
                          (sort) => ButtonSegment<MatchSort>(
                            value: sort,
                            label: Text(sort.label),
                          ),
                        )
                        .toList(growable: false),
                    selected: <MatchSort>{_sort},
                    onSelectionChanged: (value) {
                      setState(() => _sort = value.first);
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
        Expanded(
          child: visibleMatches.isEmpty
              ? const Center(child: Text('No match found for your filter.'))
              : GridView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                  itemCount: visibleMatches.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.72,
                  ),
                  itemBuilder: (context, index) {
                    final profile = visibleMatches[index];
                    return _MatchTile(
                      profile: profile,
                      onOpenChat: () => _openChat(context, profile),
                      onOpenProfile: () => _openProfile(context, profile),
                    );
                  },
                ),
        ),
      ],
    );
  }

  List<SwipeProfile> _filterAndSort(List<SwipeProfile> input) {
    final query = _query.toLowerCase();
    final filtered = input
        .where((profile) {
          if (query.isEmpty) {
            return true;
          }
          return profile.name.toLowerCase().contains(query) ||
              profile.vibes.any((vibe) => vibe.toLowerCase().contains(query));
        })
        .toList(growable: false);

    final sorted = filtered.toList(growable: true);
    switch (_sort) {
      case MatchSort.newest:
        break;
      case MatchSort.nearest:
        sorted.sort((a, b) => a.distanceKm.compareTo(b.distanceKm));
        break;
      case MatchSort.name:
        sorted.sort((a, b) => a.name.compareTo(b.name));
        break;
    }

    return sorted;
  }

  void _openProfile(BuildContext context, SwipeProfile profile) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ProfileDetailPage(profile: profile),
      ),
    );
  }

  void _openChat(BuildContext context, SwipeProfile profile) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (_) => ChatPage(profile: profile)));
  }
}

class _MatchTile extends StatelessWidget {
  const _MatchTile({
    required this.profile,
    required this.onOpenChat,
    required this.onOpenProfile,
  });

  final SwipeProfile profile;
  final VoidCallback onOpenChat;
  final VoidCallback onOpenProfile;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Text(profile.avatarEmoji, style: const TextStyle(fontSize: 28)),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '${profile.name}, ${profile.age}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              '${profile.distanceKm} km away',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 8),
            Expanded(
              child: Align(
                alignment: Alignment.topLeft,
                child: Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: profile.vibes
                      .take(2)
                      .map(
                        (vibe) => Chip(
                          label: Text(vibe),
                          visualDensity: VisualDensity.compact,
                        ),
                      )
                      .toList(growable: false),
                ),
              ),
            ),
            const SizedBox(height: 6),
            Row(
              children: <Widget>[
                Expanded(
                  child: FilledButton.tonal(
                    key: AppKeys.matchOpenProfileButton,
                    onPressed: onOpenProfile,
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(30),
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      visualDensity: VisualDensity.compact,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 8,
                      ),
                    ),
                    child: const Text('View'),
                  ),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: ElevatedButton(
                    key: AppKeys.matchOpenChatButton,
                    onPressed: onOpenChat,
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size.fromHeight(30),
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      visualDensity: VisualDensity.compact,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 8,
                      ),
                    ),
                    child: const Text('Chat'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
