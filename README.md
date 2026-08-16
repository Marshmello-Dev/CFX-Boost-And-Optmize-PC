# CFX Boost And Optimize PC

**CFX Booster v3.0** คือเครื่องมือ Windows Optimization แบบ GUI ที่เขียนด้วย PowerShell + WPF สำหรับผู้เล่น **FiveM และ RedM**

ตัวโปรแกรมรวมระบบล้าง Cache, ล้างไฟล์ชั่วคราว, ตรวจสอบทรัพยากรเครื่อง, ปรับแต่ง Windows สำหรับ Gaming, ลด Input Latency, Backup / Restore ค่าเดิม และตั้ง **Process Priority แบบถาวร** ให้ FiveM / RedM

จุดประสงค์ของโปรเจกต์คือรวมงาน Optimize ที่ปกติต้องทำหลายขั้นตอนให้สามารถจัดการจากโปรแกรมเดียว และสามารถย้อนคืนค่าที่โปรแกรมแก้ไขได้

---

## Features

### FiveM & RedM Cache Cleaner

รองรับการตรวจสอบขนาดและล้างข้อมูลของ FiveM / RedM แยกเป็นหมวด

```text
Game Cache
Server Cache
Private Server Cache
Crash Dumps
Log Files
```

ตำแหน่งที่โปรแกรมจัดการ:

```text
data\cache
data\server-cache
data\server-cache-priv
crashes
logs
```

สามารถเลือกได้ทั้ง

* Scan ขนาด Cache
* ล้างเฉพาะหมวด
* ล้าง Cache ทั้งหมดของ FiveM
* ล้าง Cache ทั้งหมดของ RedM

โปรแกรมรองรับทั้ง Path มาตรฐานและ Path ที่ผู้ใช้กำหนดเอง

Default Path:

```text
%LOCALAPPDATA%\FiveM\FiveM.app
%LOCALAPPDATA%\RedM\RedM.app
```

> ควรปิด FiveM / RedM ก่อนล้าง Cache

หลังจากล้าง Cache การเข้าเซิร์ฟเวอร์ครั้งแรกอาจใช้เวลานานขึ้น เนื่องจาก Client ต้องสร้างหรือดาวน์โหลด Asset บางส่วนใหม่ ซึ่งเป็นพฤติกรรมปกติ

---

## Permanent Game Priority

หนึ่งในฟีเจอร์หลักของ CFX Booster คือการตั้ง **Process Priority แบบถาวร**

ปกติถ้าตั้ง Priority ผ่าน Task Manager:

```text
FiveM / RedM
→ Set Priority
→ High
```

ค่าจะมีผลเฉพาะ Process ที่กำลังทำงานอยู่

เมื่อปิดเกมแล้วเปิดใหม่ Windows จะสร้าง Process ใหม่ และ Priority จะกลับไปใช้ค่า Default

CFX Booster สามารถสร้าง Persistent Priority Configuration ผ่าน Windows Registry:

```text
HKLM
└─ SOFTWARE
   └─ Microsoft
      └─ Windows NT
         └─ CurrentVersion
            └─ Image File Execution Options
               └─ <Game Process>
                  └─ PerfOptions
                     └─ CpuPriorityClass
```

โปรแกรมตรวจหา Process ตัวเกมจริง เช่น

```text
FiveM_bxxxx_GTAProcess.exe
RedM_bxxxx_RDRProcess.exe
```

และกำหนดเป็น:

```text
Game Process   → High
FiveM.exe      → Above Normal
RedM.exe       → Above Normal
```

เมื่อเปิดเกมครั้งต่อไป Windows จะนำ Priority ที่กำหนดไว้มาใช้โดยอัตโนมัติ

ไม่จำเป็นต้องเปิด Task Manager แล้วตั้งใหม่ทุกครั้ง

### หลัง FiveM / RedM Update

FiveM และ RedM สามารถเปลี่ยนชื่อ Process ตาม Game Build เช่น

```text
FiveM_b3258_GTAProcess.exe
FiveM_bXXXX_GTAProcess.exe
```

หลังการอัปเดตใหญ่ แนะนำให้เปิด CFX Booster แล้วกดใช้ **Permanent Game Priority** อีกครั้ง เพื่อให้โปรแกรมตรวจหา Executable ของ Build ใหม่

---

## Manual Priority Boost

นอกจาก Priority แบบถาวรแล้ว ยังสามารถ Boost Process ที่กำลังทำงานอยู่ได้ทันที

โปรแกรมพยายามแยก Process ตัวเกมจริงออกจาก Process ช่วยเหลือ

ตัวอย่าง:

