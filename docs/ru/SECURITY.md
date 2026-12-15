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

> **Languages:** [English](../../SECURITY.md) · [العربية](../ar/SECURITY.md) · [Čeština](../cs/SECURITY.md) · [Deutsch](../de/SECURITY.md) · [Español](../es/SECURITY.md) · [فارسی](../fa/SECURITY.md) · [Français](../fr/SECURITY.md) · [हिन्दी](../hi/SECURITY.md) · [Bahasa Indonesia](../id/SECURITY.md) · [Italiano](../it/SECURITY.md) · [日本語](../ja/SECURITY.md) · [한국어](../ko/SECURITY.md) · [Nederlands](../nl/SECURITY.md) · [Polski](../pl/SECURITY.md) · [Português](../pt/SECURITY.md) · Русский · [Svenska](../sv/SECURITY.md) · [ไทย](../th/SECURITY.md) · [Türkçe](../tr/SECURITY.md) · [Українська](../uk/SECURITY.md) · [Tiếng Việt](../vi/SECURITY.md) · [中文](../zh/SECURITY.md)

---

# Политика безопасности

Magnus Backup работает от имени root и обрабатывает ваши данные и (опционально) ваши учётные данные и
парольные фразы шифрования. Мы относимся к безопасности серьёзно.

## Сообщение об уязвимости

- **Site:** https://vd171.ru
- **Site:** https://vd.priv8.ru
- **Issues:** https://github.com/Satyam8873/MAGNUS-BACKUP/issues
- **GitHub:** [@VD171](https://github.com/VD171)
- **XDA-Developers:** [@VD171](https://xdaforums.com/m/vd171.4699873/)
- **XDA thread:** https://xdaforums.com/t/VD-Backup.4807267/
- **Telegram:** [@VD_Priv8](https://t.me/VD_Priv8)
- **Channel:** [@Priv8_VD](https://t.me/Priv8_VD)
- **Discord:** [@VD.Priv8](https://discord.com/users/1296831918989639721)
- **E-mail:** vd.priv8@pm.me

Приложите ясное описание и, если возможно, шаги для воспроизведения. Мы ответим как
можно скорее и укажем ваше авторство, если вы того пожелаете.

## Замечания по области действия

- Учётные данные и парольные фразы хранятся зашифрованными в состоянии покоя и никогда не записываются в
  открытом виде. Резервные копии никогда не привязываются к аппаратным ключам устройства (чтобы они оставались
  переносимыми), что также означает, что именно парольная фраза защищает зашифрованную резервную копию -
  выбирайте надёжную.
- Эти учётные данные хранятся в хранилище с шифрованием по учётным данным (`/data/misc_ce`), заблокированном до первой разблокировки после перезагрузки, поэтому до неё никогда не читаются, в отличие от `/data/adb`. Обновление модуля переносит туда старые копии навсегда (проверяя каждую перед удалением оригинала), и они сохраняются между переустановками.
- Локальное назначение резервной копии само должно оставаться зашифрованным в покое: разрешено только внутреннее и съёмное пользовательское хранилище, но не `/data/adb`, `/data/system` или другие пути, читаемые до первой разблокировки, и не обход `..`. Съёмные SD/USB не шифруются в покое, поэтому вас предупреждают (не блокируют) включить шифрование резервной копии для них.
- Опциональное приложение-компаньон Google Drive всегда следует скрывать с помощью [HMA-OSS](https://github.com/frknkrc44/HMA-OSS), чтобы оно
  не раскрывало root или разблокированный загрузчик.
- Восстановление выполняется от root, поэтому каждый архив проверяется до того, как что-либо
  будет записано: резервная копия, содержимое которой указывает за пределы своей цели
  (абсолютный путь или компонент `..`), отклоняется, и ни один файл не извлекается, пока весь
  архив не будет проверен.
- Каждый предварительно собранный двоичный файл и библиотека прослеживаются до закреплённого публичного
  источника с зафиксированным SHA-256, а манифест поставляется на устройстве, поэтому входящую в комплект
  нагрузку можно проверить и воспроизвести. См. [BINARIES.md](BINARIES.md).

<!-- doc-footer -->

---

> _Эта документация создана с помощью Claude (Anthropic) и поддерживается VD171. Исправления и улучшения приветствуются, см. [CONTRIBUTING.md](CONTRIBUTING.md)._
