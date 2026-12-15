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

> **Languages:** [English](../../module/etc/RECOVERY.md) · [العربية](../ar/RECOVERY.md) · [Čeština](../cs/RECOVERY.md) · [Deutsch](../de/RECOVERY.md) · [Español](../es/RECOVERY.md) · [فارسی](../fa/RECOVERY.md) · [Français](../fr/RECOVERY.md) · [हिन्दी](../hi/RECOVERY.md) · [Bahasa Indonesia](../id/RECOVERY.md) · Italiano · [日本語](../ja/RECOVERY.md) · [한국어](../ko/RECOVERY.md) · [Nederlands](../nl/RECOVERY.md) · [Polski](../pl/RECOVERY.md) · [Português](../pt/RECOVERY.md) · [Русский](../ru/RECOVERY.md) · [Svenska](../sv/RECOVERY.md) · [ไทย](../th/RECOVERY.md) · [Türkçe](../tr/RECOVERY.md) · [Українська](../uk/RECOVERY.md) · [Tiếng Việt](../vi/RECOVERY.md) · [中文](../zh/RECOVERY.md)

---

# Magnus Backup, recuperare un backup su un PC (Windows / macOS / Linux)

I tuoi backup Magnus Backup usano **formati standard**, quindi puoi aprirli ovunque,
senza questo modulo. Una cartella di backup contiene un `manifest.json`, gli APK
(`*.apk.zst`) e gli archivi di dati (`<item>.tar.zst`, `.tar.gz` o `.tar.lz4`),
opzionalmente cifrati con un `.age` finale.

**Se i dati sono cifrati**, anche i metadati sono cifrati, quindi nulla di essi trapela a chi
possiede solo i file. La cartella contiene allora anche `manifest.full.age` (il manifest completo) e
due piccoli file `stub.*.age`. In quel caso `manifest.json` è solo un marcatore minimo e non
sensibile, e i dettagli reali sono in `manifest.full.age`. Tutto ciò che è portatile (gli archivi di
dati e `manifest.full.age`) si decifra con la sola **passphrase**, vedi il passo 1. I file
`stub.dev.age` / `stub.pass.age` sono solo la cache di listing su dispositivo del modulo. Puoi
ignorarli su un PC.

## Strumenti che potrebbero servirti

- **zstd**: https://github.com/facebook/zstd/releases  (macOS: `brew install zstd`, Linux: `apt install zstd`)
- **age** (solo per i file `.age`): https://github.com/FiloSottile/age/releases
- `tar` è integrato in macOS, Linux e nei moderni Windows 10/11.
- `gzip` è integrato ovunque, per `.tar.gz` non serve nulla di extra.

## 1. Decifrare (solo se il file termina con `.age`)

Passphrase (il modo portatile, funziona su qualsiasi PC con la sola passphrase):

```
age -d -o data.tar.zst  data.tar.zst.age      # age will prompt for the passphrase
```

Fai lo stesso per ogni file `*.age` (APK e archivi di dati). Se il backup è cifrato, decifra
`manifest.full.age` allo stesso modo per leggere il manifest completo:

```
age -d -o manifest.json  manifest.full.age    # the full, readable manifest
```

## 2. Decomprimere + estrarre

`.tar.zst`:

```
zstd -d data.tar.zst            # -> data.tar
tar  -xf data.tar               # extracts the files
```

`.tar.gz`:

```
tar -xzf data.tar.gz
```

`.tar.lz4` (zstd legge lz4):

```
zstd -d --format=lz4 data.tar.lz4 -o data.tar
tar  -xf data.tar
```

Gli APK sono solo file APK (ZIP) compressi con zstd:

```
zstd -d base.apk.zst            # -> base.apk  (a normal installable APK)
```

## Note

- I file estratti mantengono i loro percorsi relativi, il contesto SELinux, uid/gid e i modi
  sono dentro il tar (e vengono riapplicati correttamente solo quando ripristini su Android).
- `manifest.json` descrive esattamente cos'è ogni file, la versione dell'app e il
  proprietario/contesto originale. È la fonte di verità. Per un backup cifrato il manifest completo
  è `manifest.full.age` (decifralo come nel passo 1), e il `manifest.json` in chiaro è solo un piccolo
  marcatore e non contiene alcun dato sensibile.
- Nulla qui è legato a un dispositivo specifico: la stessa passphrase funziona su qualsiasi
  macchina.

<!-- doc-footer -->

---

> _Questa documentazione è stata generata con Claude (Anthropic) ed è gestita da VD171. Correzioni e miglioramenti sono benvenuti, vedi [CONTRIBUTING.md](CONTRIBUTING.md)._
