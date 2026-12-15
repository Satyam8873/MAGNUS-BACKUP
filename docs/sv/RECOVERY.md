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

> **Languages:** [English](../../module/etc/RECOVERY.md) · [العربية](../ar/RECOVERY.md) · [Čeština](../cs/RECOVERY.md) · [Deutsch](../de/RECOVERY.md) · [Español](../es/RECOVERY.md) · [فارسی](../fa/RECOVERY.md) · [Français](../fr/RECOVERY.md) · [हिन्दी](../hi/RECOVERY.md) · [Bahasa Indonesia](../id/RECOVERY.md) · [Italiano](../it/RECOVERY.md) · [日本語](../ja/RECOVERY.md) · [한국어](../ko/RECOVERY.md) · [Nederlands](../nl/RECOVERY.md) · [Polski](../pl/RECOVERY.md) · [Português](../pt/RECOVERY.md) · [Русский](../ru/RECOVERY.md) · Svenska · [ไทย](../th/RECOVERY.md) · [Türkçe](../tr/RECOVERY.md) · [Українська](../uk/RECOVERY.md) · [Tiếng Việt](../vi/RECOVERY.md) · [中文](../zh/RECOVERY.md)

---

# Magnus Backup, återskapa en säkerhetskopia på en PC (Windows / macOS / Linux)

Dina Magnus Backup-säkerhetskopior använder **standardformat**, så du kan öppna dem var som helst,
utan den här modulen. En säkerhetskopiemapp innehåller en `manifest.json`, APK:erna
(`*.apk.zst`) och data-arkiven (`<item>.tar.zst`, `.tar.gz` eller `.tar.lz4`),
valfritt krypterade med ett avslutande `.age`.

**Om datan är krypterad** är metadatan också krypterad, så inget av den läcker till någon som
bara har filerna. Mappen innehåller då även `manifest.full.age` (det fullständiga manifestet) och
två små `stub.*.age`-filer. `manifest.json` är i så fall bara en liten icke-känslig markör, och de
verkliga detaljerna finns i `manifest.full.age`. Allt portabelt (data-arkiven och
`manifest.full.age`) dekrypteras med bara din **lösenfras**, se steg 1. Filerna `stub.dev.age` /
`stub.pass.age` är bara modulens listningscache på enheten. Du kan ignorera dem på en PC.

## Verktyg du kan behöva

- **zstd**: https://github.com/facebook/zstd/releases  (macOS: `brew install zstd`, Linux: `apt install zstd`)
- **age** (endast för `.age`-filer): https://github.com/FiloSottile/age/releases
- `tar` är inbyggt i macOS, Linux och moderna Windows 10/11.
- `gzip` är inbyggt överallt, för `.tar.gz` behöver du inget extra.

## 1. Dekryptera (endast om filen slutar med `.age`)

Lösenfras (det portabla sättet, fungerar på vilken PC som helst med bara din lösenfras):

```
age -d -o data.tar.zst  data.tar.zst.age      # age will prompt for the passphrase
```

Gör samma sak för varje `*.age`-fil (APK:er och data-arkiv). Om säkerhetskopian är krypterad,
dekryptera `manifest.full.age` på samma sätt för att läsa det fullständiga manifestet:

```
age -d -o manifest.json  manifest.full.age    # the full, readable manifest
```

## 2. Dekomprimera + extrahera

`.tar.zst`:

```
zstd -d data.tar.zst            # -> data.tar
tar  -xf data.tar               # extracts the files
```

`.tar.gz`:

```
tar -xzf data.tar.gz
```

`.tar.lz4` (zstd läser lz4):

```
zstd -d --format=lz4 data.tar.lz4 -o data.tar
tar  -xf data.tar
```

APK:er är bara zstd-komprimerade APK- (ZIP-) filer:

```
zstd -d base.apk.zst            # -> base.apk  (a normal installable APK)
```

## Noteringar

- Extraherade filer behåller sina relativa sökvägar, SELinux-kontexten, uid/gid och modes
  finns inuti tar-filen (och återtillämpas ordentligt endast när du återställer på Android).
- `manifest.json` beskriver exakt vad varje fil är, app-versionen och den
  ursprungliga ägaren/kontexten. Det är sanningskällan. För en krypterad säkerhetskopia är det
  fullständiga manifestet `manifest.full.age` (dekryptera det som i steg 1), och klartext-
  `manifest.json` är bara en liten markör och bär ingen känslig data.
- Inget här är bundet till en specifik enhet: samma lösenfras fungerar på vilken
  maskin som helst.

<!-- doc-footer -->

---

> _Denna dokumentation genererades med Claude (Anthropic) och underhålls av VD171. Rättelser och förbättringar välkomnas, se [CONTRIBUTING.md](CONTRIBUTING.md)._
