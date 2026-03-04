import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter101/src/app/app_keys.dart';
import 'package:flutter101/src/domain/models/swipe_profile.dart';
import 'package:flutter101/src/logic/discovery_notifier.dart';
import 'package:flutter101/src/logic/discovery_state.dart';
import 'package:flutter101/src/ui/pages/profile_detail_page.dart';
import 'package:flutter101/src/ui/widgets/swipe_profile_card.dart';

class DiscoverPage extends ConsumerWidget {
  const DiscoverPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(discoveryNotifierProvider);
    final notifier = ref.read(discoveryNotifierProvider.notifier);
    final top = ref.watch(topProfileProvider);
    final second = ref.watch(secondProfileProvider);

    if (state.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.error != null) {
      return Center(child: Text(state.error!));
    }

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: <Color>[Color(0xFFFFF1F2), Color(0xFFF8FAFC)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: <Widget>[
          Text('Discover', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 4),
          Text('Swipe through curated Gen Z profiles.'),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: DiscoverFilter.values.map((filter) {
              final key = switch (filter) {
                DiscoverFilter.all => AppKeys.filterAll,
                DiscoverFilter.nearby => AppKeys.filterNearby,
                DiscoverFilter.creatives => AppKeys.filterCreatives,
                DiscoverFilter.gamers => AppKeys.filterGamers,
              };

              return ChoiceChip(
                key: key,
                selected: state.filter == filter,
                label: Text(filter.label),
                onSelected: (_) => notifier.setFilter(filter),
              );
            }).toList(),
          ),
          const SizedBox(height: 12),
          Row(
            children: <Widget>[
              Expanded(child: Text('Likes today: ${state.likedIds.length}')),
              Expanded(child: Text('Matches: ${state.matchedIds.length}')),
              Expanded(child: Text('Swiped: ${state.swipedIds.length}')),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 430,
            child: top == null
                ? _EmptyDeck(onLoadMore: notifier.loadMore)
                : Stack(
                    children: <Widget>[
                      if (second != null)
                        Positioned.fill(
                          top: 16,
                          left: 10,
                          right: 10,
                          child: Opacity(
                            opacity: 0.35,
                            child: IgnorePointer(
                              child: SwipeProfileCard(profile: second),
                            ),
                          ),
                        ),
                      Positioned.fill(
                        child: Dismissible(
                          key: ValueKey<String>(top.id),
                          direction: DismissDirection.horizontal,
                          onDismissed: (direction) {
                            if (direction == DismissDirection.startToEnd) {
                              notifier.swipeRight(top);
                            } else {
                              notifier.swipeLeft(top);
                            }
                          },
                          background: _SwipeHint(
                            icon: Icons.favorite,
                            label: 'LIKE',
                            color: const Color(0xFF22C55E),
                            alignLeft: true,
                          ),
                          secondaryBackground: _SwipeHint(
                            icon: Icons.close,
                            label: 'PASS',
                            color: const Color(0xFFEF4444),
                            alignLeft: false,
                          ),
                          child: GestureDetector(
                            onTap: () => _openProfile(context, top),
                            child: KeyedSubtree(
                              key: AppKeys.discoverCard,
                              child: SwipeProfileCard(profile: top),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: <Widget>[
              OutlinedButton.icon(
                key: AppKeys.passButton,
                onPressed: top == null ? null : () => notifier.swipeLeft(top),
                icon: const Icon(Icons.close),
                label: const Text('Pass'),
              ),
              ElevatedButton.icon(
                key: AppKeys.likeButton,
                onPressed: top == null ? null : () => notifier.swipeRight(top),
                icon: const Icon(Icons.favorite),
                label: const Text('Like'),
              ),
              FilledButton.tonalIcon(
                key: AppKeys.superLikeButton,
                onPressed: top == null ? null : () => notifier.superLike(top),
                icon: const Icon(Icons.flash_on),
                label: const Text('Super Like'),
              ),
              TextButton.icon(
                key: AppKeys.loadMoreButton,
                onPressed: state.isLoadingMore ? null : notifier.loadMore,
                icon: const Icon(Icons.refresh),
                label: Text(state.isLoadingMore ? 'Loading...' : 'Load More'),
              ),
              OutlinedButton.icon(
                key: AppKeys.undoSwipeButton,
                onPressed: state.canUndo ? notifier.undoLastSwipe : null,
                icon: const Icon(Icons.undo),
                label: const Text('Undo last swipe'),
              ),
              FilledButton.tonalIcon(
                key: AppKeys.discoverOpenProfileButton,
                onPressed: top == null
                    ? null
                    : () => _openProfile(context, top),
                icon: const Icon(Icons.person_search_outlined),
                label: const Text('Open Profile'),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const <Widget>[
                  Text(
                    'Concept spotlight',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  SizedBox(height: 8),
                  Text('Widgets used here:'),
                  SizedBox(height: 4),
                  Text(
                    '• Container + gradient\n'
                    '• ListView and Wrap\n'
                    '• ChoiceChip filters\n'
                    '• Dismissible gestures\n'
                    '• Stack + Positioned layering\n'
                    '• Material buttons and icons',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _openProfile(BuildContext context, SwipeProfile profile) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ProfileDetailPage(profile: profile),
      ),
    );
  }
}

class _SwipeHint extends StatelessWidget {
  const _SwipeHint({
    required this.icon,
    required this.label,
    required this.color,
    required this.alignLeft,
  });

  final IconData icon;
  final String label;
  final Color color;
  final bool alignLeft;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: color.withValues(alpha: 0.2),
      ),
      alignment: alignLeft ? Alignment.centerLeft : Alignment.centerRight,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(icon, color: color, size: 44),
          Text(label),
        ],
      ),
    );
  }
}

class _EmptyDeck extends StatelessWidget {
  const _EmptyDeck({required this.onLoadMore});

  final VoidCallback onLoadMore;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Icon(Icons.hourglass_empty, size: 52),
            const SizedBox(height: 8),
            const Text('No profiles in this filter right now.'),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: onLoadMore,
              child: const Text('Load more'),
            ),
          ],
        ),
      ),
    );
  }
}