```text
FiveM_bxxxx_GTAProcess → High
RedM_bxxxx_RDRProcess  → High

FiveM.exe              → Above Normal
RedM.exe               → Above Normal
```

Process เช่น UI / Chromium / Background Helper จะไม่ถูกตั้ง High โดยไม่จำเป็น เพื่อลดโอกาสแย่ง CPU จาก Process ตัวเกม

---

## Auto Boost

มีระบบ **Auto-Boost** สำหรับคอยตรวจสอบ Process FiveM / RedM ระหว่างที่ CFX Booster เปิดอยู่

เมื่อพบ Game Process:

```text
FiveM_*_GTAProcess
RedM_*_RDRProcess
```

โปรแกรมจะตรวจสอบและรักษา Priority ไว้ที่:

```text
HIGH
```

Auto-Boost ตรวจสอบ Process เป็นระยะระหว่างที่โปรแกรมกำลังเปิดอยู่

> Auto-Boost และ Permanent Priority เป็นคนละระบบ
> Auto-Boost ต้องเปิด CFX Booster ค้างไว้ ส่วน Permanent Priority ถูกบันทึกลง Windows และทำงานแม้ไม่ได้เปิด CFX Booster

---

## Windows Gaming Tweaks

CFX Booster v3.0 มีระบบปรับแต่ง Windows แบ่งออกเป็น 3 กลุ่ม

```text
FPS Boost
Input Lag
Latency
```

ทุก Tweak สามารถ

```text
Apply
Restore
```

แยกเป็นรายรายการได้

---

## FPS Boost Tweaks

### Ultimate Performance Power Plan

เปิดใช้แผนพลังงาน:

```text
Ultimate Performance
```

หากเครื่องไม่รองรับ จะพยายามใช้:

```text
High Performance
```

ค่า Power Plan เดิมจะถูก Backup ก่อนเปลี่ยน

---

### Disable Xbox Game DVR

ปิด Background Recording ของ Xbox Game DVR ผ่าน Registry

เกี่ยวข้องกับ:

```text
GameDVR_Enabled
AppCaptureEnabled
```

---

### Enable Windows Game Mode

เปิด:

```text
Windows Game Mode
```

เพื่อให้ Windows ใช้ Gaming Scheduling ตามระบบของ Windows

---

### Hardware Accelerated GPU Scheduling

เปิด Hardware GPU Scheduling ผ่าน:

```text
HwSchMode
```

การเปลี่ยนค่านี้ต้อง Restart Windows เพื่อให้มีผลสมบูรณ์

---

### Gaming System Responsiveness

ปรับ Multimedia System Profile เช่น

```text
SystemResponsiveness
NetworkThrottlingIndex
```

---

### Game Task GPU Priority

ปรับ Multimedia Scheduler สำหรับ Task ประเภท Games:

```text
GPU Priority
Priority
Scheduling Category
```

---

### Permanent Game Priority

ตั้ง Process Priority ของ Executable FiveM / RedM แบบ Persistent ผ่าน IFEO `PerfOptions`

---

### Disable Transparency Effects

ปิด Transparency Effect ของ Windows เพื่อลด Visual Effect ที่ไม่จำเป็น

---

### Visual Effects — Best Performance

ตั้ง Windows Visual Effects ไปทาง Performance

เช่นลด Animation และ Visual Effect ของ Desktop

บางส่วนอาจต้อง Sign Out หรือ Restart Windows เพื่อให้มีผลครบ

---

### Disable Hibernation

สามารถปิด:

```text
Hibernation
```

ผ่าน:

```powershell
powercfg /h off
```

ช่วยคืนพื้นที่จาก `hiberfil.sys`

ข้อควรรู้:

```text
Disable Hibernation
→ Hibernation ใช้งานไม่ได้
→ Fast Startup อาจถูกปิดด้วย
```

สามารถ Restore กลับได้หาก Hibernation เปิดอยู่ก่อนการ Optimize

---

## Input Lag Tweaks

### Disable Mouse Acceleration

ปรับค่า:

```text
MouseSpeed
MouseThreshold1
MouseThreshold2
```

เพื่อลด Mouse Acceleration ของ Windows

---

### Keyboard Response

ปรับ:

```text
KeyboardDelay
KeyboardSpeed
```

สำหรับ Keyboard Repeat Delay และ Repeat Rate

---

### Mouse / Keyboard Queue

สามารถปรับ Queue Size ของ:

```text
MouseDataQueueSize
KeyboardDataQueueSize
```

การตั้งค่านี้ต้อง Restart Windows เพื่อให้มีผลครบ

---

### Foreground Application Priority

ปรับ:

