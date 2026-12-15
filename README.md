# Lab 04: Activity Navigation & Route Stack (Flutter)

ปฏิบัติการพัฒนาระบบนำทางด้วย Bottom Navigation Bar, IndexedStack และ Route Stack (`Navigator.push` / `Navigator.pop`) สำหรับแอปพลิเคชันบันทึกกิจกรรม โดยอิงโครงสร้างหน้าจอที่เรียบง่ายตามเอกสารปฏิบัติการ

## 1. วัตถุประสงค์

1. สามารถบูรณาการการนำทางแบบแถบเมนูด้านล่าง (Bottom Navigation) ร่วมกับการซ้อนทับหน้าจอ (Route Stack) ได้
2. สามารถประยุกต์ใช้ `IndexedStack` เพื่อรักษาสถานะของหน้าจอเมื่อมีการสลับแท็บไปมาได้
3. สามารถรับ-ส่งข้อมูลกิจกรรม (`Activity` Object) ระหว่างหน้าจอผ่าน `MaterialPageRoute` และ Constructor ได้อย่างถูกต้อง

## 2. โครงสร้างไฟล์สำคัญ (`my_app/lib/`)

| ไฟล์ | หน้าที่ความรับผิดชอบ |
| :--- | :--- |
| `main.dart` | จุดเริ่มต้นแอปพลิเคชัน ตั้งค่า `MyApp` และกำหนด `home: const MainTabScreen()` |
| `models/activity.dart` | โมเดลข้อมูล `Activity` (มี `icon` ประจำแต่ละรายการ และ `imagePath` ภาพตัวอย่าง), `ActivityStatus`, และข้อมูลตัวอย่าง `mockActivities` จำนวน 5 กิจกรรม |
| `screens/main_tab_screen.dart` | `MainTabScreen` (`StatefulWidget`) จัดการ `_currentIndex`, `IndexedStack` และ `BottomNavigationBar` 3 แท็บ (`กิจกรรม`, `ทักษะ`, `โปรไฟล์`) |
| `screens/activity_list_screen.dart` | แสดงรายการกิจกรรม 5 รายการด้วย `ListView.builder` + `ListTile` พร้อมไอคอนประจำแต่ละรายการ และเรียก `Navigator.push` ส่งอ็อบเจกต์ `Activity` ไปหน้ารายละเอียด |
| `screens/activity_detail_screen.dart` | รับ `Activity` ผ่าน Constructor แสดงภาพตัวอย่าง (`Image.asset`) คู่กับข้อมูลกิจกรรมทั้งหมด และมีปุ่ม `กลับไปหน้ารายการ` ที่เรียก `Navigator.pop(context)` |

## 3. ตารางกรณีทดสอบและผลการทดลองใช้งาน (Test Cases)

ทดสอบบน Android Emulator (`Pixel_8`, ความละเอียด 1080×2400)

