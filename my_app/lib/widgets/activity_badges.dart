import 'package:flutter/material.dart';
import '../models/activity.dart';

/// ป้ายแสดงหมวดหมู่กิจกรรม
class ActivityCategoryBadge extends StatelessWidget {
  final String category;

  const ActivityCategoryBadge({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.indigo.shade50,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        category,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Colors.indigo.shade700,
        ),
      ),
    );
  }
}

/// ป้ายแสดงสถานะกิจกรรมพร้อมสีตามสถานะ
class ActivityStatusBadge extends StatelessWidget {
  final ActivityStatus status;

  const ActivityStatusBadge({super.key, required this.status});

  (Color background, Color foreground) _colorsForStatus() {
    switch (status) {
      case ActivityStatus.open:
        return (Colors.green.shade50, Colors.green.shade800);
      case ActivityStatus.ongoing:
        return (Colors.orange.shade50, Colors.orange.shade900);
      case ActivityStatus.closed:
        return (Colors.grey.shade100, Colors.grey.shade600);
    }
  }

  @override
  Widget build(BuildContext context) {
    final (backgroundColor, textColor) = _colorsForStatus();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: textColor.withValues(alpha: 0.3)),
      ),
      child: Text(
        status.label,
        style: TextStyle(
          color: textColor,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
