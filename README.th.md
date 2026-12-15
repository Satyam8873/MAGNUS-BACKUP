<!--
  ======================================================================
   MAGNUS BACKUP  ::  root backup & restore, no grant prompt
   Full app/data backup & restore as root: KernelSU/APatch/Magisk WebUI.

   Copyright (C) 2026  VD171
   SPDX-License-Identifier: AGPL-3.0-or-later

   Free software under the GNU AGPL v3 or later. NETWORK COPYLEFT: run a
   modified version, even as a service, and you MUST offer its source.

   Site           : https://vd171.ru
   Site           : https://vd.priv8.ru
   Site           : https://vd171.github.io/VD-Modules/
   Source         : https://github.com/VD171/VD-Backup
   GitHub         : @VD171 https://github.com/VD171
   XDA-Developers : @VD171 https://xdaforums.com/m/vd171.4699873/
   XDA thread     : https://xdaforums.com/t/VD-Backup.4807267/
   Telegram       : @VD_Priv8 https://t.me/VD_Priv8
   Channel        : @Priv8_VD https://t.me/Priv8_VD
   Discord        : @VD.Priv8 https://discord.com/users/1296831918989639721
   E-mail         : vd.priv8@pm.me
  ======================================================================
-->

# Magnus Backup

<p align="center">
  <img src="module/webroot/assets/logo-wordmark.png" alt="Magnus Backup" width="320">
</p>

<p align="center">
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/releases/latest"><img src="https://img.shields.io/github/v/release/Satyam8873/MAGNUS-BACKUP?label=release&color=0969da" alt="Release"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-AGPL--3.0--or--later-1a7f37" alt="License"></a>
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/releases"><img src="https://img.shields.io/github/downloads/Satyam8873/MAGNUS-BACKUP/total?label=downloads&color=8250df" alt="Downloads"></a>
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/stargazers"><img src="https://img.shields.io/github/stars/Satyam8873/MAGNUS-BACKUP?color=d29922" alt="Stars"></a>
</p>

<p align="center">
  <b>สำรองและกู้คืนแอปและข้อมูลอย่างครบถ้วนในสิทธิ์ root, ควบคุมทั้งหมดผ่าน WebUI.</b><br>
  โมดูล KernelSU / APatch / Magisk. ไม่มีข้อความแจ้ง "อนุญาต su" ไม่ต้องสลับ <code>sucompat</code>.
</p>

<p align="center">
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/releases">Releases</a> ·
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/th-Home">Wiki</a> ·
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/th-USER-GUIDE">คู่มือผู้ใช้</a> ·
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/th-AI-AGENTS">เอเจนต์ AI</a> ·
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/th-ARCHITECTURE">สถาปัตยกรรม</a> ·
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/th-BINARIES">ไบนารีที่มาพร้อมกัน</a> ·
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/th-CHANGELOG">บันทึกการเปลี่ยนแปลง</a> ·
  <a href="https://xdaforums.com/t/VD-Backup.4807267/">XDA thread</a>
</p>

