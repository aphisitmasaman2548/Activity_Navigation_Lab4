import 'package:flutter/material.dart';
import '../models/activity.dart';

class ActivityDetailScreen extends StatelessWidget {
  // ประกาศตัวแปรเพื่อรับข้อมูลจาก Constructor
  final Activity activity;

  const ActivityDetailScreen({super.key, required this.activity});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('รายละเอียดกิจกรรม')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.asset(
                      activity.imagePath,
                      width: double.infinity,
                      height: 200,
                      fit: BoxFit.cover,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'ชื่อกิจกรรม: ${activity.title}',
                      style: const TextStyle(fontSize: 22),
                    ),
                    const SizedBox(height: 10),
                    Text('รหัสกิจกรรม: ${activity.id}'),
                    Text('หมวดหมู่: ${activity.category}'),
                    Text('สถานะปัจจุบัน: ${activity.status.label}'),
                    Text('วันที่: ${activity.date} (${activity.time})'),
                    Text('สถานที่: ${activity.location}'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // ถอดหน้าจอนี้ออกจาก Stack เพื่อย้อนกลับ
                  Navigator.pop(context);
                },
                child: const Text('กลับไปหน้ารายการ'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
