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

> **Languages:** [English](../BINARIES.md) · العربية · [Čeština](../cs/BINARIES.md) · [Deutsch](../de/BINARIES.md) · [Español](../es/BINARIES.md) · [فارسی](../fa/BINARIES.md) · [Français](../fr/BINARIES.md) · [हिन्दी](../hi/BINARIES.md) · [Bahasa Indonesia](../id/BINARIES.md) · [Italiano](../it/BINARIES.md) · [日本語](../ja/BINARIES.md) · [한국어](../ko/BINARIES.md) · [Nederlands](../nl/BINARIES.md) · [Polski](../pl/BINARIES.md) · [Português](../pt/BINARIES.md) · [Русский](../ru/BINARIES.md) · [Svenska](../sv/BINARIES.md) · [ไทย](../th/BINARIES.md) · [Türkçe](../tr/BINARIES.md) · [Українська](../uk/BINARIES.md) · [Tiếng Việt](../vi/BINARIES.md) · [中文](../zh/BINARIES.md)

---

# الملفات الثنائية المضمّنة: المصدر والتدقيق

الخصوصية والأمان ليسا اختياريين في Magnus Backup. فأداة النسخ الاحتياطي تعمل بصلاحية الجذر على
أكثر بياناتك خصوصية، لذا يجب أن تتمكن من رؤية ما يُشحن بداخلها بالضبط. توثّق هذه
الصفحة كل ملف ثنائي ومكتبة مبنيين مسبقاً تحملهما الوحدة، ومن أين يأتي كل منها،
وكيف تتحقق من أنه لم يُدَسّ أي شيء غامض.

## المبادئ

- **لا شيء غامض.** كل ملف ثنائي ومكتبة مشحونة يمكن تتبّعها إلى منبع عام مُسمّى عند
   إصدار مثبّت، مع SHA-256 مُسجّل. لا يُضمَّن أي كائن ثنائي (blob) دون مُدخَل يمكنك
  فحصه.
- **يُجلب من المنبع، لا من جهاز.** تأتي الأدوات الأصيلة من مستودع حزم Termux الرسمي
  (ملفات `.deb` الموقّعة في `packages.termux.dev/apt`)، ولا تُنسخ أبداً من Termux مثبّت
  على هاتف ما. يفشل البناء بصوت عالٍ، ولا يرتجل أبداً.
- **قابل لإعادة الإنتاج.** أعد تشغيل البناء فتحصل على الملفات نفسها؛ أعد جلب المصادر
   المثبّتة فتتطابق قيم SHA-256.
- **سجل التدقيق يُشحن مع الوحدة.** إنه ليس على الموقع فحسب, بل يسافر داخل الوحدة
  المثبّتة، على جهازك، كي تتمكن من التدقيق دون اتصال.

## ما الذي يُشحن، ومن أين

| المُنتَج | المصدر | كيف يُبنى |
|---|---|---|
| `bin/<abi>/` الأدوات الأصيلة (`tar`, `zstd`, `gzip`, `lz4`, `jq`, `rclone`, `restic`, `rsync`, `ssh`/`scp`/`sftp`, `age`, `age-keygen`, `script`, `sqlite3`) + انغلاق `lib/` الخاص بها | مستودع apt الرسمي لـ**Termux** (`packages.termux.dev/apt`)، حزم `.deb` الرسمية | `.github/scripts/build_bin.sh` يُنزّل ملفات `.deb` + تبعيّاتها المتعدّية، ويستخرجها، وينسخ الملفات الثنائية إضافةً إلى المكتبات المشتركة التي يحتاجها كل منها فقط |
| `bin/<abi>/abx2xml`، `bin/<abi>/xml2abx` (محوّل ABX احتياطي) | إصدار **rhythmcache/android-xml-converter** على GitHub (`ABX_RELEASE`، ELF ساكن) | يُنزَّل من الإصدار المثبّت بواسطة `build_bin.sh` |
| `companion.apk` (رفيق Google Drive اختياري) | **هذا المستودع**، `companion/` (Gradle/Kotlin) | يُبنى من المصدر بواسطة CI ويُوقَّع بمفتاح المشروع؛ ليس كائناً ثنائياً مبنياً مسبقاً |
| `vdbackup_helper.dex` (مساعد إطار العمل) | **هذا المستودع**، `dex/src/` (Java) | يُصرَّف من المصدر بواسطة CI باستخدام `javac` + `d8` |

