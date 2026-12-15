import 'package:flutter/material.dart';

/// สถานะของกิจกรรม
enum ActivityStatus {
  open,     // เปิดรับสมัคร
  ongoing,  // กำลังจัดกิจกรรม
  closed,   // ปิดรับสมัคร/เสร็จสิ้น
}

/// ส่วนขยายสำหรับแปลงสถานะกิจกรรมเป็นข้อความภาษาไทย
extension ActivityStatusExtension on ActivityStatus {
  String get label {
    switch (this) {
      case ActivityStatus.open:
        return 'เปิดรับสมัคร';
      case ActivityStatus.ongoing:
        return 'กำลังจัดกิจกรรม';
      case ActivityStatus.closed:
        return 'ปิดรับสมัคร';
    }
  }
}

/// คลาสโมเดลสำหรับเก็บข้อมูลกิจกรรม
class Activity {
  final String id;
  final String title;
  final String category;
  final String date;
  final String time;
  final String location;
  final ActivityStatus status;
  final IconData icon;
  final String imagePath;

  const Activity({
    required this.id,
    required this.title,
    required this.category,
    required this.date,
    required this.time,
    required this.location,
    required this.status,
    required this.icon,
    required this.imagePath,
  });
}

/// ข้อมูลตัวอย่างกิจกรรม 5 รายการสำหรับนำไปแสดงผลบนหน้าจอ
final List<Activity> mockActivities = [
  const Activity(
    id: '1',
    title: 'อบรมเชิงปฏิบัติการ Flutter & Mobile App Development',
    category: 'วิชาการ',
    date: '28 พ.ย. 2026',
    time: '09:00 - 16:00 น.',
    location: 'ห้องปฏิบัติการคอมพิวเตอร์ 402',
    status: ActivityStatus.open,
    icon: Icons.code,
    imagePath: 'assets/images/activity_1.jpg',
  ),
  const Activity(
    id: '2',
    title: 'ค่ายอาสาพัฒนาชนบทและสิ่งแวดล้อม ครั้งที่ 15',
    category: 'บำเพ็ญประโยชน์',
    date: '5 - 7 ธ.ค. 2026',
    time: 'ตลอด 3 วัน 2 คืน',
    location: 'โรงเรียนบ้านหนองขาม จ.นครนายก',
    status: ActivityStatus.open,
    icon: Icons.volunteer_activism,
    imagePath: 'assets/images/activity_2.jpg',
  ),
  const Activity(
    id: '3',
    title: 'การแข่งขันฟุตซอลและแบดมินตันกระชับมิตรนิสิต',
    category: 'กีฬา',
    date: '12 ธ.ค. 2026',
    time: '16:30 - 20:00 น.',
    location: 'อาคารศูนย์กีฬาและนันทนาการ 2',
    status: ActivityStatus.ongoing,
    icon: Icons.sports_soccer,
    imagePath: 'assets/images/activity_3.jpg',
  ),
  const Activity(
    id: '4',
    title: 'ติวเข้มทบทวนสรุปเนื้อหาก่อนสอบกลางภาค',
    category: 'วิชาการ',
    date: '15 ธ.ค. 2026',
    time: '13:00 - 16:30 น.',
    location: 'ห้องประชุมใหญ่ ชั้น 3 คณะวิทยาการสารสนเทศ',
    status: ActivityStatus.open,
    icon: Icons.menu_book,
    imagePath: 'assets/images/activity_4.jpg',
  ),
  const Activity(
    id: '5',
    title: 'นิทรรศการแสดงผลงานโครงงานนวัตกรรมดิจิทัล',
    category: 'วิชาการ',
    date: '20 ธ.ค. 2026',
    time: '09:00 - 15:00 น.',
    location: 'ลานกิจกรรมอเนกประสงค์ ชั้น 1',
    status: ActivityStatus.closed,
    icon: Icons.lightbulb_outline,
    imagePath: 'assets/images/activity_5.jpg',
  ),
];
