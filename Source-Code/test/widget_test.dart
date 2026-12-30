import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:memory_lane_elders/main.dart';
import 'package:memory_lane_elders/services/app_state.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('Memory Lane Elders dashboard renders and switches language',
      (WidgetTester tester) async {
    final appState = AppState();
    await tester.pumpWidget(MemoryLaneApp(appState: appState));
    await tester.pumpAndSettle();

    expect(find.text('Memory Lane Elders'), findsOneWidget);
    expect(find.text('Today\'s Memory Prompt'), findsOneWidget);
    expect(find.text('Quick Actions'), findsOneWidget);

    // Switch to Tamil using the translate button
    await tester.tap(find.byIcon(Icons.translate_rounded));
    await tester.pumpAndSettle();
    expect(find.text('நினைவுப் பாதை'), findsOneWidget);
  });

  testWidgets('Bottom navigation switches between core screens',
      (WidgetTester tester) async {
    final appState = AppState();
    await tester.pumpWidget(MemoryLaneApp(appState: appState));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Photos'));
    await tester.pumpAndSettle();
    expect(find.text('Family Photos'), findsOneWidget);

    await tester.tap(find.text('Stories'));
    await tester.pumpAndSettle();
    expect(find.text('Memory Stories'), findsOneWidget);

    await tester.tap(find.text('Media'));
    await tester.pumpAndSettle();
    expect(find.text('Voice, Video & Music'), findsOneWidget);

    await tester.tap(find.text('Family'));
    await tester.pumpAndSettle();
    expect(find.text('Family & Reminders'), findsOneWidget);
  });
}
