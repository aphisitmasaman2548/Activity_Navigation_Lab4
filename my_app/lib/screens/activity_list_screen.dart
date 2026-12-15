import 'package:flutter/material.dart';
import '../models/activity.dart';
import 'activity_detail_screen.dart';

class ActivityListScreen extends StatelessWidget {
  const ActivityListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('กิจกรรมที่ลงทะเบียน')),
      body: ListView.builder(
        itemCount: mockActivities.length,
        itemBuilder: (context, index) {
          final activity = mockActivities[index];

          return ListTile(
            leading: Icon(activity.icon),
            title: Text(activity.title),
            subtitle: Text('สถานะ: ${activity.status.label}'),
            onTap: () {
              // Push ไปหน้ารายละเอียด และส่ง Object activity ไปด้วย
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ActivityDetailScreen(activity: activity),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