| รหัส | กรณีทดสอบและขั้นตอน | ภาพหน้าจอประกอบ | คำอธิบายผลการทดสอบ (ยืนยันการผ่าน) |
| :--- | :--- | :---: | :--- |
| **TC-01** | **เปิดแอปพลิเคชันเริ่มต้น**<br>เปิดแอปเข้าสู่หน้าแรก | <img src="screenshots/01_tab_activities.png" width="180" alt="TC-01" /> | **ผ่าน:** แสดงหน้า `กิจกรรมที่ลงทะเบียน` ในแท็บ `กิจกรรม` (Index 0) มีรายการกิจกรรมตัวอย่างครบ 5 รายการ โดยแต่ละรายการแสดงไอคอนแตกต่างกัน และแถบ `BottomNavigationBar` ด้านล่างเลือกอยู่ที่แท็บ `กิจกรรม` |
| **TC-02** | **ส่งข้อมูลและแสดงภาพตัวอย่างในหน้ารายละเอียด (`Navigator.push`)**<br>กดที่รายการที่ 1 (*อบรมเชิงปฏิบัติการ Flutter & Mobile App Development*) | <img src="screenshots/02_activity_detail_push.png" width="180" alt="TC-02" /> | **ผ่าน:** ระบบเปิดหน้า `รายละเอียดกิจกรรม` ซ้อนทับบน Route Stack โดยแสดงภาพตัวอย่าง (`activity_1.jpg`) พร้อมข้อมูลจากอ็อบเจกต์ `Activity` รหัส `1` ครบถ้วน และมีปุ่ม `กลับไปหน้ารายการ` ที่ด้านล่าง |
| **TC-03** | **ย้อนกลับจาก Route Stack (`Navigator.pop`)**<br>กดปุ่ม `กลับไปหน้ารายการ` | <img src="screenshots/03_tab_activities_back.png" width="180" alt="TC-03" /> | **ผ่าน:** กดปุ่ม `กลับไปหน้ารายการ` แล้วหน้ารายละเอียดถูกถอดออกจาก Route Stack กลับมายังหน้า `กิจกรรมที่ลงทะเบียน` ได้ถูกต้อง |
| **TC-04** | **สลับไปยังแท็บทักษะ**<br>กดเลือกแท็บ `ทักษะ` บนแถบเมนูด้านล่าง | <img src="screenshots/04_tab_skills.png" width="180" alt="TC-04" /> | **ผ่าน:** แถบเมนูด้านล่างเปลี่ยนตัวเลือกมาที่แท็บ `ทักษะ` (Index 1) และแสดงข้อความ `หน้าทักษะ (Skills)` กลางหน้าจอถูกต้อง |
| **TC-05** | **สลับไปยังแท็บโปรไฟล์**<br>กดเลือกแท็บ `โปรไฟล์` บนแถบเมนูด้านล่าง | <img src="screenshots/05_tab_profile.png" width="180" alt="TC-05" /> | **ผ่าน:** แถบเมนูด้านล่างเปลี่ยนตัวเลือกมาที่แท็บ `โปรไฟล์` (Index 2) และแสดงข้อความ `หน้าโปรไฟล์ (Profile)` กลางหน้าจอถูกต้อง |
| **TC-06** | **กลับมาที่แท็บกิจกรรมด้วย `IndexedStack`**<br>กดสลับจากแท็บ `โปรไฟล์` กลับมาที่แท็บ `กิจกรรม` | <img src="screenshots/06_indexedstack_return.png" width="180" alt="TC-06" /> | **ผ่าน:** เมื่อกลับมาที่แท็บ `กิจกรรม` หน้า `ActivityListScreen` แสดงผลต่อเนื่องทันทีโดยไม่ถูกสร้างใหม่ และผล `flutter test` ยืนยันว่า `IndexedStack` รักษาตำแหน่งการเลื่อนของ `ListView` ไว้ได้จริง |
| **TC-07** | **ทดสอบส่งข้อมูลและภาพตัวอย่างของรายการอื่น**<br>กดที่รายการที่ 5 (*นิทรรศการแสดงผลงานโครงงานนวัตกรรมดิจิทัล*) | <img src="screenshots/07_detail_item5.png" width="180" alt="TC-07" /> | **ผ่าน:** หน้ารายละเอียดแสดงภาพตัวอย่าง (`activity_5.jpg`) และข้อมูลของกิจกรรมรหัส `5` (หมวด `วิชาการ`, สถานะ `ปิดรับสมัคร`, วันที่ `20 ธ.ค. 2026`, สถานที่ `ลานกิจกรรมอเนกประสงค์ ชั้น 1`) ตรงตามรายการที่เลือก |

## 4. ผลการตรวจสอบอัตโนมัติ (`flutter analyze` และ `flutter test`)

```text
Analyzing my_app...
No issues found! (ran in 1.6s)

00:00 +0: loading L:/my_app/test/widget_test.dart
00:00 +0: Displays 5 activities with distinct icons and preserves IndexedStack state
00:00 +1: Tapping an activity card pushes ActivityDetailScreen with image and data, then pops back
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
