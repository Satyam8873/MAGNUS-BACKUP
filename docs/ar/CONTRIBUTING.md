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

> **Languages:** [English](../../CONTRIBUTING.md) · العربية · [Čeština](../cs/CONTRIBUTING.md) · [Deutsch](../de/CONTRIBUTING.md) · [Español](../es/CONTRIBUTING.md) · [فارسی](../fa/CONTRIBUTING.md) · [Français](../fr/CONTRIBUTING.md) · [हिन्दी](../hi/CONTRIBUTING.md) · [Bahasa Indonesia](../id/CONTRIBUTING.md) · [Italiano](../it/CONTRIBUTING.md) · [日本語](../ja/CONTRIBUTING.md) · [한국어](../ko/CONTRIBUTING.md) · [Nederlands](../nl/CONTRIBUTING.md) · [Polski](../pl/CONTRIBUTING.md) · [Português](../pt/CONTRIBUTING.md) · [Русский](../ru/CONTRIBUTING.md) · [Svenska](../sv/CONTRIBUTING.md) · [ไทย](../th/CONTRIBUTING.md) · [Türkçe](../tr/CONTRIBUTING.md) · [Українська](../uk/CONTRIBUTING.md) · [Tiếng Việt](../vi/CONTRIBUTING.md) · [中文](../zh/CONTRIBUTING.md)

---

# المساهمة في Magnus Backup

شكرا على مساعدتك! صُمم Magnus Backup ليكون سهل المساهمة. يرشدك هذا الدليل
إلى مواضع الأشياء والأعراف القليلة التي نتبعها.

## المشروع في لمحة

Magnus Backup هو **وحدة WebUI لـ KernelSU/APatch/Magisk**: نصوص صدفية + واجهة
WebUI بـ vanilla-JS + ملفات تنفيذية ساكنة لكل ABI. لا حاجة إلى تطبيق للميزات الأساسية. انظر
[ARCHITECTURE.md](ARCHITECTURE.md) و[docs/FILE-STRUCTURE.md](FILE-STRUCTURE.md).

إنه **الخليفة** المفتوح والأصيل في صلاحية الجذر لـ **Swift Backup وNeo-Backup و
Android-DataBackup**: اتحاد ميزاتها تحت رخصة AGPLv3، مع استيراد
النسخ الاحتياطية الموجودة من Neo-Backup وAndroid-DataBackup حتى يتمكن الناس من الانتقال.

## المساهمون من الذكاء الاصطناعي موضع ترحيب

مساعدو الذكاء الاصطناعي ووكلاؤه مساهمون من الدرجة الأولى هنا، لا مجرد فكرة لاحقة.

- بُني المشروع ليكون قابلا للقراءة آليا: كل فعل في `helper.sh` يطبع كائن
  JSON واحدا، والمحرك صدفة POSIX خالصة، وتخطيط الملفات موثق في
  [docs/FILE-STRUCTURE.md](FILE-STRUCTURE.md).
- يستطيع الوكيل أن يدير **كل** محتوى وفعل في الوحدة بلا واجهة من خلال
  واجهة JSON تلك, سطح التحكم الكامل والأفعال وحواجز الأمان موجودة في
  [docs/AI-AGENTS.md](AI-AGENTS.md).
- تُراجع الرقع المدعومة بالذكاء الاصطناعي وتُقبل بالشروط ذاتها كأي رقعة أخرى, بحسب
  الصحة والوضوح والأعراف أدناه، لا بحسب من (أو ما) كتبها.
- إذا كنت تقود Magnus Backup من وكيل، فاستخدم مخرجات JSON لـ `helper.sh`
  بوصفها العقد؛ لا تكشط واجهة WebUI.
- المعيار ذاته للجميع: الميزات الحقيقية لا تُضعَف أبدا، والأسرار وبيانات الجهاز
  لا تدخل المستودع أبدا (انظر [.gitignore](../../.gitignore) الصارم)، وتبقى
  الأفعال المغيِّرة مؤكَّدة ومدققة.

## إعداد التطوير

- تحتاج إلى جهاز/محاكي مروَّت (KernelSU أو APatch أو Magisk) للاختبار.
- ابن الملف المضغوط القابل للفلاش: `cd module && zip -r9 ../MAGNUS-BACKUP-dev.zip .` ثم افلشه.
- واجهة WebUI موجودة في `module/webroot/` (افتحها من مدير الجذر). الخلفية هي
  `module/helper.sh` (الموزع) و`module/worker.sh` (المحرك المنفصل).
- الملفات التنفيذية الأصيلة تقيم في `module/bin/<abi>/` وتنتجها CI
  (`.github/scripts/build_bin.sh`)؛ لا تعيد بناءها يدويا في العادة.

## الأعراف

- **كل ملف مصدري** (`.sh`, `.js`, `.css`, `.html`, `.svg`, `.yml`) يبدأ بترويسة
  لافتة المشروع (انسخها من أي ملف موجود). لا استثناءات.
- **الشفرة والتعليقات بالإنجليزية.** أبق التعليقات في حدها الأدنى وحيث تلزم فقط.
- **لا شرطة em أو en**؛ استخدم دائما شرطة عادية `-`.
- واجهة WebUI هي **vanilla JS** (ملف `scripts.js` واحد)؛ بلا أطر عمل. تواصل مع الجذر فقط عبر
  غلاف `helper(verb, args)`، واهرب (escape) كل قيمة مُدمجة.
- **لا تُضعِف أبدا** ميزة حقيقية (مثل الحفاظ على SELinux/uid/gid/الأوضاع).
- الأفعال المغيِّرة (الاستعادة، الحذف) يجب أن تطلب التأكيد وتكتب سجل تدقيق.

## التدويل (i18n)

- سلاسل الواجهة تقيم في `module/webroot/lang/`. الإنجليزية هي الحل الاحتياطي المرجعي
  (`en.js` + `en.json`)؛ اللغات العشرون الأخرى هي `<code>.json`.
- لإضافة سلسلة أو تغييرها: عدّل `en.js` **و** `en.json`، ثم حدّث كل
  `<code>.json`. لمس أي عنوان مرئي يعني تحديث **كل** ملفات اللغة و
  **كل** `README.<code>.md`.
- الترجمات هي JSON بسيط, مساهمة أولى رائعة. انظر قائمة اللغات في
  `module/webroot/i18n.js`.

## الالتزامات وطلبات السحب

- أبقِ طلبات السحب مركزة. صِف ما ولماذا.
- وقّع التزاماتك (DCO): `git commit -s` (يضيف `Signed-off-by:`).
- يجب أن تبقى CI خضراء. كن لطيفا في المراجعات, انظر [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md).

## مسائل أولى جيدة

ابحث عن وسمَي `good first issue` و`help wanted`. الترجمات، والتوثيق، والإعدادات
المسبقة الجديدة لوجهات `rclone`، وتحسين واجهة WebUI كلها نقاط انطلاق رائعة.

<!-- doc-footer -->

---

> _تم إنشاء هذا التوثيق باستخدام Claude (Anthropic) ويتولى صيانته VD171. التصحيحات والتحسينات مرحّب بها، راجع [CONTRIBUTING.md](CONTRIBUTING.md)._