```text
Win32PrioritySeparation
```

เพื่อเปลี่ยนลักษณะการจัดสรร CPU ระหว่าง Foreground Application และ Background Process

---

## Network Latency Tweak

มีตัวเลือกสำหรับปรับ TCP Configuration ของ Network Interface ที่ตรวจพบ

โปรแกรมสร้างค่า:

```text
TcpAckFrequency = 1
TCPNoDelay      = 1
```

ให้กับ Network Interface ที่พบใน Windows Registry

หลังเปลี่ยนค่า แนะนำให้เชื่อมต่อ Network ใหม่หรือ Restart Windows

> ผลลัพธ์ด้าน Latency ขึ้นอยู่กับ Network, ISP, Server และรูปแบบ Traffic การตั้งค่านี้ไม่ได้รับประกันว่าจะลด Ping ในทุกระบบ

---

## System Junk Cleaner

CFX Booster สามารถ Scan และล้างไฟล์ชั่วคราวจากหลายตำแหน่ง เช่น

```text
User Temp
Windows Temp
Prefetch
Windows Update Download Cache
Thumbnail Cache
Windows Error Reporting
Crash Dumps
Windows INetCache
Browser Cache
NVIDIA Shader Cache
DirectX Shader Cache
Recycle Bin
```

ก่อนล้าง โปรแกรมสามารถคำนวณขนาดโดยประมาณและแสดงพื้นที่ที่สามารถคืนได้

> การล้าง Shader Cache อาจทำให้เกมหรือ Driver ต้องสร้าง Shader Cache ใหม่ในการใช้งานครั้งถัดไป และอาจเกิดการกระตุกชั่วคราวระหว่างสร้าง Cache ใหม่

---

## Temp + DNS Cleaner

มี Quick Action สำหรับล้าง

```text
%TEMP%
C:\Windows\Temp
```

จากนั้นเรียก:

```text
ipconfig /flushdns
```

เพื่อล้าง Windows DNS Resolver Cache

---

## Backup & Restore

ก่อนที่ CFX Booster จะ Apply Tweak เป็นครั้งแรก โปรแกรมจะบันทึกค่าเดิมไว้โดยอัตโนมัติ

Backup ถูกเก็บไว้ที่:

```text
%APPDATA%\CFXBooster\backup.json
```

Configuration ของโปรแกรมเก็บที่:

```text
%APPDATA%\CFXBooster\config.json
```

ระบบ Backup รองรับทั้ง

* Backup ค่าเดิมอัตโนมัติก่อน Apply
* Backup แต่ละ Tweak
* Backup ทุก Tweak
* Restore แต่ละ Tweak
* Restore ทั้งหมด
* ลบ Backup
* แสดงเวลาที่ Backup ล่าสุด

### Original Value Protection

เมื่อ Apply Tweak ครั้งแรก โปรแกรมจะเก็บค่าเดิมไว้และจะไม่เขียนทับ Original Backup โดยอัตโนมัติ

ดังนั้น:

```text
Original Windows Value
        ↓
Backup
        ↓
Apply Tweak
        ↓
สามารถ Restore กลับค่าเดิมได้
```

---

## Custom FiveM / RedM Path

ถ้า FiveM หรือ RedM ไม่ได้ติดตั้งในตำแหน่งมาตรฐาน สามารถเลือก Folder จากหน้า Settings ได้

รองรับการเลือก:

```text
FiveM.app
RedM.app
```

หรือ Folder ที่มี `.app` อยู่ข้างใน

Path จะถูกบันทึกไว้ใน:

```text
%APPDATA%\CFXBooster\config.json
```

---

## Live Hardware Monitor

Dashboard มีระบบตรวจสอบ Hardware และ System Resource แบบ Real-Time

แสดงข้อมูล:

### CPU

```text
CPU Model
CPU Load
```

### GPU

```text
GPU Model
Driver Version
```

สำหรับ NVIDIA ที่มี `nvidia-smi` สามารถแสดงเพิ่มเติม:

```text
GPU Load
VRAM Used
VRAM Total
```

### Memory

```text
RAM Used
RAM Total
RAM Usage %
```

### Storage

ตรวจสอบ Physical / Logical Drive ที่ Windows ใช้งานอยู่ เช่น

```text
C:
D:
E:
```

พร้อมแสดง:

```text
Free Space
Total Space
Usage %
```

---

## Network Monitor

Dashboard แสดง Network Adapter ที่กำลังใช้งาน พร้อมข้อมูล

```text
Local IP
Network Adapter
Current Throughput
Ping
```

Ping Monitor ใช้:

```text
1.1.1.1
```