> **Languages:** [English](README.md) · [العربية](README.ar.md) · [Čeština](README.cs.md) · [Deutsch](README.de.md) · [Español](README.es.md) · [فارسی](README.fa.md) · [Français](README.fr.md) · [हिन्दी](README.hi.md) · [Bahasa Indonesia](README.id.md) · [Italiano](README.it.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Nederlands](README.nl.md) · [Polski](README.pl.md) · [Português](README.pt.md) · [Русский](README.ru.md) · [Svenska](README.sv.md) · ไทย · [Türkçe](README.tr.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · [中文](README.zh.md)

| Home | Apps | Schedule |
|:---:|:---:|:---:|
| <img src="docs/screenshots/th/home-dark.png" alt="Home" width="100%"> | <img src="docs/screenshots/th/apps-dark.png" alt="Apps" width="100%"> | <img src="docs/screenshots/th/schedule-dark.png" alt="Schedule" width="100%"> |
| **ปลายทาง** | **การตั้งค่า** | **บันทึกกิจกรรม** |
| <img src="docs/screenshots/th/destinations-dark.png" alt="Destinations" width="100%"> | <img src="docs/screenshots/th/settings-dark.png" alt="Settings" width="100%"> | <img src="docs/screenshots/th/activitylog-dark.png" alt="Activity log" width="100%"> |

---

## ทำไม

Magnus Backup เป็น **โมดูล WebUI** ระดับ root ที่สำรองและกู้คืนแอปและข้อมูลของแอป **โดยไม่ต้องมีแอปคู่
สำหรับฟีเจอร์หลัก**: เพราะโมดูลเป็น root อยู่แล้ว จึงไม่มีอะไรให้ต้อง "อนุญาต" มันมุ่งครอบคลุมทุกสิ่งที่
แอปสำรองข้อมูลยอดนิยมทำได้ ไว้ในที่เดียวกันด้วย WebUI ที่สะอาดตา

มันถูกวางให้เป็น **ผู้สืบทอดแบบเปิดและ root-native ของ Swift Backup, Neo-Backup และ
Android-DataBackup**: การรวมสิ่งที่ทั้งสามทำได้เข้าด้วยกันภายใต้ AGPLv3 และยังสามารถนำเข้าการสำรอง
ข้อมูลเดิมของ Neo-Backup และ Android-DataBackup เพื่อให้คุณย้ายมาได้

## ฟีเจอร์

- **แอป:** APK (base + splits), ข้อมูลแอป (`/data/data`), ข้อมูลที่ป้องกันด้วยอุปกรณ์
  (`/data/user_de`), ข้อมูลภายนอก (`Android/data`), OBB, สื่อ.
- **ข้อมูลระบบ/พิเศษ:** สิทธิ์, AppOps และ (เลือกเปิดใช้) SSAID เท่าที่ root อนุญาต.
- **โหมดสำรองข้อมูล:** **เต็ม** (`tar.zst` แบบพกพา), **สแนปช็อต** (เพิ่มส่วนต่าง +
  ทำเวอร์ชัน ผ่าน `restic`) และ **มิเรอร์** (ซิงก์ 1:1 ผ่าน `rclone`/`rsync`).
- **เก็บรักษาอย่างซื่อตรง:** คอนเท็กซ์ SELinux, uid/gid, โหมด, xattr และ capabilities.
- **การบีบอัด:** none / lz4 / zstd / gzip (gzip = "โหมดเข้ากันได้" เปิดได้ทุกที่).
- **การเข้ารหัส:** เป็นทางเลือกและพกพาได้ (`age` + วลีรหัสผ่าน หรือ AES-256 zip), ไม่ผูกกับ
  ฮาร์ดแวร์ของอุปกรณ์ จึงกู้คืนการสำรองข้อมูลบนอุปกรณ์อื่นหรือเปิดบน PC ได้.
  การสำรองข้อมูลที่เข้ารหัสยังผนึกเมทาดาทาของมันด้วย (สิทธิ์, ชื่อแอป, รายการไฟล์) ดังนั้นลำพังไฟล์เองจึงไม่เปิดเผยอะไร ขณะที่ WebUI ยังคงแสดงรายการมันได้ทันที
- **ปลายทาง:** ในเครื่อง, SFTP, SCP, SMB, WebDAV, FTP, S3 และอีกกว่า 70 แบบ (`rclone`),
  รวมถึงที่เก็บ `rsync` และ `restic` ด้วย. เลือกใช้ Google Drive ได้ผ่านแอปคู่เล็ก ๆ แบบเลือกเปิดใช้.
- **Telegram:** สำรองข้อมูลไปยังช่อง Telegram ส่วนตัวเป็นที่เก็บบนคลาวด์แบบไม่จำกัดผ่าน MTProto, กู้คืนและลบได้จาก WebUI เช่นกัน
- **ความสมบูรณ์:** ทุกไฟล์ archive จะถูกตรวจสอบเทียบกับ manifest, dry-run และการทดสอบกู้คืนให้คุณ
  ตรวจสอบการสำรองข้อมูลได้โดยไม่แตะต้องสิ่งใด.
- **การกู้คืนแบบเลือกได้และแบบกลุ่ม:** กู้คืนชุดย่อยใด ๆ ของ items ในการสำรองข้อมูล หรือเลือกหลายการสำรอง
  ข้อมูลพร้อมกันแล้วกู้คืนทั้งหมดในครั้งเดียว, ลบการสำรองข้อมูลและเก็บบันทึกกิจกรรม/การตรวจสอบของทุกการกระทำ
  ที่ทำลายข้อมูล.
- **การสำรองข้อมูลพิเศษ:** ข้อความ (SMS/MMS/RCS), รายชื่อติดต่อและบันทึกการโทร, Wi-Fi และ Bluetooth
  พร้อมการส่งออก JSON แบบพกพาที่เป็นตัวเลือกซึ่งคุณเปิดบน PC ได้.
- **ไฟล์ระบบ (`/data/adb`):** สำรองตัวสภาพแวดล้อม root เอง (โมดูล, ข้อมูลและการตั้งค่าของมัน)
  ทั้งหมดหรือเฉพาะบางส่วนที่คุณเลือกจากแผนผังไฟล์ โดยแต่ละไฟล์ถูกกู้คืนด้วยเจ้าของเดิมและ SELinux
  context เดิม เพื่อให้ root ยังทำงานต่อได้ ขั้นสูง, เฉพาะสิ่งที่คุณเลือกเท่านั้น
- **การตั้งเวลา + การทำงานอัตโนมัติ:** งานที่ทำซ้ำสำหรับ **การสำรองข้อมูลหรือการกู้คืน** โดยกำหนดเป้าหมาย
  เป็นแอปเดียว ชุดของแอป หรือแอปทั้งหมด สำหรับผู้ใช้ Android หนึ่งรายหรือมากกว่า (รวมถึงโปรไฟล์งาน) พร้อมการตัดแต่งแบบ keep-N บวกกับการสำรองข้อมูลอัตโนมัติแบบเลือก
  เปิดใช้เมื่อติดตั้ง/อัปเดต และรายการแอปที่ยกเว้น.
- **แหล่งติดตั้ง:** แอปที่กู้คืนจะรายงาน Play Store เป็นแหล่งติดตั้งโดยค่าเริ่มต้น (สลับเปิด/ปิดได้);
  ตัวเลือกขั้นสูงแบบเลือกเปิดใช้ยังปลอมแปลง initiating package และ source ด้วย.
- **การเมานต์แอประบบ:** เมานต์แอปที่ติดตั้ง หรือคืนค่าแอปที่สำรองไว้ ให้เป็นแอประบบโดยไม่แตะพาร์ทิชัน `/system` จริง
  (โมดูลย่อย overlay แบบ systemless รับรู้ NoMount) พร้อมคำแนะนำและการตรวจสอบเพื่อซ่อนแอปด้วย HMA-OSS และ SUSFS.
- **เบื้องหลัง:** การสำรอง/กู้คืนทำงานแบบแยกตัวและยังคงทำงานต่อแม้ปิด WebUI โดยมีการแจ้งเตือน
  ตอนเริ่มและตอนเสร็จ.
- **ย้ายเข้า (นำเข้า):** นำเข้าการสำรองข้อมูลเดิมของ Neo-Backup และ Android-DataBackup รวมถึง
  ที่เข้ารหัสด้วยรหัสผ่าน.

## เอเจนต์ AI

Magnus Backup สร้างขึ้นให้ต้อนรับผู้ช่วยและเอเจนต์ AI ไม่ใช่แค่คน. เอนจินพูดภาษา JSON (ทุก verb ของ
`helper.sh` คืนค่าเป็นอ็อบเจกต์ JSON ชิ้นเดียว), โค้ด เอกสาร และโครงสร้างไฟล์ถูกจัดวางเพื่อให้เครื่อง
อ่านได้ และการมีส่วนร่วมที่ช่วยเหลือโดย AI จะถูกตรวจทานและยอมรับเช่นเดียวกับรายอื่น. เอเจนต์สามารถ
จัดการ **ทุก** การกระทำของโมดูลแบบ headless ผ่าน API เดียวกับที่ WebUI ใช้, ดูพื้นผิวการควบคุม
ทั้งหมดได้ที่ **[docs/AI-AGENTS.md](docs/AI-AGENTS.md)** และดูการมีส่วนร่วมได้ที่
[CONTRIBUTING.md](CONTRIBUTING.md#ai-contributors-welcome).

## การติดตั้ง

1. ดาวน์โหลด `MAGNUS-BACKUP-vX.Y.zip` รุ่นล่าสุดจาก [รุ่นที่เผยแพร่](https://github.com/Satyam8873/MAGNUS-BACKUP/releases).
2. แฟลชในตัวจัดการ KernelSU / APatch / Magisk, ใช้งานได้ทันที ไม่ต้องรีบูต.
3. เปิด **WebUI** ของโมดูลเพื่อกำหนดค่าและเรียกใช้การสำรองข้อมูล. แค่นั้นเอง.

**รุ่นย่อย** แต่ละ release มี zip หกไฟล์ `universal-full`, ทุกสถาปัตยกรรมและทุกไบนารีแบบฝังมาในตัว (รวม `rclone`
สำหรับผู้ให้บริการคลาวด์ และ `restic` สำหรับสแนปช็อต) ทำงานออฟไลน์เต็มรูปแบบ ไม่มีการดาวน์โหลดใด ๆ ใช้ได้ทุกเครื่อง
ใหญ่ที่สุด `universal-lite`, ทุกสถาปัตยกรรมแต่ตัดไบนารีสองตัวที่ใหญ่ที่สุด (`rclone`, `restic`) ออก เล็กที่สุด
ยังสำรองข้อมูลแบบในเครื่อง, SSH/SFTP และ `rsync` ได้โดยไม่ต้องดาวน์โหลด และครั้งแรกที่คุณใช้ปลายทางคลาวด์ (`rclone`)
หรือโหมดสแนปช็อต (`restic`) มันจะเสนอให้ดาวน์โหลดส่วนเสริมเฉพาะสถาปัตยกรรมขนาดเล็กนั้นหนึ่งครั้ง (ตรวจสอบด้วย SHA-256)
และแคชไว้ จากนั้นฟีเจอร์เหล่านั้นก็ใช้งานได้ด้วย `<abi>-full` (`arm64-v8a`, `armeabi-v7a`, `x86`, `x86_64`) -
สถาปัตยกรรมเดียวพร้อมทุกไบนารีแบบฝังมาในตัว เล็กกว่า `universal-full` รู้สถาปัตยกรรมของคุณ -> เลือก `<abi>-full`;
อยากได้เล็กที่สุดและไม่ติดขัดกับการดาวน์โหลดครั้งเดียวสำหรับคลาวด์หรือสแนปช็อต -> `universal-lite`;
อยากได้ทุกอย่างแบบฝังมาในตัวโดยไม่ต้องดาวน์โหลดเลย (ออฟไลน์ / การกู้คืน) -> รุ่น full ดู
[รุ่นที่เผยแพร่](https://github.com/Satyam8873/MAGNUS-BACKUP/releases).

เพิ่งเริ่มใช้? [คู่มือผู้ใช้](docs/USER-GUIDE.md) จะพาคุณไปตั้งแต่การติดตั้งจนถึงการกู้คืน.

## ความปลอดภัย

Magnus Backup ทำงานในฐานะ root และจัดการข้อมูลแอปของคุณ และหากต้องการ ก็จัดการข้อมูลรับรองและวลีรหัสผ่านการเข้ารหัสของคุณด้วย การสำรองข้อมูลอาจมีข้อมูลที่ละเอียดอ่อน ดังนั้นควรปกป้องด้วยวลีรหัสผ่านและเก็บไว้ในที่ที่คุณไว้ใจ ข้อมูลรับรองจะถูกจัดเก็บแบบเข้ารหัสขณะพัก ไม่เคยอยู่ในรูปข้อความธรรมดา และการเข้ารหัสจะไม่ผูกกับฮาร์ดแวร์ของอุปกรณ์ ดังนั้นวลีรหัสผ่านจึงเป็นสิ่งที่ปกป้องการสำรองข้อมูลที่เข้ารหัส รายงานช่องโหว่ตาม [SECURITY.md](SECURITY.md)

## การสร้าง (Build)

โมดูลประกอบด้วย shell + WebUI บวกกับไบนารีสแตติกต่อ ABI (`tar`, `zstd`, `lz4`,
`rclone`, `rsync`, ssh, `restic`) ที่สร้างสำหรับ `armeabi-v7a`, `arm64-v8a`, `x86`,
`x86_64`. ดู [CONTRIBUTING.md](CONTRIBUTING.md) และเวิร์กโฟลว์ CI.

## ความพกพา

การสำรองข้อมูลของคุณ **ไม่ถูกล็อกไว้กับโมดูลนี้**. ทุกอย่างใช้รูปแบบมาตรฐาน
(`tar`, `gzip`, `zstd`, `age`, `zip`, `restic`) ที่เปิดได้บน Windows, macOS และ Linux ด้วย
เครื่องมือทั่วไปหรือตัวจัดการไฟล์. การสำรองข้อมูลที่เข้ารหัสทุกชุดจะมาพร้อมบันทึก **RECOVERY** ที่มี
คำสั่งที่แน่นอนสำหรับถอดรหัสและแตกไฟล์บน PC.

## การอัปเดตแบบเพิ่มทีละส่วน (VDLU)

Magnus Backup มาพร้อมเอนจิน **[VDLiveUpdate](https://github.com/VD171/VDLiveUpdate) (VDLU)** (ฝังอยู่ใน `vdlu/`): โมดูลอัปเดตตัวเองโดยดึงเฉพาะไฟล์ที่เปลี่ยนแปลง (บล็อบแบบระบุที่อยู่ด้วยเนื้อหา + `manifest.json` ที่ลงนามแล้ว) แทนที่จะดาวน์โหลด `.zip` ทั้งก้อนใหม่. โปรไฟล์ **เสริมความแข็งแกร่ง**: ลายเซ็น ed25519 เป็นสิ่งบังคับและการดาวน์เกรดถูกบล็อก, `.zip` แบบเต็มยังคงใช้ได้ในฐานะทางเลือกสำรอง.

- **LIVE เท่านั้น** (ไม่ต้องรีบูต): การอัปเดตจะถูกนำไปใช้ในการบูตครั้งถัดไปผ่าน `service.sh` แบบเบื้องหลัง, ไม่ทำอะไรเลยเมื่อไม่มี feed ที่เข้าถึงได้.
- **สถานะ** อยู่ใน `/data/adb/vdbackup/vdlu/`, ภายนอกโมดูล จึงอยู่รอดหลังการแฟลชใหม่.
- **WebUI:** แผง **อัปเดต** พร้อม toast แสดงความคืบหน้าและปุ่มยกเลิก, การอัปเดตอัตโนมัติเป็นแบบเลือกเปิดใช้ (opt-in).

## เอกสาร

- **[Wiki](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/th-Home)**: เอกสาร เรียกดูออนไลน์ได้.
- **[คู่มือผู้ใช้](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/th-USER-GUIDE)**: ครบวงจร ตั้งแต่ติดตั้งจนถึงกู้คืน.
- **[เอเจนต์ AI](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/th-AI-AGENTS)**: สั่งการทุกการกระทำแบบ headless ผ่าน JSON API.
- **[สถาปัตยกรรม](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/th-ARCHITECTURE)** และ **[โครงสร้างไฟล์](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/th-FILE-STRUCTURE)**: วิธีการทำงาน.
- **[ไบนารีที่มาพร้อมกัน](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/th-BINARIES)**: ที่มาและ SHA-256 ของไบนารีที่คอมไพล์ไว้ล่วงหน้าทุกไฟล์ เพื่อการตรวจสอบอย่างครบถ้วน.
- **[การกู้คืน](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/th-RECOVERY)**: เปิดและถอดรหัสข้อมูลสำรองบนพีซีโดยไม่ต้องใช้โมดูล.
- **[การมีส่วนร่วม](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/th-CONTRIBUTING)** และ **[ความปลอดภัย](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/th-SECURITY)**.
- **[บันทึกการเปลี่ยนแปลง](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/th-CHANGELOG)** และ **[หลักปฏิบัติ](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/th-CODE_OF_CONDUCT)**.

<!-- /vd-docs -->

## ดูเพิ่มเติม

- **[COPG-VD](https://github.com/VD171/COPG-VD)**: ปลอมลายนิ้วมืออุปกรณ์ระดับสากลและ Play Integrity ทั้งอุปกรณ์พร้อมขอบเขตแยกตามแอปและ WebUI
- **[VDdropbear](https://github.com/VD171/VD-dropbear)**: เดมอน SSH แบบสแตนด์อโลนที่ทำงานด้วย root (Dropbear)
- **[VDGoogle](https://github.com/VD171/VD-Google)**: บริการ Google ของคุณ (RCS, Wallet, การรับรอง Play Integrity) อ่านบนอุปกรณ์ของคุณโดยไม่ต้องใช้อินเทอร์เน็ต
- **[VDInstaller](https://github.com/VD171/VD-Installer)**: ตัวติดตั้งแบบไซด์โหลดด้วย root ที่ราบรื่น สำหรับ APK แบบเดี่ยว แบบชุด และแบบแยก พร้อมสวิตช์ตัวตรวจสอบ Play Protect และการปลอมแหล่งที่มาของการติดตั้ง
- **[VDInfos](https://github.com/VD171/VD-Infos)**: ดีบักเกอร์เมธอดของอุปกรณ์ที่อ่านแต่ละรายการผ่านทุกเมธอดที่อ่านมันได้ แล้วนำมาเปรียบเทียบเคียงข้างกัน
- **[VDLiveUpdate](https://github.com/VD171/VDLiveUpdate)**: เอนจินอัปเดตตัวเองแบบเพิ่มทีละส่วนโดยไม่ต้องแฟลช ฝังอยู่ในโมดูล KernelSU, APatch และ Magisk
- **[VDModules](https://github.com/VD171/VD-Modules)**: บ้านและแคตตาล็อกของระบบนิเวศ Android ของ VD171.
- **[@VictorGabriel7Dev/build.prop](https://github.com/VictorGabriel7Dev/build.prop)**: ชุดข้อมูลลายนิ้วมือ `build.prop` ของ Pixel (fork ของ [@T3SL4](https://github.com/0x11DFE))
- **[@VictorGabriel7Dev/mtproto-store](https://github.com/VictorGabriel7Dev/mtproto-store)**: ใช้ Telegram เป็นที่เก็บอ็อบเจกต์จาก Go CLI ขนาดเล็ก

## ช่องทางติดต่อ

- https://vd171.ru
- https://vd.priv8.ru
- https://vd171.github.io/VD-Modules/
- **Telegram:** @VD_Priv8 https://t.me/VD_Priv8
- **Channel:** @Priv8_VD https://t.me/Priv8_VD
- **Discord:** @VD.Priv8 https://discord.com/users/1296831918989639721
- **E-mail:** vd.priv8@pm.me
- **XDA-Developers:** @VD171 https://xdaforums.com/m/vd171.4699873/
- **XDA thread:** https://xdaforums.com/t/VD-Backup.4807267/
- **GitHub:** @VD171 https://github.com/VD171

## สัญญาอนุญาต

[GNU AGPL-3.0-or-later](LICENSE). Network copyleft: หากคุณรันเวอร์ชันที่แก้ไขแล้ว แม้ในฐานะ
บริการ คุณต้องเสนอซอร์สโค้ดของมัน.

## เครื่องหมายการค้า

Magnus Backup เป็นโปรเจกต์อิสระที่ไม่เป็นทางการ ไม่ได้มีความเกี่ยวข้อง ได้รับการรับรอง หรือได้รับการสนับสนุนจาก Google LLC หรือผู้จำหน่ายรายอื่นใด "Google Drive", "Android" และชื่อและโลโก้ที่เกี่ยวข้องเป็นเครื่องหมายการค้าของเจ้าของแต่ละราย Magnus Backup ทำงานบนอุปกรณ์ของคุณและอัปโหลดไปยังปลายทางที่คุณกำหนดค่าไว้เท่านั้น.

## Tags

`android` `backup` `restore` `app-data` `migration` `neo-backup` `databackup` `kernelsu` `apatch` `magisk` `webui` `root` `tar` `zstd` `restic` `rclone` `age` `encryption` `ssaid` `appops` `on-device` `agpl` `ai-friendly` `telegram` `rcs` `vdbackup`

---

📣 **เข้าร่วมช่องเพื่อรับการอัปเดต:** @Priv8_VD https://t.me/Priv8_VD
