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
  <b>Повне резервне копіювання та відновлення застосунків і даних із правами root, кероване повністю через WebUI.</b><br>
  Модуль KernelSU / APatch / Magisk. Без запиту "надати su", без перемикання <code>sucompat</code>.
</p>

<p align="center">
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/releases">Releases</a> ·
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/uk-Home">Wiki</a> ·
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/uk-USER-GUIDE">Посібник користувача</a> ·
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/uk-AI-AGENTS">Агенти ШІ</a> ·
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/uk-ARCHITECTURE">Архітектура</a> ·
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/uk-BINARIES">Вбудовані бінарники</a> ·
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/uk-CHANGELOG">Changelog</a> ·
  <a href="https://xdaforums.com/t/VD-Backup.4807267/">XDA thread</a>
</p>

> **Languages:** [English](README.md) · [العربية](README.ar.md) · [Čeština](README.cs.md) · [Deutsch](README.de.md) · [Español](README.es.md) · [فارسی](README.fa.md) · [Français](README.fr.md) · [हिन्दी](README.hi.md) · [Bahasa Indonesia](README.id.md) · [Italiano](README.it.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Nederlands](README.nl.md) · [Polski](README.pl.md) · [Português](README.pt.md) · [Русский](README.ru.md) · [Svenska](README.sv.md) · [ไทย](README.th.md) · [Türkçe](README.tr.md) · Українська · [Tiếng Việt](README.vi.md) · [中文](README.zh.md)

| Home | Apps | Schedule |
|:---:|:---:|:---:|
| <img src="docs/screenshots/uk/home-dark.png" alt="Home" width="100%"> | <img src="docs/screenshots/uk/apps-dark.png" alt="Apps" width="100%"> | <img src="docs/screenshots/uk/schedule-dark.png" alt="Schedule" width="100%"> |
| **Призначення** | **Налаштування** | **Журнал активності** |
| <img src="docs/screenshots/uk/destinations-dark.png" alt="Destinations" width="100%"> | <img src="docs/screenshots/uk/settings-dark.png" alt="Settings" width="100%"> | <img src="docs/screenshots/uk/activitylog-dark.png" alt="Activity log" width="100%"> |

---

## Навіщо

Magnus Backup: це root **WebUI-модуль**, який робить резервні копії та відновлює ваші застосунки й
їхні дані **без застосунку-компаньйона для основних функцій**, бо модуль уже має root, і нема чого
"дозволяти". Він має на меті охопити все, що роблять популярні застосунки резервного копіювання,
в одному місці, з чистим WebUI.

Він задуманий як відкритий, root-native **наступник Swift Backup, Neo-Backup та
Android-DataBackup**: об'єднання того, що вони роблять, під ліцензією AGPLv3, і він навіть може
імпортувати наявні резервні копії Neo-Backup та Android-DataBackup, щоб ви могли перейти.

## Можливості

- **Застосунки:** APK (base + splits), дані застосунку (`/data/data`), дані під захистом пристрою
  (`/data/user_de`), зовнішні дані (`Android/data`), OBB, медіа.
- **Системні/спеціальні дані:** дозволи, AppOps та (за згодою) SSAID, де це дозволяє root.
- **Режими резервного копіювання:** **Повний** (портативний `tar.zst`), **Знімок** (інкрементний +
  версіонований, через `restic`) та **Дзеркало** (синхронізація 1:1, через `rclone`/`rsync`).
- **Точне збереження:** контексти SELinux, uid/gid, режими, xattr і capabilities.
- **Стиснення:** none / lz4 / zstd / gzip (gzip = "режим сумісності", відкривається будь-де).
- **Шифрування:** опційне й портативне (`age` + парольна фраза, або AES-256 zip), ніколи не
  прив'язане до апаратного забезпечення пристрою, тож резервна копія відновлюється на іншому пристрої або відкривається на ПК.
  Зашифрована резервна копія також запечатує свої метадані (дозволи, назву застосунку, список файлів), тож самі лише файли нічого не виказують, а WebUI все одно миттєво показує її у списку.
- **Призначення:** локальне, SFTP, SCP, SMB, WebDAV, FTP, S3 і понад 70 інших (`rclone`), а також
  репозиторії `rsync` і `restic`. Опційно Google Drive через крихітний компаньйон за згодою.
- **Telegram:** робіть копії в приватному каналі Telegram як безлімітне хмарне сховище через MTProto, відновлення та видалення теж з WebUI.
- **Цілісність:** кожен архів перевіряється за маніфестом, пробний запуск (dry-run) і тест
  відновлення дають змогу перевірити резервну копію, нічого не зачіпаючи.
- **Вибіркове та пакетне відновлення:** відновлюйте будь-яку підмножину елементів резервної копії,
  або оберіть кілька резервних копій і відновіть їх усі одразу, видаляйте резервні копії й ведіть
  журнал активності/аудиту кожної руйнівної дії.
- **Спеціальні резервні копії:** повідомлення (SMS/MMS/RCS), контакти й журнал дзвінків, Wi-Fi і Bluetooth,
  з опційним портативним експортом у JSON, який можна відкрити на ПК.
