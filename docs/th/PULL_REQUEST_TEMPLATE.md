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

## อะไร

อธิบายว่า PR นี้เปลี่ยนอะไรและทำไม

## รายการตรวจสอบ

- [ ] banner header ของโครงการมีอยู่ในไฟล์ซอร์สทุกไฟล์ที่เพิ่ม/เปลี่ยน
- [ ] โค้ดและคอมเมนต์เป็นภาษาอังกฤษ, ไม่มี em/en-dash
- [ ] หาก UI label เปลี่ยน ได้อัปเดต `lang/<code>.json` และ `README.<code>.md` ทั้งหมดแล้ว
- [ ] ไม่มีฟีเจอร์จริง (การคงไว้ซึ่ง SELinux/uid-gid/modes ฯลฯ) ถูกทำให้อ่อนลง
- [ ] Commit ถูก sign off (`git commit -s`)
- [ ] ทดสอบบนอุปกรณ์/อีมูเลเตอร์ที่ root แล้ว (ระบุว่าเครื่องใด)

## หมายเหตุ

สิ่งใด ๆ ที่ผู้รีวิวควรรู้

<!-- doc-footer -->

---

> _เอกสารนี้สร้างขึ้นด้วย Claude (Anthropic) และดูแลโดย VD171 ยินดีรับการแก้ไขและการปรับปรุง ดู [CONTRIBUTING.md](CONTRIBUTING.md)_
