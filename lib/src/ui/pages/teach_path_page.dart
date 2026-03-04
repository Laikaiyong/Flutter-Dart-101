import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter101/src/app/app_keys.dart';
import 'package:flutter101/src/logic/discovery_notifier.dart';

class TeachPathPage extends ConsumerWidget {
  const TeachPathPage({super.key, required this.onJumpToTab});

  final ValueChanged<int> onJumpToTab;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(discoveryNotifierProvider);
    final notifier = ref.read(discoveryNotifierProvider.notifier);

    return Stepper(
      key: AppKeys.teachStepper,
      currentStep: state.teachStep,
      onStepTapped: notifier.goTeachStep,
      onStepContinue: notifier.nextTeachStep,
      onStepCancel: notifier.previousTeachStep,
      controlsBuilder: (context, details) {
        return Row(
          children: <Widget>[
            ElevatedButton(
              key: AppKeys.teachNextButton,
              onPressed: state.teachStep == DiscoveryNotifier.teachStepCount - 1
                  ? null
                  : details.onStepContinue,
              child: const Text('Next concept'),
            ),
            const SizedBox(width: 8),
            OutlinedButton(
              key: AppKeys.teachBackButton,
              onPressed: state.teachStep == 0 ? null : details.onStepCancel,
              child: const Text('Back'),
            ),
          ],
        );
      },
      steps: <Step>[
        Step(
          title: const Text('1. Entry point and shell'),
          subtitle: const Text('main(), MaterialApp, app theme'),
          isActive: state.teachStep >= 0,
          content: _ConceptCard(
            bullets: const <String>[
              'Show `main.dart`, `runApp`, and `ProviderScope`.',
              'Explain app-level theme configuration.',
            ],
            action: ElevatedButton.icon(
              key: AppKeys.teachJumpDiscoverButton,
              onPressed: () => onJumpToTab(0),
              icon: const Icon(Icons.home_outlined),
              label: const Text('Open Discover'),
            ),
          ),
        ),
        Step(
          title: const Text('2. Core layout widgets'),
          subtitle: const Text('Container, Row, Column, Stack, Wrap'),
          isActive: state.teachStep >= 1,
          content: _ConceptCard(
            bullets: const <String>[
              'Inspect Discover card composition and filter chips.',
              'Explain spacing, alignment, and responsive wrapping.',
            ],
            action: ElevatedButton.icon(
              onPressed: () => onJumpToTab(0),
              icon: const Icon(Icons.widgets_outlined),
              label: const Text('Show Discover layout'),
            ),
          ),
        ),
        Step(
          title: const Text('3. Gestures and actions'),
          subtitle: const Text('Dismissible + button actions'),
          isActive: state.teachStep >= 2,
          content: _ConceptCard(
            bullets: const <String>[
              'Swipe left/right and compare with button-based actions.',
              'Use Undo to explain state reversal.',
            ],
            action: ElevatedButton.icon(
              onPressed: () => onJumpToTab(0),
              icon: const Icon(Icons.swipe_outlined),
              label: const Text('Run swipe demo'),
            ),
          ),
        ),
        Step(
          title: const Text('4. Profile detail + media'),
          subtitle: const Text('Image, video, audio, and random media URLs'),
          isActive: state.teachStep >= 3,
          content: _ConceptCard(
            bullets: const <String>[
              'Open a profile from Discover to show media carousel.',
              'Explain random image/video/audio URL generation per profile.',
              'Highlight video and audio player controls with seek.',
              'Show Image error handling and indicator dots.',
            ],
            action: ElevatedButton.icon(
              onPressed: () => onJumpToTab(0),
              icon: const Icon(Icons.person_search_outlined),
              label: const Text('Open profile detail'),
            ),
          ),
        ),
        Step(
          title: const Text('5. Chat page fundamentals'),
          subtitle: const Text('ListView, TextField, message + media state'),
          isActive: state.teachStep >= 4,
          content: _ConceptCard(
            bullets: const <String>[
              'Open Chat from Matches and send messages.',
              'Show local list state updates and auto-reply logic.',
              'Explain typing indicator and scroll-to-bottom behavior.',
              'Review shared media strip and randomize action.',
            ],
            action: ElevatedButton.icon(
              key: AppKeys.teachJumpMatchesButton,
              onPressed: () => onJumpToTab(1),
              icon: const Icon(Icons.chat_bubble_outline),
              label: const Text('Open Matches'),
            ),
          ),
        ),
        Step(
          title: const Text('6. Form components'),
          subtitle: const Text(
            'Switch, Slider, TextField, dropdown, date/time pickers',
          ),
          isActive: state.teachStep >= 5,
          content: _ConceptCard(
            bullets: const <String>[
              'Use Profile tab controls for immediate UI updates.',
              'Demonstrate segmented buttons and dropdown selection.',
              'Show date/time picker flows and reminder toggles.',
              'Use checklist expansion to cover ExpansionTile + progress.',
              'Show reset progress confirmation dialog.',
            ],
            action: ElevatedButton.icon(
              key: AppKeys.teachJumpProfileButton,
              onPressed: () => onJumpToTab(2),
              icon: const Icon(Icons.tune_outlined),
              label: const Text('Open Profile'),
            ),
          ),
        ),
        Step(
          title: const Text('7. List and grid builders'),
          subtitle: const Text('Search + sort + compact layout safety'),
          isActive: state.teachStep >= 6,
          content: _ConceptCard(
            bullets: const <String>[
              'Use Matches search + segmented sort controls.',
              'Explain GridView sizing and overflow prevention.',
            ],
            action: ElevatedButton.icon(
              onPressed: () => onJumpToTab(1),
              icon: const Icon(Icons.grid_view_outlined),
              label: const Text('Review match grid'),
            ),
          ),
        ),
        Step(
          title: const Text('8. Riverpod + immutable state'),
          subtitle: const Text('Providers, notifiers, copyWith'),
          isActive: state.teachStep >= 7,
          content: _ConceptCard(
            bullets: const <String>[
              'Trace UI events to notifier methods.',
              'Explain derived providers and immutable updates.',
            ],
            action: ElevatedButton.icon(
              onPressed: () => onJumpToTab(0),
              icon: const Icon(Icons.hub_outlined),
              label: const Text('Trace state flow'),
            ),
          ),
        ),
        Step(
          title: const Text('9. Async behavior'),
          subtitle: const Text('Future workflow and loading feedback'),
          isActive: state.teachStep >= 8,
          content: _ConceptCard(
            bullets: const <String>[
              'Use Load More and discuss loading flags.',
              'Use chat auto-reply to explain delayed async actions.',
            ],
            action: ElevatedButton.icon(
              onPressed: () => onJumpToTab(0),
              icon: const Icon(Icons.sync_outlined),
              label: const Text('Run async examples'),
            ),
          ),
        ),
        Step(
          title: const Text('10. Persistence lifecycle'),
          subtitle: const Text('shared_preferences + PDF lesson usage'),
          isActive: state.teachStep >= 9,
          content: _ConceptCard(
            bullets: const <String>[
              'Change profile settings and rebuild app to verify persistence.',
              'Use reset action to return to baseline demo state.',
              'Open PDF lesson from profile detail for documentation flow.',
            ],
            action: ElevatedButton.icon(
              onPressed: () => onJumpToTab(2),
              icon: const Icon(Icons.save_outlined),
              label: const Text('Validate persistence'),
            ),
          ),
        ),
        Step(
          title: const Text('11. Dart basics in app logic'),
          subtitle: const Text('Conditionals, loops, collections, helpers'),
          isActive: state.teachStep >= 10,
          content: _ConceptCard(
            bullets: const <String>[
              'Show distance category helper and chat auto-reply logic.',
              'Discuss filtering/sorting and list transformation in Matches.',
              'Finish with small extension tasks on profile/chat behavior.',
            ],
            action: ElevatedButton.icon(
              onPressed: () => onJumpToTab(1),
              icon: const Icon(Icons.code_outlined),
              label: const Text('Run final walkthrough'),
            ),
          ),
        ),
      ],
    );
  }
}

class _ConceptCard extends StatelessWidget {
  const _ConceptCard({required this.bullets, required this.action});

  final List<String> bullets;
  final Widget action;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            ...bullets.map(
              (line) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Text('- $line'),
              ),
            ),
            const SizedBox(height: 8),
            action,
          ],
        ),
      ),
    );
  }
}
