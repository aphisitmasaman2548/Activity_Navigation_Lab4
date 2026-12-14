# Lab 04 • Activity Navigation & Route Stack (Flutter)

ปฏิบัติการพัฒนาระบบนำทางด้วย **Bottom Navigation Bar**, **IndexedStack** และ **Route Stack (`Navigator.push` / `Navigator.pop`)** สำหรับแอปพลิเคชันบันทึกกิจกรรม โดยต่อยอดจาก UI ของ Lab 03 ให้สามารถสลับแท็บโดยไม่สูญเสียสถานะหน้าจอ และเปิดดูรายละเอียดกิจกรรมพร้อมส่งข้อมูลข้ามหน้าจอได้อย่างครบถ้วน

---

## 🎯 วัตถุประสงค์ (Objectives)

1. สามารถบูรณาการการนำทางแบบแถบเมนูด้านล่าง (**Bottom Navigation**) ร่วมกับการซ้อนทับหน้าจอ (**Route Stack**) ได้
2. สามารถประยุกต์ใช้ **`IndexedStack`** เพื่อรักษาสถานะของหน้าจอ (เช่น ตำแหน่งการเลื่อนรายการ) เมื่อมีการสลับแท็บไปมาได้
3. สามารถรับ-ส่งข้อมูลกิจกรรม (**`Activity` Object**) ระหว่างหน้าจอผ่าน Constructor และ **`MaterialPageRoute`** ได้อย่างถูกต้อง

---

## 🧭 สถาปัตยกรรมการนำทาง (Navigation Architecture)

```mermaid
flowchart TD
    A["MyApp (main.dart)"] --> B["MainTabScreen (IndexedStack + BottomNavigationBar)"]
    B -->|"Tab 0: กิจกรรม"| C["ActivityListScreen"]
    B -->|"Tab 1: ทักษะ"| D["หน้าทักษะ (Skills)"]
    B -->|"Tab 2: โปรไฟล์"| E["หน้าโปรไฟล์ (Profile)"]
    C -->|"onTap -> Navigator.push(Activity)"| F["ActivityDetailScreen"]
    F -->|"Navigator.pop()"| C
```

---

## 📂 โครงสร้างไฟล์สำคัญ (`my_app/lib/`)

| ไฟล์ | หน้าที่ความรับผิดชอบ |
| :--- | :--- |
| `main.dart` | จุดเริ่มต้นแอปพลิเคชัน ตั้งค่า Material 3 Theme (`Colors.indigo`) และกำหนด `home: const MainTabScreen()` |
| `models/activity.dart` | โมเดลข้อมูล `Activity`, `ActivityStatus` (`open`, `ongoing`, `closed`), `ActivityStatusExtension.label` และข้อมูลจำลอง `mockActivities` 6 รายการ |
| `widgets/activity_badges.dart` | Widget แสดงป้ายหมวดหมู่ (`ActivityCategoryBadge`) และป้ายสถานะ (`ActivityStatusBadge`) ที่ใช้ร่วมกัน |
| `screens/main_tab_screen.dart` | `MainTabScreen` (`StatefulWidget`) จัดการ `_currentIndex`, `IndexedStack` และ `BottomNavigationBar` 3 แท็บ |
| `screens/activity_list_screen.dart` | แสดงรายการกิจกรรมด้วย `ListView.builder` + `Card` + `InkWell` พร้อม `Navigator.push` ส่ง `Activity` ไปหน้ารายละเอียด |
| `screens/activity_detail_screen.dart` | รับ `Activity` ผ่าน Constructor แสดงข้อมูลครบทุกฟิลด์ และมีปุ่ม `กลับไปหน้ารายการ` เรียก `Navigator.pop(context)` |

---

## 🧪 ตารางกรณีทดสอบและการทดลองใช้งาน (Test Cases)

ทดสอบบน **Android Emulator (`Pixel_8`, Android API 37, ความละเอียด 1080×2400)** และ Automated Widget Test:

| รหัส | กรณีทดสอบ (Use Case) | ขั้นตอนการทดสอบ | ผลลัพธ์ที่คาดหวัง | สถานะ |
| :--- | :--- | :--- | :--- | :---: |
| **TC-01** | เปิดแอปพลิเคชันเริ่มต้น | เปิดแอปเข้าสู่หน้าแรก | แสดงแท็บ `กิจกรรม` (`ActivityListScreen`) พร้อมรายการกิจกรรมและ `BottomNavigationBar` 3 แท็บ | ผ่าน |
| **TC-02** | ส่งข้อมูลข้ามหน้าจอ (`Route Stack Push`) | กดที่การ์ดกิจกรรมรายการที่ 1 (*อบรมเชิงปฏิบัติการ Flutter...*) | เปิดหน้า `รายละเอียดกิจกรรม` (`ActivityDetailScreen`) แสดงรหัส `1`, สถานะ `เปิดรับสมัคร`, วันที่, เวลา, สถานที่ถูกต้อง | ผ่าน |
| **TC-03** | ย้อนกลับจาก Route Stack (`Navigator.pop`) | กดปุ่ม `กลับไปหน้ารายการ` ที่ด้านล่างหน้าจอ | ถอดหน้าจอรายละเอียดออกจาก Stack กลับมาหน้า `รายการกิจกรรมนิสิต` ได้ถูกต้อง | ผ่าน |
| **TC-04** | เลื่อนรายการและสลับไปแท็บทักษะ | เลื่อนรายการลงด้านล่าง แล้วกดแท็บ `ทักษะ` | เปลี่ยนเป็นหน้าจอ `หน้าทักษะ (Skills)` และแท็บ `ทักษะ` ถูกเลือก | ผ่าน |
| **TC-05** | สลับไปแท็บโปรไฟล์ | กดแท็บ `โปรไฟล์` บน `BottomNavigationBar` | เปลี่ยนเป็นหน้าจอ `หน้าโปรไฟล์ (Profile)` และแท็บ `โปรไฟล์` ถูกเลือก | ผ่าน |
| **TC-06** | รักษาสถานะด้วย `IndexedStack` | กดกลับมาที่แท็บ `กิจกรรม` | แท็บ `กิจกรรม` ยังคงตำแหน่งการเลื่อนรายการเดิมก่อนสลับแท็บ ไม่รีเซ็ตกลับไปบนสุด | ผ่าน |
| **TC-07** | ทดสอบส่งข้อมูลกิจกรรมสถานะอื่น | กดที่การ์ดกิจกรรมรหัส `6` (*กิจกรรมร่วมใจบริจาคโลหิต...*) | หน้ารายละเอียดแสดงรหัส `6`, หมวด `สุขภาพ`, สถานะ `ปิดรับสมัคร` และสถานที่ถูกต้องตรงกับรายการที่เลือก | ผ่าน |

