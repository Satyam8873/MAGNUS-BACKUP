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

> **Languages:** [English](../BINARIES.md) · [العربية](../ar/BINARIES.md) · [Čeština](../cs/BINARIES.md) · [Deutsch](../de/BINARIES.md) · [Español](../es/BINARIES.md) · [فارسی](../fa/BINARIES.md) · [Français](../fr/BINARIES.md) · [हिन्दी](../hi/BINARIES.md) · [Bahasa Indonesia](../id/BINARIES.md) · [Italiano](../it/BINARIES.md) · [日本語](../ja/BINARIES.md) · [한국어](../ko/BINARIES.md) · [Nederlands](../nl/BINARIES.md) · [Polski](../pl/BINARIES.md) · [Português](../pt/BINARIES.md) · [Русский](../ru/BINARIES.md) · [Svenska](../sv/BINARIES.md) · [ไทย](../th/BINARIES.md) · [Türkçe](../tr/BINARIES.md) · Українська · [Tiếng Việt](../vi/BINARIES.md) · [中文](../zh/BINARIES.md)

---

# Вбудовані бінарники: походження та аудит

Приватність і безпека у Magnus Backup не опційні. Інструмент резервного копіювання працює з правами root над
вашими найособистішими даними, тож ви маєте бачити точно, що постачається всередині нього. Ця
сторінка документує кожен попередньо зібраний бінарник і бібліотеку, які несе модуль, звідки кожен
походить і як перевірити, що нічого непрозорого не було протягнуто.

## Принципи

- **Нічого непрозорого.** Кожен постачений бінарник і бібліотека простежуються до названого, публічного
   upstream із зафіксованою версією та записаним SHA-256. Жоден blob не вбудовується без
  запису, який ви можете перевірити.
- **Отримано з upstream, ніколи з пристрою.** Нативні інструменти беруться з офіційного
  репозиторію пакунків Termux (підписані файли `.deb` за адресою `packages.termux.dev/apt`), ніколи
  не скопійовані з Termux, встановленого на якомусь телефоні. Збірка гучно зазнає невдачі, вона ніколи
  не імпровізує.
- **Відтворюване.** Перезапустіть збірку, і ви отримаєте ті самі файли, перезавантажте зафіксовані
   джерела, і значення SHA-256 збігатимуться.
- **Слід аудиту постачається з модулем.** Він не лише на вебсайті, він подорожує
  всередині встановленого модуля, на вашому пристрої, тож ви можете проводити аудит офлайн.

## Що постачається і звідки

| Артефакт | Джерело | Як воно збирається |
|---|---|---|
| `bin/<abi>/` нативні інструменти (`tar`, `zstd`, `gzip`, `lz4`, `jq`, `rclone`, `restic`, `rsync`, `ssh`/`scp`/`sftp`, `age`, `age-keygen`, `script`, `sqlite3`) + їхнє замикання `lib/` | Офіційний apt-репозиторій **Termux** (`packages.termux.dev/apt`), офіційні пакунки `.deb` | `.github/scripts/build_bin.sh` завантажує файли `.deb` + їхні транзитивні залежності, видобуває їх і копіює бінарники плюс лише ті спільні бібліотеки, які потрібні кожному |
| `bin/<abi>/abx2xml`, `bin/<abi>/xml2abx` (запасний конвертер ABX) | GitHub-реліз **rhythmcache/android-xml-converter** (`ABX_RELEASE`, статичний ELF) | завантажено з зафіксованого релізу через `build_bin.sh` |
| `companion.apk` (опційний компаньйон Google Drive) | **Цей репозиторій**, `companion/` (Gradle/Kotlin) | зібрано з джерела через CI і підписано ключем проєкту, не попередньо зібраний blob |
| `vdbackup_helper.dex` (framework-помічник) | **Цей репозиторій**, `dex/src/` (Java) | скомпільовано з джерела через CI за допомогою `javac` + `d8` |

Лише перші два рядки: це попередньо зібрані сторонні бінарники, останні два зібрані з
джерела, яке лежить у цьому репозиторії й може бути прочитане та перезібране.

> **Видання full та lite.** Видання lite опускають лише `rclone` і `restic` (два
> найбільші бінарники), щоб лишатися малими, і отримують їх на вимогу (перевірено за SHA-256) під час
> першого використання хмарного призначення чи режиму знімка, `rsync` і `ssh`/`scp`/`sftp`
> усе ще присутні, і кожен інший бінарник, перелічений вище, теж присутній. Видання full
> постачають `rclone` (хмарні провайдери) і `restic` (знімки) вбудованими, тож нічого ніколи не
> завантажується.

## Маніфест на пристрої: `PROVENANCE.json`

`build_bin.sh` записує по одному `bin/<abi>/PROVENANCE.json` на ABI. Під час встановлення модуль
зберігає лише ABI вашого пристрою, тож цей файл лишається на пристрої за адресою
`/data/adb/modules/vdbackup/bin/<abi>/PROVENANCE.json`. Він записує:

- `sources`: кожен upstream-`.deb` (пакунок, версія, повна URL, SHA-256 `.deb`) і
   реліз ABX (URL, SHA-256 архіву).
- `files`: кожен файл, фактично постачений у `bin/<abi>/` (шлях, розмір, SHA-256).

Ви можете прочитати його у WebUI (вкладка **Про застосунок** посилається на нього) або через агентський API:

```sh
sh /data/adb/modules/vdbackup/helper.sh provenance '' | jq .
```

## Як перевірити (крок за кроком)

1. **Перевірте постачені файли.** Хешуйте кожен файл у `bin/<abi>/` на вашому пристрої й
   порівняйте з `files[].sha256` у `PROVENANCE.json`:
   ```sh
   cd /data/adb/modules/vdbackup/bin/<abi>
   sha256sum tar zstd jq rclone ... lib/*
   ```
2. **Перевірте файли щодо upstream.** Для кожного запису `sources[]` завантажте зафіксований
   `.deb` з його URL, підтвердьте, що його SHA-256 збігається з `deb_sha256`, видобудьте його й
   підтвердьте, що бінарники/бібліотеки, які він містить, хешуються до тих самих значень, що й постачені. Файли `.deb` у
   репозиторії Termux самі постачаються з підписаного apt-репозиторію Termux.
3. **Перезберіть з нуля.** Запустіть `.github/scripts/build_bin.sh` самостійно (потрібні лише
   `curl`, `ar`, `tar`, `xz`, `zstd`, `readelf`) і порівняйте вивід із тим, що постачено.
4. **Компаньйон і dex.** Перезберіть `companion/` і `dex/` з джерела, підпис компаньйона -
   це ключ проєкту (SHA-256
   `F3:F8:2B:B9:2F:2C:69:A1:75:90:1D:40:BD:65:DD:A6:8F:2B:B5:88:69:77:F5:EA:8B:BA:AA:51:40:E5:25:2B`).

## Повідомлення

Якщо будь-який постачений файл не збігається зі своїм записаним джерелом, вважайте це питанням безпеки й
повідомте про нього (див. [SECURITY.md](SECURITY.md)). Це саме той вид розбіжності, який цей
маніфест існує, щоб зробити видимим.

<!-- doc-footer -->

---

> _Ця документація створена за допомогою Claude (Anthropic) і підтримується VD171. Виправлення та покращення вітаються, див. [CONTRIBUTING.md](CONTRIBUTING.md)._
