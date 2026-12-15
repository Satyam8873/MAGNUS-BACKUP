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

> **Languages:** [English](../../module/etc/RECOVERY.md) · [العربية](../ar/RECOVERY.md) · [Čeština](../cs/RECOVERY.md) · [Deutsch](../de/RECOVERY.md) · [Español](../es/RECOVERY.md) · [فارسی](../fa/RECOVERY.md) · [Français](../fr/RECOVERY.md) · [हिन्दी](../hi/RECOVERY.md) · [Bahasa Indonesia](../id/RECOVERY.md) · [Italiano](../it/RECOVERY.md) · [日本語](../ja/RECOVERY.md) · [한국어](../ko/RECOVERY.md) · Nederlands · [Polski](../pl/RECOVERY.md) · [Português](../pt/RECOVERY.md) · [Русский](../ru/RECOVERY.md) · [Svenska](../sv/RECOVERY.md) · [ไทย](../th/RECOVERY.md) · [Türkçe](../tr/RECOVERY.md) · [Українська](../uk/RECOVERY.md) · [Tiếng Việt](../vi/RECOVERY.md) · [中文](../zh/RECOVERY.md)

---

# Magnus Backup, een backup herstellen op een pc (Windows / macOS / Linux)

Je Magnus Backup-backups gebruiken **standaardformaten**, zodat je ze overal kunt openen,
zonder deze module. Een backupmap bevat een `manifest.json`, de APK's
(`*.apk.zst`) en de data-archieven (`<item>.tar.zst`, `.tar.gz` of `.tar.lz4`),
optioneel versleuteld met een achterliggende `.age`.

**Als de data is versleuteld**, wordt de metadata ook versleuteld, zodat er niets
van uitlekt naar iemand die alleen de bestanden heeft. De map bevat dan ook
`manifest.full.age` (het volledige manifest) en twee kleine `stub.*.age`-bestanden.
`manifest.json` is in dat geval slechts een piepkleine, niet-gevoelige markering, de
echte details staan in `manifest.full.age`. Alles wat draagbaar is (de data-archieven
en `manifest.full.age`) ontsleutel je met alleen je **wachtwoordzin**, zie stap 1. De
`stub.dev.age` / `stub.pass.age`-bestanden zijn alleen de listing-cache van de module op
het apparaat, op een pc kun je ze negeren.

## Tools die je nodig kunt hebben

- **zstd**: https://github.com/facebook/zstd/releases  (macOS: `brew install zstd`, Linux: `apt install zstd`)
- **age** (alleen voor `.age`-bestanden): https://github.com/FiloSottile/age/releases
- `tar` is ingebouwd in macOS, Linux en modern Windows 10/11.
- `gzip` is overal ingebouwd, voor `.tar.gz` heb je niets extra's nodig.

## 1. Ontsleutelen (alleen als het bestand eindigt op `.age`)

Wachtwoordzin (de draagbare manier, werkt op elke pc met alleen je wachtwoordzin):

```
age -d -o data.tar.zst  data.tar.zst.age      # age will prompt for the passphrase
```

Doe hetzelfde voor elk `*.age`-bestand (APK's en data-archieven). Als de backup
versleuteld is, ontsleutel je `manifest.full.age` op dezelfde manier om het volledige
manifest te lezen:

```
age -d -o manifest.json  manifest.full.age    # the full, readable manifest
```

## 2. Decomprimeren + uitpakken

`.tar.zst`:

```
zstd -d data.tar.zst            # -> data.tar
tar  -xf data.tar               # extracts the files
```

`.tar.gz`:

```
tar -xzf data.tar.gz
```

`.tar.lz4` (zstd leest lz4):

```
zstd -d --format=lz4 data.tar.lz4 -o data.tar
tar  -xf data.tar
```

APK's zijn gewoon zstd-gecomprimeerde APK- (ZIP-)bestanden:

```
zstd -d base.apk.zst            # -> base.apk  (a normal installable APK)
```

## Notities

- Uitgepakte bestanden behouden hun relatieve paden, de SELinux-context, uid/gid en modes
  zitten binnen de tar (en worden alleen goed opnieuw toegepast wanneer je op Android terugzet).
- `manifest.json` beschrijft precies wat elk bestand is, de app-versie en de
  oorspronkelijke eigenaar/context. Het is de bron van de waarheid. Bij een versleutelde
  backup is het volledige manifest `manifest.full.age` (ontsleutel het zoals in stap 1), de
  leesbare `manifest.json` is slechts een kleine markering en bevat geen gevoelige gegevens.
- Niets hier is gebonden aan een specifiek apparaat: dezelfde wachtwoordzin werkt op elke
  machine.

<!-- doc-footer -->

---

> _Deze documentatie is gegenereerd met Claude (Anthropic) en wordt onderhouden door VD171. Correcties en verbeteringen zijn welkom, zie [CONTRIBUTING.md](CONTRIBUTING.md)._
