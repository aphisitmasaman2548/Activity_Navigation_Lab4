import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_app/main.dart';
import 'package:my_app/models/activity.dart';
import 'package:my_app/screens/activity_detail_screen.dart';

void main() {
  testWidgets(
    'Displays 5 activities with distinct icons and preserves IndexedStack state',
    (WidgetTester tester) async {
      // Set compact viewport height so ListView scrolls even with 5 ListTiles.
      tester.view.physicalSize = const Size(400, 320);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(const MyApp());

      expect(find.text('กิจกรรมที่ลงทะเบียน'), findsOneWidget);
      expect(mockActivities.length, 5);
      expect(mockActivities.map((a) => a.icon).toSet().length, 5);
      expect(find.byType(IndexedStack), findsOneWidget);

      // Scroll down on the activity list before switching tabs.
      final listFinder = find.byType(Scrollable).first;
      await tester.drag(listFinder, const Offset(0, -150));
      await tester.pumpAndSettle();

      final initialOffset =
          tester.state<ScrollableState>(listFinder).position.pixels;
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
      final restoredOffset =
          tester.state<ScrollableState>(listFinder).position.pixels;
      expect(restoredOffset, equals(initialOffset));
    },
  );

  testWidgets(
    'Tapping an activity pushes ActivityDetailScreen with image and data, then pops back',
    (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());

      final firstActivity = mockActivities.first;

      await tester.tap(find.text(firstActivity.title));
      await tester.pumpAndSettle();

      expect(find.byType(ActivityDetailScreen), findsOneWidget);
      expect(find.text('รายละเอียดกิจกรรม'), findsOneWidget);
      expect(find.byType(Image), findsOneWidget);
      expect(find.text('ชื่อกิจกรรม: ${firstActivity.title}'), findsOneWidget);
      expect(find.text('รหัสกิจกรรม: ${firstActivity.id}'), findsOneWidget);
      expect(
        find.text('สถานะปัจจุบัน: ${firstActivity.status.label}'),
        findsOneWidget,
      );

      await tester.tap(find.text('กลับไปหน้ารายการ'));
      await tester.pumpAndSettle();

      expect(find.byType(ActivityDetailScreen), findsNothing);
      expect(find.text('กิจกรรมที่ลงทะเบียน'), findsOneWidget);
    },
  );
}
