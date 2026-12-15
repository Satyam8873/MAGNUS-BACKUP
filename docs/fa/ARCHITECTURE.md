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

> **Languages:** [English](../ARCHITECTURE.md) · [العربية](../ar/ARCHITECTURE.md) · [Čeština](../cs/ARCHITECTURE.md) · [Deutsch](../de/ARCHITECTURE.md) · [Español](../es/ARCHITECTURE.md) · فارسی · [Français](../fr/ARCHITECTURE.md) · [हिन्दी](../hi/ARCHITECTURE.md) · [Bahasa Indonesia](../id/ARCHITECTURE.md) · [Italiano](../it/ARCHITECTURE.md) · [日本語](../ja/ARCHITECTURE.md) · [한국어](../ko/ARCHITECTURE.md) · [Nederlands](../nl/ARCHITECTURE.md) · [Polski](../pl/ARCHITECTURE.md) · [Português](../pt/ARCHITECTURE.md) · [Русский](../ru/ARCHITECTURE.md) · [Svenska](../sv/ARCHITECTURE.md) · [ไทย](../th/ARCHITECTURE.md) · [Türkçe](../tr/ARCHITECTURE.md) · [Українська](../uk/ARCHITECTURE.md) · [Tiếng Việt](../vi/ARCHITECTURE.md) · [中文](../zh/ARCHITECTURE.md)

---

# معماری

Magnus Backup یک ماژول WebUI با دسترسی root است. سه لایه دارد: **WebUI** (آنچه می‌بینید)،
**بخش پشتیبان پوسته‌ای** (آنچه کار را با دسترسی root انجام می‌دهد) و **فایل‌های باینری همراه**
(ابزارهای بایگانی و انتقال). همه چیز از پیش با دسترسی root اجرا می‌شود، بنابراین برای
قابلیت‌های اصلی نه درخواست مجوزی وجود دارد و نه برنامهٔ همراهی.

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

## نکات کلیدی

- **از پیش root.** فرایند ماژول با دسترسی root است، بنابراین موتور صرفاً پوسته (shell)
  ساده است. حدود ۸۵٪ کار پوستهٔ خالص است
  (`tar`/`zstd`/`age`/`pm`/`am`/`chown`/`chcon`/`rclone`/...).
- **اجرای جداشده.** پشتیبان‌گیری/بازیابی از طریق `setsid nohup` به‌عنوان یک فرایند root
  مستقل اجرا می‌شود. بستن WebUI آن‌ها را قطع نمی‌کند؛ رابط کاربری با خواندن
  `logs/progress-<opid>.json` دوباره متصل می‌شود.
- **یاور چارچوب (~۱۵٪).** مجوزهای ریزدانه، AppOps، SSAID، StorageStats، آیکون‌ها و
  Wi-Fi با امتیاز به چارچوب Android نیاز دارند. یک `dex` کوچک که از طریق `app_process`
  اجرا می‌شود (بدون برنامهٔ نصب‌شده) این موارد را مدیریت می‌کند و یک سازوکار جایگزین
  پوسته‌ای دارد.
- **قابلیت حمل.** تنها قالب‌های استاندارد؛ پشتیبان‌ها بدون این ماژول روی رایانه باز می‌شوند.
- **وضعیت** در `/data/adb/vdbackup/` قرار دارد (پیکربندی، کارها، مقصدها، اعتبارنامه‌های
  رمزگذاری‌شده، گزارش‌ها، محل آماده‌سازی). **پشتیبان‌ها** در حافظهٔ قابل‌مشاهده برای کاربر
  و رمزگذاری‌شده با اعتبارنامه در `/sdcard/VDBackup/` نوشته می‌شوند
  (`/data/media/<user>/VDBackup`، به‌ازای هر کاربر)، نه در `/data/adb` (که رمزگذاری‌شده
  در سطح دستگاه است و پیش از نخستین بازگشایی قفل خوانا است).

## تضمین سازگاری

یک پشتیبان باید برای همیشه قابل بازیابی بماند. این یک قاعدهٔ سخت‌گیرانه است، نه صرفاً تلاش در حد توان:

**دامنه.** این تضمین پشتیبان‌های نوشته‌شده با **v1.01 به بعد** (نخستین نسخهٔ منتشرشدهٔ رسمی) و تنها
نسخه‌های رسمی و منتشرشده را در بر می‌گیرد. v1.00 یک ساختِ تنها-آزمایشی بود و به‌صراحت خارج از دامنه
است؛ ساخت‌های پیش‌انتشار و توسعه پوشش داده نمی‌شوند. از نخستین انتشار عمومی به بعد، وعدهٔ زیر مطلق است:

