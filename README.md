# FiveM / RedM Windows Optimizer

PowerShell Utility สำหรับ **ปรับแต่ง Windows เพื่อการเล่น FiveM / RedM**, ล้างไฟล์ Cache ที่ไม่จำเป็น และจัดการ **Process Priority แบบถาวร** เพื่อไม่ต้องตั้งค่า Priority ใหม่ทุกครั้งที่ปิดและเปิดเกม

โปรเจกต์นี้ออกแบบมาเพื่อรวมขั้นตอน Optimize ที่ต้องทำซ้ำ ๆ ให้สามารถจัดการได้จาก PowerShell Script ตัวเดียว

> เหมาะสำหรับผู้เล่น FiveM / RedM ที่ต้องการลดไฟล์ขยะ, จัดการ Cache และตั้งค่าการทำงานของ Process ให้เป็นระบบมากขึ้น

---

## Features

### FiveM / RedM Cache Cleaner

รองรับการล้าง Cache ที่ไม่จำเป็นของ FiveM / RedM เช่น

* Cache จากการเข้าเซิร์ฟเวอร์
* Temporary Cache
* ไฟล์ชั่วคราวที่สะสมจากการใช้งาน
* Cache บางส่วนที่สามารถสร้างใหม่ได้อัตโนมัติ
* ลดปัญหาที่เกิดจาก Cache เก่าหรือ Cache เสีย

ระบบควรหลีกเลี่ยงการลบไฟล์สำคัญของตัวเกมและข้อมูลที่ไม่เกี่ยวข้องกับ Cache

---

### Windows Optimization

ปรับแต่ง Windows สำหรับการเล่นเกมโดยเน้นลด Process และงานเบื้องหลังที่ไม่จำเป็น

ตัวอย่างการ Optimize:

* ปรับค่าที่เกี่ยวข้องกับ Gaming Performance
* ลด Background Process ที่ไม่จำเป็น
* จัดการ Temporary Files
* ปรับค่าการทำงานบางส่วนของ Windows
* ลดการใช้ Resource ที่ไม่จำเป็นระหว่างเล่นเกม
* เตรียม Environment ก่อนเปิด FiveM / RedM

การ Optimize จะเน้นความสมดุลระหว่าง **Performance, Stability และ Compatibility**

---

### Permanent Process Priority

หนึ่งในฟีเจอร์หลักของโปรเจกต์

ปกติเมื่อกำหนด Process Priority ผ่าน Task Manager เช่น

```text
Normal
Above Normal
High
```

ค่าดังกล่าวจะมีผลเฉพาะ Process ที่กำลังทำงานอยู่

เมื่อปิด FiveM / RedM และเปิดเกมใหม่ Windows จะสร้าง Process ใหม่ และ Priority จะกลับไปเป็นค่าเริ่มต้นอีกครั้ง

Optimizer นี้ถูกออกแบบให้สามารถกำหนด Priority สำหรับ Process เป้าหมายแบบ **Persistent** เพื่อให้ Windows นำค่าที่กำหนดกลับมาใช้อัตโนมัติเมื่อ Process ถูกเปิดใหม่

จึงไม่จำเป็นต้องเปิด Task Manager และตั้ง Priority ใหม่ทุกครั้ง

---

## Supported Applications

ออกแบบมาสำหรับ

```text
FiveM
RedM
Rockstar Games Launcher
RDR2
GTA V
```

รวมถึง Process ที่เกี่ยวข้องตาม Configuration ของ Script

---

## Requirements

* Windows 10 / Windows 11
* PowerShell
* Administrator Permission
* FiveM หรือ RedM

แนะนำให้ใช้ Windows รุ่นที่ได้รับการอัปเดตล่าสุด

---

## Installation

ดาวน์โหลด Repository

```bash
git clone <YOUR_REPOSITORY_URL>
```

หรือ

```text
Code
→ Download ZIP
```

จากนั้น Extract ไฟล์ไปยังตำแหน่งที่ต้องการ

ตัวอย่าง:

```text
C:\FiveM-RedM-Optimizer\
```

---

## Usage

คลิกขวาที่ PowerShell Script แล้วเลือก

```text
Run with PowerShell
```

หรือเปิด PowerShell ด้วยสิทธิ์ Administrator

```powershell
cd "C:\FiveM-RedM-Optimizer"
```

จากนั้นรัน Script

```powershell
.\optimizer.ps1
```