الصفّان الأولان فقط هما ملفات ثنائية مبنية مسبقاً من طرف ثالث؛ أما الأخيران فيُبنيان
من مصدر يوجد في هذا المستودع ويمكن قراءته وإعادة بنائه.

> **إصدارات Full مقابل lite.** تحذف إصدارات lite فقط `rclone` و`restic` (أكبر ملفين ثنائيين) لتبقى صغيرة وتجلبهما عند الطلب (مُتحقَّق منهما عبر SHA-256) أول مرة تستخدم فيها وجهة سحابية أو وضع اللقطات؛ أما `rsync` و`ssh`/`scp`/`sftp` فما زالت موجودة، وكل ملف ثنائي آخر مدرج أعلاه موجود كذلك. أما إصدارات Full فتأتي بـ `rclone` (موفّرو السحابة) و`restic` (اللقطات) مُضمَّنين، فلا يُنزَّل أي شيء أبداً.

## البيان على الجهاز: `PROVENANCE.json`

يكتب `build_bin.sh` ملف `bin/<abi>/PROVENANCE.json` واحداً لكل ABI. وعند التثبيت
تُبقي الوحدة على ABI جهازك فقط، فيبقى ذلك الملف على الجهاز في
`/data/adb/modules/vdbackup/bin/<abi>/PROVENANCE.json`. وهو يُسجّل:

- `sources`: كل `.deb` من المنبع (الحزمة، الإصدار، الرابط الكامل، SHA-256 لـ`.deb`)
   وإصدار ABX (الرابط، SHA-256 للأرشيف).
- `files`: كل ملف مشحون فعلاً تحت `bin/<abi>/` (المسار، الحجم، SHA-256).

يمكنك قراءته في واجهة الويب (تبويب **About** يربط إليه) أو عبر واجهة برمجة الوكيل:

```sh
sh /data/adb/modules/vdbackup/helper.sh provenance '' | jq .
```

## كيفية التحقق (خطوة بخطوة)

1. **افحص الملفات المشحونة.** احسب بصمة كل ملف تحت `bin/<abi>/` على جهازك وقارنها
   بـ`files[].sha256` في `PROVENANCE.json`:
   ```sh
   cd /data/adb/modules/vdbackup/bin/<abi>
   sha256sum tar zstd jq rclone ... lib/*
   ```
2. **افحص الملفات مقابل المنبع.** لكل مُدخَل في `sources[]`، نزّل `.deb` المثبّت من
   رابطه، وتأكد من أن SHA-256 الخاص به يطابق `deb_sha256`، واستخرجه، وتأكد من أن
   الملفات الثنائية/المكتبات التي يحتويها تُنتج البصمات نفسها المشحونة. وملفات `.deb`
   في مستودع Termux تُقدَّم بدورها من مستودع apt الموقّع الخاص بـTermux.
3. **أعد البناء من الصفر.** شغّل `.github/scripts/build_bin.sh` بنفسك (يحتاج فقط إلى
   `curl`, `ar`, `tar`, `xz`, `zstd`, `readelf`) وقارن المُخرَج بما شُحِن.
4. **الرفيق وdex.** أعد بناء `companion/` و`dex/` من المصدر؛ توقيع الرفيق هو مفتاح
   المشروع (SHA-256
   `F3:F8:2B:B9:2F:2C:69:A1:75:90:1D:40:BD:65:DD:A6:8F:2B:B5:88:69:77:F5:EA:8B:BA:AA:51:40:E5:25:2B`).

## الإبلاغ

إذا كان أي ملف مشحون لا يطابق مصدره المُسجّل، فعامله كمشكلة أمنية وأبلغ عنها (انظر
[SECURITY.md](SECURITY.md)). هذا بالضبط نوع التباين الذي وُجد هذا البيان ليجعله مرئياً.

<!-- doc-footer -->

---

> _تم إنشاء هذا التوثيق باستخدام Claude (Anthropic) ويتولى صيانته VD171. التصحيحات والتحسينات مرحّب بها، راجع [CONTRIBUTING.md](CONTRIBUTING.md)._
