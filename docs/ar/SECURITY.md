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

> **Languages:** [English](../../SECURITY.md) · العربية · [Čeština](../cs/SECURITY.md) · [Deutsch](../de/SECURITY.md) · [Español](../es/SECURITY.md) · [فارسی](../fa/SECURITY.md) · [Français](../fr/SECURITY.md) · [हिन्दी](../hi/SECURITY.md) · [Bahasa Indonesia](../id/SECURITY.md) · [Italiano](../it/SECURITY.md) · [日本語](../ja/SECURITY.md) · [한국어](../ko/SECURITY.md) · [Nederlands](../nl/SECURITY.md) · [Polski](../pl/SECURITY.md) · [Português](../pt/SECURITY.md) · [Русский](../ru/SECURITY.md) · [Svenska](../sv/SECURITY.md) · [ไทย](../th/SECURITY.md) · [Türkçe](../tr/SECURITY.md) · [Українська](../uk/SECURITY.md) · [Tiếng Việt](../vi/SECURITY.md) · [中文](../zh/SECURITY.md)

---

# سياسة الأمان

يعمل Magnus Backup بصلاحية الجذر ويتعامل مع بياناتك و(اختياريا) بيانات اعتمادك
وعبارات مرور التشفير. نحن نأخذ الأمان على محمل الجد.

## الإبلاغ عن ثغرة

- **الموقع:** https://vd171.ru
- **الموقع:** https://vd.priv8.ru
- **المسائل:** https://github.com/Satyam8873/MAGNUS-BACKUP/issues
- **GitHub:** [@VD171](https://github.com/VD171)
- **XDA-Developers:** [@VD171](https://xdaforums.com/m/vd171.4699873/)
- **موضوع XDA:** https://xdaforums.com/t/VD-Backup.4807267/
- **Telegram:** [@VD_Priv8](https://t.me/VD_Priv8)
- **Channel:** [@Priv8_VD](https://t.me/Priv8_VD)
- **Discord:** [@VD.Priv8](https://discord.com/users/1296831918989639721)
- **البريد الإلكتروني:** vd.priv8@pm.me

أرفق وصفا واضحا، وإن أمكن، خطوات إعادة الإنتاج. سنرد في
أقرب وقت ممكن وننسب الفضل إليك إن رغبت.

## ملاحظات النطاق

- تُخزَّن بيانات الاعتماد وعبارات المرور مشفرة أثناء السكون ولا تُكتب أبدا بنص
  صريح. لا تُربط النسخ الاحتياطية أبدا بمفاتيح أجهزة مقيدة بالعتاد (فتبقى
  قابلة للنقل)، وهذا يعني أيضا أن عبارة المرور هي ما يحمي النسخة الاحتياطية المشفرة -
  فاختر عبارة قوية.
- تُحفظ بيانات الاعتماد هذه في تخزين مشفَّر بالاعتماد (`/data/misc_ce`)، مقفل حتى أول إلغاء قفل بعد إعادة التشغيل، فلا تُقرأ أبدًا قبل ذلك الإلغاء، بخلاف `/data/adb`. وتحديث الوحدة ينقل أي نسخ قديمة إلى هناك بشكل دائم (مع التحقق من كل ملف قبل حذف الأصل)، وتبقى عبر عمليات إعادة التثبيت.
- يجب أن تبقى وجهة النسخ المحلية نفسها مشفَّرة في حالة السكون: يُسمح فقط بتخزين المستخدم الداخلي والقابل للإزالة، وليس `/data/adb` أو `/data/system` أو مسارات أخرى قابلة للقراءة قبل أول إلغاء قفل، ولا اجتياز `..`. وسائط SD/USB القابلة للإزالة غير مشفَّرة في السكون، لذا يتم تحذيرك (دون منع) بتفعيل تشفير النسخة الاحتياطية لها.
- تطبيق Google Drive المرافق الاختياري يجب أن يُخفى دائما باستخدام [HMA-OSS](https://github.com/frknkrc44/HMA-OSS) حتى لا
  يكشف عن الجذر أو أداة إقلاع مفتوحة القفل.
- تعمل الاستعادة بصلاحيات الجذر، لذا يُفحص كل أرشيف قبل كتابة أي شيء: فأي نسخة
  احتياطية تشير محتوياتها إلى خارج هدفها (مسار مطلق أو مكوّن `..`) تُرفض، ولا
  يُستخرج أي ملف حتى يجتاز الأرشيف كاملا الفحص.
- كل ملف ثنائي ومكتبة مبنيان مسبقا يمكن تتبعهما إلى مصدر أعلى عام مثبّت مع SHA-256 مسجّل، والبيان
  مرفق على الجهاز، بحيث يمكن تدقيق الحمولة المرفقة وإعادة إنتاجها. انظر [BINARIES.md](BINARIES.md).

<!-- doc-footer -->

---

> _تم إنشاء هذا التوثيق باستخدام Claude (Anthropic) ويتولى صيانته VD171. التصحيحات والتحسينات مرحّب بها، راجع [CONTRIBUTING.md](CONTRIBUTING.md)._