> ชื่อไฟล์สามารถเปลี่ยนให้ตรงกับชื่อ Script จริงของโปรเจกต์ได้

---

## Administrator Permission

บางฟังก์ชันจำเป็นต้องใช้สิทธิ์ Administrator เนื่องจากมีการแก้ไขค่าระดับ System ของ Windows

แนะนำให้เปิด

```text
PowerShell
→ Run as administrator
```

ก่อนใช้งาน

หากไม่มีสิทธิ์ Administrator บาง Feature อาจไม่สามารถทำงานได้

---

## PowerShell Execution Policy

หาก Windows ไม่อนุญาตให้รัน `.ps1` และแสดงข้อความเกี่ยวกับ Execution Policy สามารถตรวจสอบค่าปัจจุบันด้วย

```powershell
Get-ExecutionPolicy
```

สำหรับการรันเฉพาะ PowerShell Session ปัจจุบันสามารถใช้

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
```

จากนั้นรัน Script ตามปกติ

```powershell
.\optimizer.ps1
```

การใช้ `-Scope Process` จะมีผลเฉพาะ PowerShell Window ปัจจุบัน และจะกลับเป็นค่าเดิมเมื่อปิด PowerShell

---

## How Permanent Priority Works

Windows จะไม่จดจำ Priority ที่ตั้งจาก Task Manager หลังจาก Process ถูกปิด

ตัวอย่าง:

```text
RedM.exe
Priority = High
```

เมื่อปิดเกม:

```text
RedM.exe → Process Terminated
```

เมื่อเปิดเกมใหม่:

```text
RedM.exe → New Process
Priority → Default
```

ระบบ Persistent Priority ของโปรเจกต์แก้ปัญหานี้โดยเก็บ Configuration สำหรับ Process ที่กำหนดไว้

ตัวอย่างแนวคิด:

```text
RedM.exe
    ↓
Windows detects process
    ↓
Apply configured priority
    ↓