เพื่อวัด Round Trip Time โดยประมาณ

> ค่านี้เป็น Ping ไปยัง 1.1.1.1 ไม่ใช่ Ping ไปยัง FiveM / RedM Server ที่กำลังเล่นอยู่

---

## Thai / English UI

CFX Booster รองรับ 2 ภาษา

```text
TH
EN
```

สามารถสลับภาษาได้จาก Sidebar

ภาษาที่เลือกล่าสุดจะถูกบันทึกใน Configuration และถูกโหลดกลับมาเมื่อเปิดโปรแกรมครั้งถัดไป

---

## Activity Log

โปรแกรมมี Activity Log ภายใน GUI สำหรับแสดงสถานะการทำงาน เช่น

```text
Cache Scan
Cache Clear
Priority Change
Auto Boost
Registry Tweak
Backup
Restore
Junk Cleaner
```

ช่วยให้ตรวจสอบได้ว่าโปรแกรมกำลังทำอะไรกับระบบ

---

## Optimize All

ปุ่ม **Optimize All** จะเรียกหลายระบบต่อเนื่อง เช่น

```text
Clear FiveM Cache
Clear RedM Cache
Clear Windows Temp
Clear System Junk
Apply Windows Tweaks
```

ก่อน Apply Tweak ระบบจะ Backup ค่าที่เกี่ยวข้องไว้ก่อน

> แนะนำให้อ่านรายการ Tweak ก่อนใช้ Optimize All เนื่องจากบางค่ามีผลกับพฤติกรรม Windows ทั้งระบบ ไม่ได้มีผลเฉพาะ FiveM / RedM

---

# Installation

Repository ใช้เพียงไฟล์หลัก:

```text
CFX-Boost-And-Optimize-PC/
│
├── FiveM-RedM-Booster.ps1
├── Start-Booster.bat
└── README.md
```

ดาวน์โหลด Repository ผ่าน:

```text
Code
→ Download ZIP
```

จากนั้น Extract ไฟล์ทั้งหมดไว้ใน Folder เดียวกัน

---

# How to Start

วิธีที่แนะนำคือเปิด:

```text
Start-Booster.bat
```

ตัว Launcher จะตรวจสอบ Administrator Permission

หากยังไม่ได้เปิดด้วยสิทธิ์ Administrator ระบบจะเรียก Windows UAC เพื่อเปิดตัวเองใหม่ด้วยสิทธิ์ Admin

จากนั้นจะเปิด:

```text
FiveM-RedM-Booster.ps1
```

โดยอัตโนมัติ

---

## Start-Booster.bat

Launcher ใช้คำสั่ง PowerShell:

```powershell
-NoProfile
-ExecutionPolicy Bypass
-WindowStyle Hidden
```

PowerShell Console จะถูกซ่อน และแสดงเฉพาะ WPF GUI ของ CFX Booster

`ExecutionPolicy Bypass` มีผลกับ Process PowerShell ที่ Launcher เปิดขึ้นมาเท่านั้น ไม่ได้เปลี่ยน Execution Policy ของ Windows แบบถาวร

---

# Administrator Permission

Administrator Permission จำเป็นสำหรับฟังก์ชันที่แก้ไขค่าใน:

```text
HKEY_LOCAL_MACHINE
Power Configuration
System Temp
System Registry
Permanent Process Priority
Input Queue
GPU Scheduling
```

ดังนั้นแนะนำให้เปิดผ่าน:

```text
Start-Booster.bat
```

เสมอ

---

# What Gets Modified?

CFX Booster สามารถแก้ไขค่าภายใน

```text
HKCU
HKLM
Windows Power Plan
Hibernation
FiveM / RedM Cache
Windows Temporary Files
Network Interface TCP Parameters
```

Source Code เปิดให้อ่านได้ทั้งหมดใน:

```text
FiveM-RedM-Booster.ps1
```

แนะนำให้ตรวจสอบ Source ก่อนใช้งาน หากต้องการทราบว่าระบบจะเปลี่ยนค่าอะไรในเครื่อง

---

# Restore

หากไม่ต้องการใช้ค่าที่ Optimize แล้ว สามารถเข้า:

```text
Backup
```

หรือ

```text
Tweaks + Boost
```

แล้วเลือก:

```text
Restore
```

สำหรับรายการเดียว หรือ

```text
Restore All
```

เพื่อคืนค่าจาก Backup

หลัง Restore แนะนำให้ Restart Windows หนึ่งครั้ง

---

# Recommended Usage

