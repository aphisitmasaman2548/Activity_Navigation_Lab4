import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_app/main.dart';
import 'package:my_app/models/activity.dart';
import 'package:my_app/screens/activity_detail_screen.dart';

void main() {
  testWidgets(
    'BottomNavigationBar switches tabs and IndexedStack preserves scroll state',
    (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());

      expect(find.text('รายการกิจกรรมนิสิต'), findsOneWidget);
      expect(find.byType(IndexedStack), findsOneWidget);

      // Scroll down on the activity list before switching tabs.
      final listFinder = find.byType(Scrollable).first;
      await tester.drag(listFinder, const Offset(0, -300));
      await tester.pumpAndSettle();

      final initialOffset = tester.state<ScrollableState>(listFinder).position.pixels;
      expect(initialOffset, greaterThan(0));

      // Switch to ทักษะ tab.
      await tester.tap(find.text('ทักษะ'));
      await tester.pumpAndSettle();
      expect(find.text('หน้าทักษะ (Skills)'), findsOneWidget);

      // Switch to โปรไฟล์ tab.
      await tester.tap(find.text('โปรไฟล์'));
      await tester.pumpAndSettle();
      expect(find.text('หน้าโปรไฟล์ (Profile)'), findsOneWidget);

      // Switch back to กิจกรรม tab and verify scroll position is preserved.
      await tester.tap(find.text('กิจกรรม'));
      await tester.pumpAndSettle();
      final restoredOffset = tester.state<ScrollableState>(listFinder).position.pixels;
      expect(restoredOffset, equals(initialOffset));
    },
  );

  testWidgets(
    'Tapping an activity card pushes ActivityDetailScreen with data and pops back',
    (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());

      final firstActivity = mockActivities.first;

      // Tap the first activity card to push ActivityDetailScreen.
      await tester.tap(find.text(firstActivity.title));
      await tester.pumpAndSettle();

      expect(find.byType(ActivityDetailScreen), findsOneWidget);
      expect(find.text('รายละเอียดกิจกรรม'), findsOneWidget);
      expect(find.text(firstActivity.title), findsOneWidget);
      expect(find.text(firstActivity.id), findsOneWidget);
      expect(find.text(firstActivity.status.label), findsAtLeastNWidgets(1));
      expect(find.text(firstActivity.location), findsOneWidget);

      // Tap back button to pop back to the activity list.
      await tester.tap(find.text('กลับไปหน้ารายการ'));
      await tester.pumpAndSettle();

      expect(find.byType(ActivityDetailScreen), findsNothing);
      expect(find.text('รายการกิจกรรมนิสิต'), findsOneWidget);
    },
  );
}
