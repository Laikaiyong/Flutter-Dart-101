# Flutter101 Learning App

A Flutter teaching app that teaches fundamentals directly through real app screens instead of a separate lab.

## What's Included

- **Discover**: swipe interactions, filters, undo swipe, open profile detail
- **Profile Detail**: random image gallery, playable video preview, playable audio preview, PDF lesson entry
- **Matches**: searchable/sortable grid with direct `View` and `Chat` actions
- **Chat**: message list, composer, typing state, async auto-reply, shared media strip
- **Profile**: persisted settings plus essentials planner components (`SegmentedButton`, `DropdownButtonFormField`, `CheckboxListTile`, date/time pickers, `ExpansionTile`, progress indicator)
- **Teach**: in-app guided sequence from basics to comprehensive concepts

## Tech Stack

- `flutter_riverpod` for app-level state
- `freezed` for immutable models/state
- `shared_preferences` for local persistence
- `video_player` for in-app video playback
- `just_audio` for in-app audio playback
- `syncfusion_flutter_pdfviewer` for in-app PDF display
- `url_launcher` for opening external links
- `share_plus` for sharing media/document links
- `intl` for common date/time formatting utilities

## Run

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
```

## Validate

```bash
flutter analyze
flutter test
```

## Extra Teaching Material

- DartPad handout: [DART_ESSENTIALS_DARTPAD.md](DART_ESSENTIALS_DARTPAD.md)