- **تنها قالب‌های استاندارد.** هر بایگانی یک `tar` ساده است که با `zstd`، `gzip` یا `lz4`
  فشرده شده و به‌صورت اختیاری با `age` بسته‌بندی می‌شود. هیچ محفظهٔ اختصاصی‌ای وجود
  ندارد، بنابراین یک پشتیبان را می‌توان حتی بدون این ماژول با ابزارهای معمول روی هر
  رایانه‌ای باز کرد (به `etc/RECOVERY.md` نگاه کنید). قالبی که نمی‌توانیم از آن دست بکشیم.
- **فراداده فقط-افزودنی.** `manifest.json` مقدار `format_version` را در خود دارد.
  طرح‌واره تنها رشد می‌کند: فیلدها ممکن است *افزوده* شوند، اما هرگز حذف، تغییر نام یا
  تغییر کاربری داده نمی‌شوند. بازیابی هر فیلد را محتاطانه می‌خواند (فیلدهای اختیاری غایب
  به مقدار پیش‌فرض بازمی‌گردند) و APKها را نصب و بایگانی‌ها را بر پایهٔ نام فایل و پسوند
  آن استخراج می‌کند، نه با فرض یک ساختار ثابت برای manifest.
- **فرادادهٔ مهروموم‌شده هنگام رمزنگاری.** وقتی داده رمزنگاری می‌شود، مانیفست کامل با
  عبارت‌عبور در `manifest.full.age` رمزنگاری می‌شود، پس یک پشتیبان هیچ فراداده‌ای (مجوزها،
  برچسب برنامه، اندازه‌ها، فهرست فایل‌ها) را به کسی که فقط فایل‌ها را دارد درز نمی‌دهد؛
  `manifest.json` به‌عنوان یک نشانگر کوچک و غیرحساس باقی می‌ماند تا هر مسیرِ «یک پشتیبان
  اینجاست» همچنان کار کند. یک stub فهرست‌سازیِ کوچک دو بار نگه داشته می‌شود, رمزنگاری‌شده
  با یک کلید دستگاه (رابط وب بدون عبارت‌عبور سریع فهرست می‌کند) و با عبارت‌عبور (پشتیبانی که
  به دستگاهی دیگر منتقل شود همان‌جا فهرست‌پذیر می‌ماند). دایرکتوری نام `<package>/<timestamp>`
  خود را نگه می‌دارد، پس بسته تنها چیزی است که مسیر هنوز فاش می‌کند، و هر چیز دیگر مهروموم است.
- **بازیابی سازگار رو به جلو.** بازیابی هرگز یک پشتیبان را به‌خاطر قدیمی‌بودن رد
  نمی‌کند، و یک Magnus Backup قدیمی‌تر به‌جای شکست، انواع موردهایی را که نمی‌شناسد بی‌صدا
  نادیده می‌گیرد. بنابراین یک Magnus Backup جدیدتر هر پشتیبان قدیمی‌تری را بازیابی می‌کند، و
  بایگانی‌های با قالب استاندارد در هر حال به‌صورت دستی قابل بازیابی می‌مانند.

به‌طور خلاصه: هر آنچه Magnus Backup تا کنون نوشته است، هر Magnus Backup آینده (و یک رایانهٔ
معمولی) همچنان می‌تواند بازیابی کند. تغییر قالب به شیوه‌ای که یک پشتیبان پیشین را خراب
کند مجاز نیست؛ قابلیت‌های جدید پشت `format_version` و فیلدهای جدید و افزودنی اضافه
می‌شوند.

برای طراحی فنی کامل (قالب بایگانی، طرح‌وارهٔ فراداده، خط‌های لوله، رمزنگاری، مقصدها،
واردکننده‌ها) نگه‌دارندگان یادداشت‌های طراحی مفصلی نگه می‌دارند؛ این فایل یک نمای کلی
برای مشارکت‌کنندگان است.

<!-- doc-footer -->

---

> _این مستندات با Claude (Anthropic) تولید شده و توسط VD171 نگهداری می‌شود. اصلاحات و بهبودها خوش‌آمد است، به [CONTRIBUTING.md](CONTRIBUTING.md) مراجعه کنید._