---

## 📱 ภาพผลการทดลองใช้งานจริง (Screenshots)

### 1. หน้าแรกแท็บ "กิจกรรม" (TC-01) และหน้ารายละเอียดกิจกรรมผ่าน Route Stack (TC-02)
| TC-01: แท็บ 0 หน้าแรก (รายการกิจกรรมนิสิต) | TC-02: กดเลือกกิจกรรมที่ 1 (`Navigator.push`) |
| :---: | :---: |
| <img src="screenshots/01_tab_activities.png" width="280" alt="TC-01 Activity List" /> | <img src="screenshots/02_activity_detail_push.png" width="280" alt="TC-02 Activity Detail" /> |
| แสดงรายการกิจกรรมจาก `mockActivities` พร้อม `BottomNavigationBar` ที่แท็บ `กิจกรรม` | แสดงข้อมูล `Activity` รหัส `1` สถานะ `เปิดรับสมัคร` และปุ่ม `กลับไปหน้ารายการ` (`Navigator.pop`) |

### 2. การเลื่อนรายการและการสลับแท็บด้วย `BottomNavigationBar` (TC-03, TC-04, TC-05)
| TC-04 (ก่อนสลับ): เลื่อนรายการลงด้านล่าง | TC-04: สลับไปแท็บ "ทักษะ" | TC-05: สลับไปแท็บ "โปรไฟล์" |
| :---: | :---: | :---: |
| <img src="screenshots/03_tab_activities_scrolled.png" width="240" alt="TC-04 Scrolled List" /> | <img src="screenshots/04_tab_skills.png" width="240" alt="TC-04 Skills Tab" /> | <img src="screenshots/05_tab_profile.png" width="240" alt="TC-05 Profile Tab" /> |
| ย้อนกลับจากหน้ารายละเอียดและเลื่อนรายการลงมายังกิจกรรมด้านล่าง | กดแท็บ `ทักษะ` แสดงข้อความ `หน้าทักษะ (Skills)` | กดแท็บ `โปรไฟล์` แสดงข้อความ `หน้าโปรไฟล์ (Profile)` |

### 3. การรักษาสถานะด้วย `IndexedStack` และการส่งข้อมูลกิจกรรมอื่น (TC-06, TC-07)
| TC-06: กลับมาแท็บ "กิจกรรม" (`IndexedStack`) | TC-07: กดดูรายละเอียดกิจกรรมรหัส 6 |
| :---: | :---: |
| <img src="screenshots/06_indexedstack_preserved.png" width="280" alt="TC-06 IndexedStack State Preserved" /> | <img src="screenshots/07_detail_closed_status.png" width="280" alt="TC-07 Detail Closed Status" /> |
| ตำแหน่งการเลื่อนของรายการยังคงอยู่ที่เดิมเหมือนภาพ `03_tab_activities_scrolled.png` | ทดสอบส่งข้อมูลกิจกรรมรหัส `6` สถานะ `ปิดรับสมัคร` แสดงผลครบถ้วนถูกต้อง |

---

## ✅ ผลการตรวจสอบคุณภาพโค้ดและชุดทดสอบอัตโนมัติ

* **`flutter analyze`**: ผ่าน (`No issues found!`)
* **`flutter test`** (`test/widget_test.dart`): ผ่านครบทั้ง 2 ชุดทดสอบ (`All tests passed!`)
  1. `BottomNavigationBar switches tabs and IndexedStack preserves scroll state` — ผ่าน
  2. `Tapping an activity card pushes ActivityDetailScreen with data and pops back` — ผ่าน

---

## 🚀 วิธีการรันโปรเจกต์ (How to Run)

1. เข้าไปที่โฟลเดอร์ `my_app`:
   ```bash
   cd my_app
   ```
2. ติดตั้ง Dependencies:
   ```bash
   flutter pub get
   ```
3. รันชุดทดสอบ:
   ```bash
   flutter test
   ```
4. รันแอปพลิเคชันบน Emulator หรืออุปกรณ์จริง:
   ```bash
   flutter run
   ```

> **เอกสารรายงานสำหรับส่งตรวจ (PDF):** [Lab04_Activity_Navigation_Report_6720210055.pdf](Lab04_Activity_Navigation_Report_6720210055.pdf)

---

## 👨‍💻 ผู้พัฒนา

* **ชื่อ-นามสกุล:** Aphisit Masaman (อภิษิฐน์ มะสมัน)
* **รหัสนิสิต:** 6720210055