```text
1. ปิด FiveM / RedM
2. เปิด Start-Booster.bat
3. อนุญาต Administrator Permission
4. Scan Cache / Junk Files
5. ล้างเฉพาะรายการที่ต้องการ
6. ตรวจสอบ Tweaks
7. Backup ค่า Windows
8. Apply Tweaks ที่ต้องการ
9. ตั้ง Permanent Game Priority
10. Restart Windows หากมีการเปลี่ยน System Tweaks
11. เปิด FiveM / RedM
```

สำหรับ Permanent Priority ไม่จำเป็นต้องตั้งใหม่ทุกครั้งที่เปิดเกม

ควร Apply ใหม่เมื่อ FiveM / RedM มีการเปลี่ยน Game Build และชื่อ Executable เปลี่ยน

---

# Important Notes

CFX Booster ไม่ใช่โปรแกรมที่รับประกันว่า:

```text
FPS จะเพิ่มแน่นอน
Ping จะลดแน่นอน
Input Lag จะหายทั้งหมด
```

ผลลัพธ์ขึ้นอยู่กับหลายปัจจัย เช่น

```text
CPU
GPU
RAM
Storage
Windows Version
GPU Driver
Background Applications
Game Settings
FiveM / RedM Resources
Server Performance
Network
ISP
```

เครื่องที่ได้รับการตั้งค่ามาดีอยู่แล้วอาจแทบไม่เห็นความแตกต่าง

เป้าหมายของโปรเจกต์คือทำให้การจัดการ Cache, Priority และ Windows Gaming Configuration ง่ายและสามารถ Restore ได้ ไม่ใช่ขายเวทมนตร์เพิ่ม FPS 300%

---

# Security & Privacy

Source Code ของโปรแกรมสามารถตรวจสอบได้โดยตรง

เวอร์ชันนี้ไม่ได้มีระบบ Login หรือ Account

โปรแกรมใช้ Network สำหรับข้อมูล Dashboard เช่นการ Ping:

```text
1.1.1.1
```

ไม่มีระบบ Auto Update หรือระบบดาวน์โหลด Executable เพิ่มจาก Internet ภายใน Source Code เวอร์ชันนี้

---

# Compatibility

| System             | Status        |
| ------------------ | ------------- |
| Windows 10         | Supported     |
| Windows 11         | Supported     |
| FiveM              | Supported     |
| RedM               | Supported     |
| Windows PowerShell | Required      |
| Linux              | Not Supported |
| macOS              | Not Supported |

---

# Troubleshooting

## FiveM / RedM Not Found

เข้า:

```text
Settings
```

แล้วเลือก Folder ของ FiveM หรือ RedM เอง

ตัวอย่าง:

```text
FiveM.app
RedM.app
```

---

## Permanent Priority ไม่เจอ Process

เปิด FiveM / RedM และเข้า Server อย่างน้อยหนึ่งครั้ง เพื่อให้ Executable ของ Game Build ถูกสร้างขึ้น

จากนั้นกลับมา Apply:

```text
Permanent Game Priority
```

อีกครั้ง

---

## หลัง Update เกม Priority หาย

Game Build ใหม่สามารถสร้าง Executable ชื่อใหม่ เช่น

```text
FiveM_b3258_GTAProcess.exe
↓
FiveM_bXXXX_GTAProcess.exe
```

ให้ Apply Permanent Priority ใหม่อีกครั้ง

---

## บาง Tweak ยังไม่เห็นผล

บางค่าต้องการ:

```text
Restart Windows
```

หรือ:

```text
Sign Out
```

ก่อนจึงจะมีผลครบ

---

# Disclaimer

โปรแกรมนี้มีการแก้ไข Windows Registry, Power Configuration, Process Priority และลบ Cache / Temporary Files

ผู้ใช้งานควรตรวจสอบ Source Code และ Backup ข้อมูลสำคัญก่อนใช้งาน

ผลลัพธ์ด้าน Performance แตกต่างกันในแต่ละเครื่อง และไม่มีการรับประกันว่าจะเพิ่ม FPS หรือลด Latency ได้ในทุกระบบ

ใช้โปรแกรมด้วยความเข้าใจว่าการปรับแต่ง Windows บางรายการมีผลกับระบบโดยรวม ไม่ใช่เฉพาะ FiveM / RedM

---

# Repository Topics

แนะนำ Topics สำหรับ GitHub:

```text
fivem
redm
cfx
powershell
wpf
windows-optimization
fivem-tools
redm-tools
cache-cleaner
gaming-performance
process-priority
windows-tweaks
rdr2
gta5
```

---

# Repository Description

```text
PowerShell WPF optimizer for FiveM & RedM with cache cleaner, Windows gaming tweaks, backup/restore and persistent game process priority.
```
