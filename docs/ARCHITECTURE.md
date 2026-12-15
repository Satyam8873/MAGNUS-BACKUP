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

> **Languages:** English · [العربية](ar/ARCHITECTURE.md) · [Čeština](cs/ARCHITECTURE.md) · [Deutsch](de/ARCHITECTURE.md) · [Español](es/ARCHITECTURE.md) · [فارسی](fa/ARCHITECTURE.md) · [Français](fr/ARCHITECTURE.md) · [हिन्दी](hi/ARCHITECTURE.md) · [Bahasa Indonesia](id/ARCHITECTURE.md) · [Italiano](it/ARCHITECTURE.md) · [日本語](ja/ARCHITECTURE.md) · [한국어](ko/ARCHITECTURE.md) · [Nederlands](nl/ARCHITECTURE.md) · [Polski](pl/ARCHITECTURE.md) · [Português](pt/ARCHITECTURE.md) · [Русский](ru/ARCHITECTURE.md) · [Svenska](sv/ARCHITECTURE.md) · [ไทย](th/ARCHITECTURE.md) · [Türkçe](tr/ARCHITECTURE.md) · [Українська](uk/ARCHITECTURE.md) · [Tiếng Việt](vi/ARCHITECTURE.md) · [中文](zh/ARCHITECTURE.md)

---

# Architecture

Magnus Backup is a root WebUI module. It has three layers: the **WebUI** (what you see),
the **shell backend** (what does the work, as root), and the **bundled binaries**
(the archivers and transports). Everything runs already-root, so there is no
permission prompt and no companion app for the core features.

```
   ┌──────────────────────────────────────────────────────────┐
   │  WebUI  (module/webroot, vanilla JS)                      │
   │    index.html · scripts.js · i18n.js · styles.css         │
   │    lang/en.js + 21 languages · config.json (CSP, no net)  │
   └───────────────┬──────────────────────────────────────────┘
                   │  ksu.exec("sh scripts/helper.sh <verb> <b64json>")
                   ▼
   ┌──────────────────────────────────────────────────────────┐
   │  scripts/helper.sh  (dispatcher, returns JSON)            │
   │    list-apps · config · dests · backup/restore/import ... │
   │    long ops -> setsid nohup scripts/worker.sh  (detached) │
   └───────────────┬───────────────────────────────┬──────────┘
                   │                               │ progress-<opid>.json (poll)
                   ▼                               ▼
   ┌────────────────────────────────────┐   ┌──────────────────────────┐
   │  scripts/worker.sh (root, detached)│   │  framework helper (opt.) │
   │   force-stop · tar|zstd|age        │   │  app_process + dex       │
   │   pm install · chown/chcon         │   │  perms/appops/ssaid/...  │
   │   transfer · notify                │   │  (dex primary, shell fb) │
   └───────────────┬────────────────────┘   └──────────────────────────┘
                   ▼
   ┌──────────────────────────────────────────────────────────┐
   │  bin/<abi>/  tar · zstd · lz4 · rclone · rsync · ssh · restic │
   └──────────────────────────────────────────────────────────┘
                   ▼
   Destinations: local · SFTP/SCP · SMB · WebDAV · FTP · S3 · 70+ (rclone)
                 rsync · restic repos · Google Drive (opt-in companion)
```

## Key points

- **Already root.** The module process is root, so the engine is plain shell. ~85% of
  the work is pure shell (`tar`/`zstd`/`age`/`pm`/`am`/`chown`/`chcon`/`rclone`/...).
- **Detached execution.** Backup/restore run via `setsid nohup`, as an independent root
  process. Closing the WebUI does not interrupt them, the UI reattaches by reading
  `logs/progress-<opid>.json`.
- **Framework helper (~15%).** Fine-grained permissions, AppOps, SSAID, StorageStats,
  icons and privileged Wi-Fi need the Android framework. A small `dex` run via
  `app_process` (no installed app) handles these, with a shell fallback.
- **Portability.** Only standard formats, backups open on a PC without this module.
- **State** lives in `/data/adb/vdbackup/` (config, jobs, destinations, encrypted
  credentials, logs, staging). **Backups** are written to user-visible, credential-
  encrypted storage at `/sdcard/VDBackup/` (`/data/media/<user>/VDBackup`, per user),
  not in `/data/adb` (which is device-encrypted and readable before first unlock).

## Compatibility guarantee

A backup must stay restorable forever. This is a hard rule, not a best effort.

**Scope.** The guarantee covers backups written by **v1.01 onward** (the first officially
published release) and only by officially published, released versions. v1.00 was a
test-only build and is explicitly out of scope, pre-release and development builds are not
covered. From the first public release forward, the promise below is absolute:

- **Standard formats only.** Every archive is a plain `tar` compressed with `zstd`,
  `gzip` or `lz4`, optionally wrapped with `age`. There is no proprietary container, so
  a backup can be opened on any PC with ordinary tools even without this module (see
  `etc/RECOVERY.md`). A format we cannot drop.
- **Append-only metadata.** `manifest.json` carries `format_version`. The schema only
  ever grows: fields may be *added*, never removed, renamed or repurposed. Restore reads
  every field defensively (missing optional fields fall back to a default) and installs
  APKs and extracts archives by their file name and extension, not by assuming a fixed
  manifest shape.
- **Sealed metadata when encrypted.** When the data is encrypted, the full manifest is
  encrypted with the passphrase in `manifest.full.age`, so a backup leaks no metadata
  (permissions, app label, sizes, the file list) to whoever only holds the files,
  `manifest.json` stays as a small non-sensitive marker so every "a backup lives here"
  path still works. A tiny listing stub is kept twice, encrypted to a device key (the
  WebUI lists fast without the passphrase) and to the passphrase (a backup moved to
  another device stays listable there). The directory keeps its `<package>/<timestamp>`
  name, so the package is the one thing the path still reveals, and everything else is sealed.
- **Forward compatible restore.** Restore never rejects a backup for being old, and an
  older Magnus Backup silently skips item types it does not know rather than failing. A newer
  Magnus Backup therefore restores any older backup, and the standard-format archives remain
  restorable by hand regardless.

In short: anything Magnus Backup has ever written, every future Magnus Backup (and a plain PC)
can still restore. Changing the format in a way that breaks a prior backup is not
allowed, new capabilities are added behind `format_version` and new, additive fields.

For the full technical design (archive format, metadata schema, pipelines, crypto,
destinations, importers) the maintainers keep detailed design notes, this file is the
contributor-facing overview.

<!-- doc-footer -->

---

> _This documentation was generated with Claude (Anthropic) and is maintained by VD171. Corrections and improvements are welcome, see [CONTRIBUTING.md](../CONTRIBUTING.md)._
