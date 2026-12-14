import 'package:flutter/material.dart';
import '../models/activity.dart';
import '../widgets/activity_badges.dart';
import 'activity_detail_screen.dart';

class ActivityListScreen extends StatelessWidget {
  const ActivityListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FA),
      appBar: AppBar(
        title: const Text(
          'รายการกิจกรรมนิสิต',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.indigo.shade600,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        itemCount: mockActivities.length,
        itemBuilder: (context, index) {
          final activity = mockActivities[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 14),
            elevation: 2,
            shadowColor: Colors.black12,
            clipBehavior: Clip.antiAlias,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () {
                // Push ไปหน้ารายละเอียด และส่ง Object activity ไปด้วยผ่าน Route Stack
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        ActivityDetailScreen(activity: activity),
                  ),
                );
              },
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // แถวบน: หมวดหมู่ และ สถานะ
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        ActivityCategoryBadge(category: activity.category),
                        ActivityStatusBadge(status: activity.status),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // ชื่อกิจกรรม
                    Text(
                      activity.title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF24292F),
                        height: 1.3,
                      ),
                    ),
                    const SizedBox(height: 12),

                    // เส้นคั่นแบบบางๆ
                    Divider(height: 1, color: Colors.grey.shade200),
                    const SizedBox(height: 10),

                    // ข้อมูลวันที่และเวลา (ข้อความล้วน ไม่ใส่ไอคอน)
                    Text(
                      'วันที่: ${activity.date} (${activity.time})',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey.shade700,
                      ),
                    ),
                    const SizedBox(height: 6),

                    // ข้อมูลสถานที่จัดกิจกรรม (ข้อความล้วน ไม่ใส่ไอคอน)
                    Text(
                      'สถานที่: ${activity.location}',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey.shade700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
