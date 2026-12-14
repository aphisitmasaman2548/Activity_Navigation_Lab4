# Lab 04: Activity Navigation & Route Stack (Flutter)

ปฏิบัติการพัฒนาระบบนำทางด้วย Bottom Navigation Bar, IndexedStack และ Route Stack (`Navigator.push` / `Navigator.pop`) สำหรับแอปพลิเคชันบันทึกกิจกรรม

## 1. วัตถุประสงค์

1. สามารถบูรณาการการนำทางแบบแถบเมนูด้านล่าง (Bottom Navigation) ร่วมกับการซ้อนทับหน้าจอ (Route Stack) ได้
2. สามารถประยุกต์ใช้ `IndexedStack` เพื่อรักษาสถานะของหน้าจอเมื่อมีการสลับแท็บไปมาได้
3. สามารถรับ-ส่งข้อมูลกิจกรรม (`Activity` Object) ระหว่างหน้าจอผ่าน `MaterialPageRoute` และ Constructor ได้อย่างถูกต้อง

## 2. โครงสร้างไฟล์สำคัญ (`my_app/lib/`)

| ไฟล์ | หน้าที่ความรับผิดชอบ |
| :--- | :--- |
| `main.dart` | จุดเริ่มต้นแอปพลิเคชัน ตั้งค่า `MyApp` และกำหนด `home: const MainTabScreen()` |
| `models/activity.dart` | โมเดลข้อมูล `Activity`, `ActivityStatus` (`open`, `ongoing`, `closed`), ส่วนขยายข้อความสถานะภาษาไทย และข้อมูลจำลอง `mockActivities` 6 รายการ |
| `widgets/activity_badges.dart` | Widget `ActivityCategoryBadge` และ `ActivityStatusBadge` สำหรับแสดงหมวดหมู่และสถานะกิจกรรม |
| `screens/main_tab_screen.dart` | `MainTabScreen` (`StatefulWidget`) จัดการ `_currentIndex`, `IndexedStack` และ `BottomNavigationBar` 3 แท็บ (`กิจกรรม`, `ทักษะ`, `โปรไฟล์`) |
| `screens/activity_list_screen.dart` | แสดงรายการกิจกรรมด้วย `ListView.builder` พร้อม `InkWell` เรียก `Navigator.push` ส่งอ็อบเจกต์ `Activity` ไปยังหน้ารายละเอียด |
| `screens/activity_detail_screen.dart` | รับ `Activity` ผ่าน Constructor แสดงรายละเอียดกิจกรรมทั้งหมด และมีปุ่ม `กลับไปหน้ารายการ` ที่เรียก `Navigator.pop(context)` |

## 3. ตารางกรณีทดสอบและผลการทดลองใช้งาน (Test Cases)

ทดสอบบน Android Emulator (`Pixel_8`, ความละเอียด 1080×2400)

