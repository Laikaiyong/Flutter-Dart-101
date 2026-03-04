import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter101/src/app/app_keys.dart';
import 'package:flutter101/src/app/spark_swipe_app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
  });

  Future<void> pumpApp(WidgetTester tester) async {
    await tester.binding.setSurfaceSize(const Size(1000, 2200));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const ProviderScope(child: SparkSwipeApp()));
    await tester.pumpAndSettle();
  }

  testWidgets('loads discover feed and shows swipe card', (
    WidgetTester tester,
  ) async {
    await pumpApp(tester);

    expect(find.text('SparkSwipe Discover'), findsOneWidget);
    expect(find.byKey(AppKeys.discoverCard), findsOneWidget);
    expect(find.text('Swipe through curated Gen Z profiles.'), findsOneWidget);
  });

  testWidgets('super like creates a match visible in matches tab', (
    WidgetTester tester,
  ) async {
    await pumpApp(tester);

    await tester.tap(find.byKey(AppKeys.superLikeButton));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(AppKeys.matchesTab));
    await tester.pumpAndSettle();

    expect(find.textContaining('km away'), findsWidgets);
  });

  testWidgets('teach path stepper can navigate and jump tabs', (
    WidgetTester tester,
  ) async {
    await pumpApp(tester);

    await tester.tap(find.byKey(AppKeys.teachTab));
    await tester.pumpAndSettle();

    expect(find.byKey(AppKeys.teachStepper), findsOneWidget);

    await tester.tap(find.byKey(AppKeys.teachJumpDiscoverButton));
    await tester.pumpAndSettle();

    expect(find.text('SparkSwipe Discover'), findsOneWidget);
  });

  testWidgets('profile settings are persisted after app rebuild', (
    WidgetTester tester,
  ) async {
    await pumpApp(tester);

    await tester.tap(find.byKey(AppKeys.profileTab));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(AppKeys.onlyOnlineSwitch));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byKey(AppKeys.profileNoteField),
      'Only online profiles for now.',
    );
    await tester.pumpAndSettle();

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpAndSettle();

    await tester.pumpWidget(const ProviderScope(child: SparkSwipeApp()));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(AppKeys.profileTab));
    await tester.pumpAndSettle();

    final switchTile = tester.widget<SwitchListTile>(
      find.byKey(AppKeys.onlyOnlineSwitch),
    );
    expect(switchTile.value, isTrue);
    expect(find.text('Only online profiles for now.'), findsOneWidget);
  });

  testWidgets('matches grid avoids overflow on compact screens', (
    WidgetTester tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(390, 1200));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const ProviderScope(child: SparkSwipeApp()));
    await tester.pumpAndSettle();

    expect(find.byKey(AppKeys.superLikeButton), findsOneWidget);
    await tester.tap(find.byKey(AppKeys.superLikeButton));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(AppKeys.matchesTab));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.byType(GridView), findsOneWidget);
  });

  testWidgets('can open profile detail from discover', (
    WidgetTester tester,
  ) async {
    await pumpApp(tester);

    await tester.tap(find.byKey(AppKeys.discoverOpenProfileButton));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.textContaining('profile'), findsWidgets);
    expect(find.textContaining('Profile media'), findsOneWidget);
    expect(find.byKey(AppKeys.profileOpenPdfButton), findsOneWidget);
  });

  testWidgets('can open chat page from matches', (WidgetTester tester) async {
    await pumpApp(tester);

    await tester.tap(find.byKey(AppKeys.superLikeButton));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(AppKeys.matchesTab));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(AppKeys.matchOpenChatButton).first);
    await tester.pumpAndSettle();

    expect(find.byKey(AppKeys.chatMessageField), findsOneWidget);
    expect(find.byKey(AppKeys.chatSendButton), findsOneWidget);
  });
}