- **Системні файли (`/data/adb`):** резервне копіювання самого середовища root (модулів, їхніх
  даних і конфігурацій) усього цілком чи піддерева, яке ви обираєте в дереві файлів, причому
  кожен файл відновлюється з його початковим власником і контекстом SELinux, щоб root працював
  далі. Для досвідчених, лише те, що ви оберете.
- **Планування + автоматизація:** повторювані завдання **резервного копіювання або відновлення**,
  націлені на один застосунок, набір чи всі застосунки, для одного чи кількох користувачів Android (включно з робочим профілем), з обрізанням за правилом keep-N, а також
  авторезервування за згодою під час встановлення/оновлення та список виключених застосунків.
- **Джерело встановлення:** відновлені застосунки за замовчуванням повідомляють Play Store як своє
  джерело встановлення (можна перемкнути), просунута опція за згодою також підробляє пакет-ініціатор і джерело.
- **Монтування системного застосунку:** монтуйте встановлений застосунок або відновіть збережений у
  резервній копії як системний без зачіпання справжнього розділу `/system` (безсистемний overlay-підмодуль,
  обізнаний з NoMount), з пропозицією та перевіркою приховати його за допомогою HMA-OSS і SUSFS.
- **Фоновий режим:** резервне копіювання/відновлення працюють відокремлено й переживають закриття
  WebUI, зі сповіщеннями про початок і завершення.
- **Міграція всередину:** імпортує наявні резервні копії Neo-Backup та Android-DataBackup,
  зокрема зашифровані паролем.

## Агенти ШІ

