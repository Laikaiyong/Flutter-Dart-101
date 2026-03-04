# Flutter101 Teaching Guide

Use the **Teach** tab as the in-app curriculum controller. Practice is integrated into real app screens (Discover, Matches, Profile, Profile Detail, Chat, PDF lesson).

## Curriculum Order (Basic to Comprehensive)

1. **App entry + shell**
- Files: `main.dart`, `lib/src/app/spark_swipe_app.dart`
- Concepts: `main()`, `runApp`, `ProviderScope`, `MaterialApp`, app theme.

2. **Core widget composition in Discover**
- File: `lib/src/ui/pages/discover_page.dart`
- Concepts: `Container`, `ListView`, `Wrap`, `Card`, `Stack`, `Positioned`.

3. **Input and interaction widgets**
- Files: `discover_page.dart`, `profile_page.dart`
- Concepts: buttons, `ChoiceChip`, gestures with `Dismissible`, `SwitchListTile`, `Slider`, `TextField`.

4. **Profile Detail media system**
- File: `lib/src/ui/pages/profile_detail_page.dart`
- Concepts: `PageView`, `Image.network`, `VideoPlayer`, audio playback (`just_audio`), random media URLs, fallback handling.

5. **Chat page fundamentals**
- File: `lib/src/ui/pages/chat_page.dart`
- Concepts: `ListView.builder`, composer `TextField`, local message list state, async auto-reply, shared media strip.

6. **PDF learning content in app**
- File: `lib/src/ui/pages/pdf_lesson_page.dart`
- Concepts: in-app PDF rendering (`SfPdfViewer.network`) and load-failure handling.

7. **Form and planner components in Profile**
- File: `lib/src/ui/pages/profile_page.dart`
- Concepts: `SegmentedButton`, `DropdownButtonFormField`, `CheckboxListTile`, `showDatePicker`, `showTimePicker`, `ExpansionTile`, `LinearProgressIndicator`.

8. **Scrollable collections and adaptive layout**
- File: `lib/src/ui/pages/matches_page.dart`
- Concepts: `GridView.builder`, search field, segmented sort, compact layout constraints.

9. **Navigation architecture**
- File: `lib/src/ui/pages/spark_home_page.dart`
- Concepts: `NavigationBar`, `IndexedStack`, push routes for profile/chat/pdf pages.

10. **App-level state with Riverpod + Freezed**
- Files: `lib/src/logic/discovery_state.dart`, `lib/src/logic/discovery_notifier.dart`
- Concepts: immutable state, notifier events, derived providers, undo flow.

11. **Async + persistence + Dart basics in app logic**
- Files: `swipe_local_storage.dart`, `profile_page.dart`, `matches_page.dart`, `chat_page.dart`
- Concepts: `Future`, `shared_preferences`, conditionals, filtering/sorting collections, helper methods.

## Basic Component Coverage Checklist

- Layout: `Container`, `Padding`, `SizedBox`, `Row`, `Column`, `Expanded`, `Stack`, `Positioned`, `Wrap`
- Text & icons: `Text`, `Icon`, `CircleAvatar`, theme styles
- Media: `Image.network`, `PageView`, `VideoPlayer`, audio controls, in-app PDF viewer
- Buttons: `ElevatedButton`, `OutlinedButton`, `FilledButton`, `TextButton`, icon buttons
- Input: `TextField`, `SwitchListTile`, `Slider`, `SegmentedButton`, `DropdownButtonFormField`, `CheckboxListTile`, date/time pickers
- Progress and reveal: `LinearProgressIndicator`, `ExpansionTile`
- Lists: `ListView.builder`, `GridView.builder`, `Chip`, `ListTile`
- Navigation: `NavigationBar`, `IndexedStack`, route push navigation
- Feedback: `SnackBar`, `Dialog`, `ModalBottomSheet`, loading indicators
- State: `setState`, Riverpod providers, Freezed immutable state
- Data: async repository calls and local persistence

## Suggested Live Demo Flow (60-90 min)

1. Start in **Teach** step 1-3 while showing Discover interactions.
2. Open a profile from Discover and teach image/video/audio playback.
3. Open Chat from Matches and demonstrate message state + async auto-reply.
4. Open PDF lesson from profile detail to show in-app documentation experience.
5. Use Profile planner controls (segment, dropdown, date/time, checklist) and restart app to prove persistence.
6. End with notifier/state walkthrough and extension tasks.