| รหัส | กรณีทดสอบและขั้นตอน | ภาพหน้าจอประกอบ | คำอธิบายผลการทดสอบ (ยืนยันการผ่าน) |
| :--- | :--- | :---: | :--- |
| **TC-01** | **เปิดแอปพลิเคชันเริ่มต้น**<br>เปิดแอปพลิเคชันเข้าสู่หน้าแรก | <img src="screenshots/01_tab_activities.png" width="180" alt="TC-01" /> | **ผ่าน:** แสดงหน้า `รายการกิจกรรมนิสิต` ในแท็บ `กิจกรรม` (Index 0) มีรายการกิจกรรมจาก `mockActivities` แสดงผลครบถ้วน และแถบ `BottomNavigationBar` ด้านล่างแสดงสถานะเลือกอยู่ที่แท็บ `กิจกรรม` |
| **TC-02** | **ส่งข้อมูลข้ามหน้าจอ (`Navigator.push`)**<br>กดที่การ์ดกิจกรรมรายการที่ 1 (*อบรมเชิงปฏิบัติการ Flutter & Mobile App Development*) | <img src="screenshots/02_activity_detail_push.png" width="180" alt="TC-02" /> | **ผ่าน:** ระบบเปิดหน้า `รายละเอียดกิจกรรม` (`ActivityDetailScreen`) ซ้อนทับบน Route Stack ได้ถูกต้อง โดยรับอ็อบเจกต์ `Activity` รหัส `1` มาแสดงชื่อ, หมวด `วิชาการ`, สถานะ `เปิดรับสมัคร`, วันที่, เวลา และสถานที่ตรงกับรายการที่เลือก |
| **TC-03** | **ย้อนกลับจาก Route Stack (`Navigator.pop`)**<br>กดปุ่ม `กลับไปหน้ารายการ` แล้วเลื่อนรายการลงด้านล่าง | <img src="screenshots/03_tab_activities_scrolled.png" width="180" alt="TC-03" /> | **ผ่าน:** กดปุ่ม `กลับไปหน้ารายการ` แล้วหน้าจอรายละเอียดถูกถอดออกจาก Stack กลับมายังหน้า `รายการกิจกรรมนิสิต` ได้ถูกต้อง และสามารถเลื่อนรายการลงมาดูรายการรหัส 3–6 ได้ตามปกติ |
| **TC-04** | **สลับไปยังแท็บทักษะ**<br>จากสถานะที่เลื่อนรายการไว้ กดเลือกแท็บ `ทักษะ` บนแถบเมนูด้านล่าง | <img src="screenshots/04_tab_skills.png" width="180" alt="TC-04" /> | **ผ่าน:** แถบเมนูด้านล่างเปลี่ยนตัวเลือกมาที่แท็บ `ทักษะ` (Index 1) และแสดงหน้าจอ `หน้าทักษะ (Skills)` ได้ถูกต้อง |
| **TC-05** | **สลับไปยังแท็บโปรไฟล์**<br>กดเลือกแท็บ `โปรไฟล์` บนแถบเมนูด้านล่าง | <img src="screenshots/05_tab_profile.png" width="180" alt="TC-05" /> | **ผ่าน:** แถบเมนูด้านล่างเปลี่ยนตัวเลือกมาที่แท็บ `โปรไฟล์` (Index 2) และแสดงหน้าจอ `หน้าโปรไฟล์ (Profile)` ได้ถูกต้อง |
| **TC-06** | **รักษาสถานะหน้าจอด้วย `IndexedStack`**<br>กดสลับจากแท็บ `โปรไฟล์` กลับมาที่แท็บ `กิจกรรม` | <img src="screenshots/06_indexedstack_preserved.png" width="180" alt="TC-06" /> | **ผ่าน:** เมื่อกลับมาที่แท็บ `กิจกรรม` ตำแหน่งการเลื่อนของ `ListView.builder` ยังคงค้างอยู่ที่รายการรหัส 3–6 เหมือนภาพใน TC-03 ไม่ถูกรีเซ็ตกลับไปบนสุด ยืนยันว่า `IndexedStack` รักษา State ของหน้าจอไว้ได้จริง |
| **TC-07** | **ทดสอบส่งข้อมูลกิจกรรมสถานะอื่น**<br>กดที่การ์ดกิจกรรมรหัส `6` (*กิจกรรมร่วมใจบริจาคโลหิตเพื่อโรงพยาบาลศูนย์*) | <img src="screenshots/07_detail_closed_status.png" width="180" alt="TC-07" /> | **ผ่าน:** หน้ารายละเอียดรับข้อมูลกิจกรรมรหัส `6` มาแสดงผลได้ถูกต้องตามรายการที่เลือก โดยแสดงหมวด `สุขภาพ`, สถานะ `ปิดรับสมัคร`, วันที่ `24 ธ.ค. 2026`, เวลา `09:00 - 14:00 น.` และสถานที่ `อาคารกิจกรรมนิสิต ชั้น 1` |

## 4. ผลการตรวจสอบอัตโนมัติ (`flutter analyze` และ `flutter test`)

```text
Analyzing my_app...
No issues found! (ran in 1.3s)

00:00 +0: loading L:/my_app/test/widget_test.dart
00:00 +0: BottomNavigationBar switches tabs and IndexedStack preserves scroll state
00:00 +1: Tapping an activity card pushes ActivityDetailScreen with data and pops back
00:01 +2: All tests passed!
```

* รายงานเอกสารฉบับ PDF: [Lab04_Activity_Navigation_Report_6720210055.pdf](Lab04_Activity_Navigation_Report_6720210055.pdf)

## 5. วิธีการรันโปรเจกต์

```bash
cd my_app
flutter pub get
flutter test
flutter run
```

## 6. ผู้พัฒนา

* ชื่อ-นามสกุล: Aphisit Masaman (อภิษิฐน์ มะสมัน)
* รหัสนิสิต: 6720210055
