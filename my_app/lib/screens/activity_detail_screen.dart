import 'package:flutter/material.dart';
import '../models/activity.dart';
import '../widgets/activity_badges.dart';

/// หน้าจอแสดงรายละเอียดของกิจกรรมที่รับข้อมูลมาจากหน้ารายการผ่าน Route Stack
class ActivityDetailScreen extends StatelessWidget {
  final Activity activity;

  const ActivityDetailScreen({super.key, required this.activity});

  Widget _buildDetailRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: Colors.indigo.shade600),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey.shade600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF24292F),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FA),
      appBar: AppBar(
        title: const Text(
          'รายละเอียดกิจกรรม',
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
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Card(
                    elevation: 2,
                    shadowColor: Colors.black12,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              ActivityCategoryBadge(category: activity.category),
                              ActivityStatusBadge(status: activity.status),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Text(
                            activity.title,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF24292F),
                              height: 1.35,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Divider(height: 1, color: Colors.grey.shade200),
                          const SizedBox(height: 12),
                          _buildDetailRow(
                            icon: Icons.tag,
                            label: 'รหัสกิจกรรม',
                            value: activity.id,
                          ),
                          _buildDetailRow(
                            icon: Icons.info_outline,
                            label: 'สถานะปัจจุบัน',
                            value: activity.status.label,
                          ),
                          _buildDetailRow(
                            icon: Icons.calendar_today_outlined,
                            label: 'วันที่จัดกิจกรรม',
                            value: activity.date,
                          ),
                          _buildDetailRow(
                            icon: Icons.access_time,
                            label: 'เวลา',
                            value: activity.time,
                          ),
                          _buildDetailRow(
                            icon: Icons.location_on_outlined,
                            label: 'สถานที่',
                            value: activity.location,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    // ถอดหน้าจอนี้ออกจาก Route Stack เพื่อย้อนกลับไปหน้ารายการ
                    Navigator.pop(context);
                  },
                  icon: const Icon(Icons.arrow_back),
                  label: const Text(
                    'กลับไปหน้ารายการ',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigo.shade600,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