Magnus Backup створений так, щоб бути привітним до AI-асистентів та агентів, а не лише до людей.
Рушій говорить JSON (кожне дієслово `helper.sh` повертає єдиний об'єкт JSON), код, документація й
структура файлів викладені для машинного читання, а внески, зроблені за допомогою AI, розглядаються
й приймаються як будь-які інші. Агент може адмініструвати **кожну** дію модуля без інтерфейсу через
той самий API, який використовує WebUI, див. **[docs/AI-AGENTS.md](docs/AI-AGENTS.md)** щодо повної
поверхні керування, і [CONTRIBUTING.md](CONTRIBUTING.md#ai-contributors-welcome), щоб зробити внесок.

## Встановлення

1. Завантажте найновіший `MAGNUS-BACKUP-vX.Y.zip` із розділу [Releases](https://github.com/Satyam8873/MAGNUS-BACKUP/releases).
2. Прошийте його в менеджері KernelSU / APatch / Magisk, придатний до використання одразу, без перезавантаження.
3. Відкрийте **WebUI** модуля, щоб налаштувати й запустити резервне копіювання. Ось і все.

**Видання.** Шість zip на реліз. `universal-full`: усі архітектури й кожен бінарник вбудовано
(зокрема `rclone` для хмарних провайдерів, `restic` для знімків), повністю офлайн, нічого ніколи
не завантажується, будь-який пристрій, найбільший. `universal-lite`: усі архітектури без двох
найбільших бінарників (`rclone`, `restic`), найменший, усе одно робить локальне, SSH/SFTP і
`rsync` без завантаження, і коли ви вперше використовуєте хмарне призначення (`rclone`) або режим
знімків (`restic`), він пропонує одноразово завантажити цей невеликий додаток під архітектуру
(перевірений за SHA-256) і кешує його, тож ці функції теж працюють. `<abi>-full`
(`arm64-v8a`, `armeabi-v7a`, `x86`, `x86_64`): одна архітектура з кожним вбудованим бінарником,
менший за `universal-full`. Знаєте свою архітектуру -> оберіть `<abi>-full`, хочете найменший і не
проти одноразового завантаження для хмари чи знімків -> `universal-lite`, хочете все вбудоване з
нульовим завантаженням (офлайн / відновлення) -> повне видання. Див. [Releases](https://github.com/Satyam8873/MAGNUS-BACKUP/releases).

Уперше тут? [Посібник користувача](docs/USER-GUIDE.md) проведе вас від встановлення до відновлення.

## Безпека

Magnus Backup працює з правами root і обробляє дані ваших застосунків і, за бажанням, ваші облікові дані та парольні фрази шифрування, резервна копія може містити конфіденційні дані, тож захистіть її парольною фразою та зберігайте в надійному місці. Облікові дані зберігаються зашифрованими в стані спокою, ніколи у відкритому вигляді, а шифрування ніколи не прив'язане до апаратного забезпечення пристрою, тож саме парольна фраза захищає зашифровану копію. Повідомляйте про вразливість згідно з [SECURITY.md](SECURITY.md).

## Збирання

Модуль: це shell + WebUI плюс статичні бінарники під кожну ABI (`tar`, `zstd`, `lz4`,
`rclone`, `rsync`, ssh, `restic`), зібрані для `armeabi-v7a`, `arm64-v8a`, `x86`,
`x86_64`. Див. [CONTRIBUTING.md](CONTRIBUTING.md) і робочі процеси CI.

## Портативність

Ваші резервні копії **не прив'язані до цього модуля**. Усе використовує стандартні формати
(`tar`, `gzip`, `zstd`, `age`, `zip`, `restic`), які відкриваються на Windows, macOS і Linux
звичайними інструментами чи файловими менеджерами. Кожна зашифрована резервна копія постачається з
нотаткою **RECOVERY**, що містить точні команди для розшифрування й розпакування на ПК.

## Інкрементні оновлення (VDLU)

Magnus Backup постачається з рушієм **[VDLiveUpdate](https://github.com/VD171/VDLiveUpdate) (VDLU)** (вбудований у `vdlu/`): модуль оновлює себе, завантажуючи лише ті
файли, що змінилися (адресовані за вмістом блоби + підписаний `manifest.json`), замість повторного
завантаження всього `.zip`. **Посилений** профіль: підпис ed25519 обов'язковий, а пониження версії
блокуються, повний `.zip` залишається дійсним як запасний варіант.

- **Лише LIVE** (без перезавантаження): оновлення застосовуються під час наступного завантаження через `service.sh`, у фоні, і нічого не роблять, коли жоден feed недоступний.
- **Стан** у `/data/adb/vdbackup/vdlu/`, поза модулем, тож він переживає перепрошивку.
- **WebUI:** панель **Оновлення** зі спливним сповіщенням про прогрес і скасуванням, автоматичне оновлення вмикається за бажанням.

## Документація

- **[Wiki](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/uk-Home)**: документація для перегляду онлайн.
- **[Посібник користувача](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/uk-USER-GUIDE)**: від початку до кінця, від встановлення до відновлення.
- **[Агенти ШІ](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/uk-AI-AGENTS)**: керуйте кожною дією без інтерфейсу через JSON API.
- **[Архітектура](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/uk-ARCHITECTURE)** та **[Структура файлів](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/uk-FILE-STRUCTURE)**: як це працює.
- **[Вбудовані бінарники](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/uk-BINARIES)**: походження та SHA-256 кожного попередньо зібраного бінарника, для повного аудиту.
- **[Відновлення](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/uk-RECOVERY)**: відкрийте та розшифруйте резервну копію на ПК, без модуля.
- **[Внесок](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/uk-CONTRIBUTING)** та **[Безпека](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/uk-SECURITY)**.
- **[Changelog](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/uk-CHANGELOG)** та **[Кодекс поведінки](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/uk-CODE_OF_CONDUCT)**.

<!-- /vd-docs -->

## Дивіться також

- **[COPG-VD](https://github.com/VD171/COPG-VD)**: глобальна підміна відбитка пристрою та Play Integrity, для всього пристрою з охопленням за додатками і з WebUI.
- **[VDdropbear](https://github.com/VD171/VD-dropbear)**: автономний демон SSH з root-правами (Dropbear).
- **[VDGoogle](https://github.com/VD171/VD-Google)**: ваші сервіси Google (RCS, Wallet, атестації Play Integrity), зчитуються на пристрої без інтернету.
- **[VDInstaller](https://github.com/VD171/VD-Installer)**: безпроблемний інсталятор з root-правами для окремих, пакетних і розділених APK в обхід магазину, з перемикачем перевірки Play Protect і підміною джерела встановлення.
- **[VDInfos](https://github.com/VD171/VD-Infos)**: налагоджувач методів пристрою, який зчитує кожен елемент усіма методами, здатними його зчитати, і порівнює їх поряд.
- **[VDLiveUpdate](https://github.com/VD171/VDLiveUpdate)**: інкрементний рушій самооновлення без прошивки, вбудований у модулі KernelSU, APatch і Magisk.
- **[VDModules](https://github.com/VD171/VD-Modules)**: дім і каталог Android-екосистеми VD171.
- **[@VictorGabriel7Dev/build.prop](https://github.com/VictorGabriel7Dev/build.prop)**: набір даних відбитків `build.prop` пристроїв Pixel (форк [@T3SL4](https://github.com/0x11DFE)).
- **[@VictorGabriel7Dev/mtproto-store](https://github.com/VictorGabriel7Dev/mtproto-store)**: використовуйте Telegram як сховище об'єктів із крихітного Go CLI.

## Contacts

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

## Ліцензія

[GNU AGPL-3.0-or-later](LICENSE). Мережевий copyleft: якщо ви запускаєте змінену версію, навіть як
сервіс, ви мусите надати її вихідний код.

## Торгові марки

Magnus Backup: незалежний, неофіційний проєкт. Він не пов'язаний із Google LLC чи будь-яким іншим виробником, не схвалений і не спонсорований ними. "Google Drive", "Android" та пов'язані назви й логотипи є торговими марками їхніх відповідних власників. Magnus Backup працює на вашому пристрої й вивантажує лише до призначень, які ви налаштуєте.

## Tags

`android` `backup` `restore` `app-data` `migration` `neo-backup` `databackup` `kernelsu` `apatch` `magisk` `webui` `root` `tar` `zstd` `restic` `rclone` `age` `encryption` `ssaid` `appops` `on-device` `agpl` `ai-friendly` `telegram` `rcs` `vdbackup`

---

📣 **Приєднуйтесь до каналу для оновлень:** @Priv8_VD https://t.me/Priv8_VD