High Priority
```

ทำให้การตั้งค่าถูกนำกลับมาใช้หลังจากเปิดเกมใหม่

---

## Recommended Priority

โดยทั่วไปแนะนำ

```text
Above Normal
```

หรือ

```text
High
```

สำหรับ Process หลักของเกม หากเครื่องและระบบรองรับได้อย่างเสถียร

### ไม่แนะนำ

```text
Realtime
```

การตั้ง Process เป็น `Realtime` ไม่ได้หมายความว่าเกมจะเร็วขึ้นเสมอไป และสามารถแย่ง CPU Time จาก Process สำคัญของ Windows เช่น Input, Audio, Network และ System Process ได้

ผลลัพธ์อาจกลายเป็น:

```text
FPS ดีขึ้น 0
Windows ค้าง +1
```

ดังนั้น Script ควรหลีกเลี่ยงการใช้ `Realtime` เป็นค่าเริ่มต้น

---

## Cache Cleaning

ก่อนล้าง Cache แนะนำให้ปิด

```text
FiveM
RedM
Rockstar Games Launcher
```

เพื่อป้องกันไฟล์ถูกใช้งานอยู่ระหว่างการล้าง

หลังล้าง Cache การเปิด FiveM / RedM ครั้งแรกอาจใช้เวลามากกว่าปกติเล็กน้อย เนื่องจาก Client จำเป็นต้องสร้างหรือดาวน์โหลด Cache บางส่วนใหม่

นี่เป็นพฤติกรรมปกติ

---

## What This Tool Does NOT Do

โปรเจกต์นี้ไม่ใช่เครื่องมือเพิ่ม FPS แบบมหัศจรรย์

ประสิทธิภาพของ FiveM / RedM ยังขึ้นอยู่กับ

```text
CPU
GPU
RAM
Storage
Windows
Driver
Server Optimization
Resource Optimization
NUI
Network
Game Settings
```

Optimizer สามารถช่วยลดปัจจัยบางอย่างจากฝั่ง Windows และ Client ได้ แต่ไม่สามารถแก้ Server Script ที่กิน CPU หรือ Resource ที่ Optimize มาไม่ดีได้

ถ้า Server รัน resource 300 ตัวแล้วทุกตัว `while true do Wait(0)` ต่อให้ PowerShell ใส่เสื้อคลุมพ่อมดก็ช่วยได้ไม่หมด

---

## Safety

ก่อนใช้งาน Script ที่แก้ไข Windows Configuration แนะนำให้

* อ่าน Source Code ก่อนใช้งาน
* สร้าง Restore Point
* Backup ค่าที่ Script กำลังจะแก้ไข
* ไม่ปิด Windows Service แบบสุ่ม
* ไม่ลบ Folder ที่ไม่สามารถยืนยันได้ว่าเป็น Cache
* ไม่ใช้ Realtime Priority โดยไม่จำเป็น

โปรเจกต์ควรมีระบบ Restore สำหรับค่าที่มีการแก้ไขแบบ Persistent

---

## Restore / Reset

หากต้องการยกเลิก Optimization ควรสามารถเลือก Restore เพื่อ

```text
Reset Process Priority
Restore Windows Settings
Remove Persistent Configuration
Restore Optimization Settings
```

หลัง Restore อาจจำเป็นต้อง Restart Windows เพื่อให้ค่าบางส่วนกลับมาใช้งานอย่างสมบูรณ์

---

## Recommended Workflow

```text
1. ปิด FiveM / RedM
2. เปิด Optimizer ด้วย Administrator
3. ล้าง Cache
4. Optimize Windows
5. ตั้ง Process Priority
6. Restart เครื่อง หากมีการแก้ System Configuration
7. เปิด FiveM / RedM
```

สำหรับการใช้งานครั้งถัดไป หากตั้ง Persistent Priority สำเร็จแล้ว ไม่จำเป็นต้องตั้ง Priority ใหม่ทุกครั้ง

---

## Performance Philosophy

เป้าหมายของโปรเจกต์ไม่ใช่การปิดทุกอย่างใน Windows เพื่อให้ตัวเลขดูแรง

แต่คือ

```text
Remove unnecessary work
Keep required Windows services
Prioritize the game correctly
Clean disposable cache
Maintain system stability
```

Performance ที่ดีควรมาพร้อม Stability

FPS เพิ่มขึ้นเล็กน้อยแต่เกม Crash ทุก 20 นาทีไม่นับว่า Optimize สำเร็จ

---

## Compatibility

| Platform              | Support                    |
| --------------------- | -------------------------- |
| Windows 10            | Supported                  |
| Windows 11            | Supported                  |
| FiveM                 | Supported                  |
| RedM                  | Supported                  |
| GTA V                 | Depending on configuration |
| Red Dead Redemption 2 | Depending on configuration |
| Linux                 | Not Supported              |
| macOS                 | Not Supported              |

---

## Disclaimer

โปรเจกต์นี้มีการใช้งาน PowerShell และอาจมีการแก้ไข Windows Configuration

ผู้ใช้งานควรตรวจสอบ Source Code และเข้าใจการเปลี่ยนแปลงก่อนใช้งาน

ผลลัพธ์ด้าน Performance อาจแตกต่างกันตาม Hardware, Windows Configuration, Driver, FiveM/RedM Server และ Resource ที่ใช้งาน

ผู้พัฒนาไม่รับประกันว่า Script จะสามารถเพิ่ม FPS ได้ในทุกเครื่อง

---

## Contributing

สามารถเปิด

```text
Issue
```

สำหรับ

* Bug Report
* Compatibility Issue
* Optimization Suggestion
* FiveM / RedM Cache Path ที่ควรเพิ่ม
* Windows Version ที่พบปัญหา

หรือเปิด

```text
Pull Request
```

เพื่อช่วยปรับปรุงโปรเจกต์ได้

---

## Bug Report

เมื่อแจ้งปัญหา กรุณาระบุ

```text
Windows Version:
CPU:
GPU:
RAM:
FiveM / RedM:
Script Version:

Problem:
Expected Result:
Actual Result:

PowerShell Error:
```

หากมี Error Log สามารถแนบมาพร้อม Issue ได้

---

## License

กำหนด License ตามรูปแบบการเผยแพร่ของโปรเจกต์

หากเป็น Open Source สามารถเลือก License เช่น

```text
MIT License
```

หากไม่อนุญาตให้นำ Source ไปขายต่อหรือแจกจ่ายใหม่ ควรกำหนด License ของโปรเจกต์ให้ชัดเจนแทนการใช้ MIT

---

## Project Goals

เป้าหมายหลักของโปรเจกต์:

```text
Clean
Optimize
Prioritize
Persist
Restore
```

ทำให้การจัดการเครื่องสำหรับ FiveM / RedM เป็นขั้นตอนที่ง่ายขึ้น สามารถตรวจสอบได้ และไม่ต้องกลับมาตั้งค่าซ้ำทุกครั้งที่เปิดเกม
