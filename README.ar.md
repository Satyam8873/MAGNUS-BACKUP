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
  <b>نسخ احتياطي واستعادة كاملان للتطبيقات والبيانات بصلاحيات الجذر, يُدار بالكامل من واجهة WebUI.</b><br>
  وحدة KernelSU / APatch / Magisk. بلا مطالبة "منح su"، وبلا تبديل <code>sucompat</code>.
</p>

<p align="center">
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/releases">Releases</a> ·
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/ar-Home">Wiki</a> ·
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/ar-USER-GUIDE">دليل المستخدم</a> ·
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/ar-AI-AGENTS">وكلاء الذكاء الاصطناعي</a> ·
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/ar-ARCHITECTURE">البنية</a> ·
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/ar-BINARIES">الملفات الثنائية المُضمَّنة</a> ·
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/ar-CHANGELOG">سجل التغييرات</a> ·
  <a href="https://xdaforums.com/t/VD-Backup.4807267/">XDA thread</a>
</p>

> **Languages:** [English](README.md) · العربية · [Čeština](README.cs.md) · [Deutsch](README.de.md) · [Español](README.es.md) · [فارسی](README.fa.md) · [Français](README.fr.md) · [हिन्दी](README.hi.md) · [Bahasa Indonesia](README.id.md) · [Italiano](README.it.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Nederlands](README.nl.md) · [Polski](README.pl.md) · [Português](README.pt.md) · [Русский](README.ru.md) · [Svenska](README.sv.md) · [ไทย](README.th.md) · [Türkçe](README.tr.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · [中文](README.zh.md)

| Home | Apps | Schedule |
|:---:|:---:|:---:|
| <img src="docs/screenshots/ar/home-dark.png" alt="Home" width="100%"> | <img src="docs/screenshots/ar/apps-dark.png" alt="Apps" width="100%"> | <img src="docs/screenshots/ar/schedule-dark.png" alt="Schedule" width="100%"> |
| **الوجهات** | **الإعدادات** | **سجل النشاط** |
| <img src="docs/screenshots/ar/destinations-dark.png" alt="Destinations" width="100%"> | <img src="docs/screenshots/ar/settings-dark.png" alt="Settings" width="100%"> | <img src="docs/screenshots/ar/activitylog-dark.png" alt="Activity log" width="100%"> |

---

## لماذا

Magnus Backup هي **وحدة WebUI** بصلاحيات الجذر تنسخ تطبيقاتك وبياناتها احتياطيًا وتستعيدها
**دون تطبيق مرافق للميزات الأساسية**: لأن الوحدة تعمل بصلاحيات الجذر أصلًا، فلا شيء "يُسمح به".
هدفها تغطية كل ما تفعله تطبيقات النسخ الاحتياطي الشائعة، في مكان واحد، عبر واجهة WebUI أنيقة.

وهي مصممة لتكون الخَلَف المفتوح الأصيل بصلاحيات الجذر لـ **Swift Backup وNeo-Backup
وAndroid-DataBackup**: اتحاد ما تفعله كلها، تحت رخصة AGPLv3، بل يمكنها حتى استيراد نُسخ
Neo-Backup وAndroid-DataBackup الموجودة كي تنتقل إليها.

## الميزات

- **التطبيقات:** APK (الأساس + الأجزاء)، بيانات التطبيق (`/data/data`)، البيانات المحمية بالجهاز
  (`/data/user_de`)، البيانات الخارجية (`Android/data`)، OBB، الوسائط.
- **بيانات النظام/الخاصة:** الأذونات، AppOps، و(باختيار صريح) SSAID، حيثما يسمح الجذر.
- **أوضاع النسخ الاحتياطي:** **كامل** (`tar.zst` محمول)، **لقطة** (تزايدي +
  مُؤرشف بالإصدارات، عبر `restic`) و**مرآة** (مزامنة 1:1، عبر `rclone`/`rsync`).
- **حفظ أمين:** سياقات SELinux، uid/gid، الأوضاع، xattr والقدرات.
- **الضغط:** بلا / lz4 / zstd / gzip (gzip = "وضع التوافق"، يُفتح في أي مكان).
- **التعمية:** اختيارية ومحمولة (`age` + عبارة مرور، أو zip بتعمية AES-256), غير مرتبطة أبدًا
  بعتاد الجهاز، لذا تُستعاد النسخة على جهاز آخر أو تُفتح على حاسوب.
  كما تُحكِم النسخة الاحتياطية المعمّاة إغلاق بياناتها الوصفية (الأذونات، اسم التطبيق،
  قائمة الملفات)، فلا تكشف الملفات وحدها شيئا، بينما تظل واجهة الويب تسردها فورا.
- **الوجهات:** محلي، SFTP، SCP، SMB، WebDAV، FTP، S3 و70+ غيرها (`rclone`)،
  إضافة إلى مستودعات `rsync` و`restic`. Google Drive اختياري عبر مرافق صغير باختيار صريح.
- **Telegram:** انسخ احتياطيًا إلى قناة تيليجرام خاصة كتخزين سحابي غير محدود عبر MTProto، الاستعادة والحذف أيضًا من واجهة الويب.
- **السلامة:** يُتحقق من كل أرشيف مقابل البيان؛ ويتيح لك التشغيل التجريبي واختبار الاستعادة فحص
  نسخة احتياطية دون المساس بأي شيء.
- **الاستعادة الانتقائية والدُّفعية:** استعادة أي مجموعة فرعية من عناصر النسخة الاحتياطية، أو
  تحديد عدة نسخ احتياطية واستعادتها كلها دفعة واحدة؛ حذف النسخ الاحتياطية والاحتفاظ بسجل
  نشاط/تدقيق لكل إجراء مُتلِف.
- **النسخ الاحتياطية الخاصة:** الرسائل (SMS/MMS/RCS)، جهات الاتصال وسجل المكالمات، Wi-Fi وBluetooth،
  مع تصدير JSON محمول اختياري يمكنك فتحه على حاسوب.
- **ملفات النظام (`/data/adb`):** انسخ بيئة الـ root نفسها (الوحدات وبياناتها وإعداداتها) كلها أو
  شجرة فرعية تختارها من شجرة ملفات، مع استعادة كل ملف إلى مالكه الأصلي وسياق SELinux الأصلي كي
  يظل الـ root عاملا. متقدم؛ فقط ما تختاره.
- **الجدولة + الأتمتة:** مهام **نسخ احتياطي أو استعادة** متكررة تستهدف تطبيقا واحدا أو
  مجموعة أو كل التطبيقات، لمستخدم واحد أو أكثر من مستخدمي أندرويد (بما في ذلك ملف العمل)، مع تقليم keep-N، إضافة إلى نسخ احتياطي تلقائي باختيار صريح عند
  التثبيت/التحديث وقائمة تطبيقات مستبعَدة.
- **مصدر التثبيت:** تُبلِّغ التطبيقات المستعادة عن متجر Play كمصدر تثبيتها افتراضيًا (قابل
  للتبديل)؛ ويزيّف خيار متقدم باختيار صريح أيضًا الحزمة المُبادِرة والمصدر.
- **تركيب تطبيق كتطبيق نظام:** تركيب تطبيق مثبّت، أو استعادة تطبيق منسوخ احتياطيا، كتطبيق نظام
  دون المساس بقسم `/system` الحقيقي (وحدة فرعية تراكبية بلا نظام، تدرك NoMount)، مع اقتراح
  وفحص لإخفائه بـ HMA-OSS وSUSFS.
- **الخلفية:** يعمل النسخ/الاستعادة منفصلًا ويبقى بعد إغلاق واجهة WebUI، مع إشعارات
  البدء/الانتهاء.
- **الاستيراد:** يستورد نُسخ Neo-Backup وAndroid-DataBackup الموجودة،
  بما فيها المعمّاة بكلمة مرور.

## وكلاء الذكاء الاصطناعي

صُممت Magnus Backup لتكون مرحِّبة بمساعدي ووكلاء الذكاء الاصطناعي، لا بالأشخاص فحسب.
يتحدث المحرك JSON (كل فعل في `helper.sh` يُعيد كائن JSON واحدًا)، والشيفرة والتوثيق وهيكل
الملفات مرتبة لقراءة الآلة، والمساهمات المدعومة بالذكاء الاصطناعي تُراجع وتُقبل كأي مساهمة أخرى.
يستطيع الوكيل إدارة **كل** إجراء في الوحدة بلا واجهة عبر نفس واجهة البرمجة التي تستخدمها الـ WebUI -
راجع **[docs/AI-AGENTS.md](docs/AI-AGENTS.md)** لسطح التحكم الكامل، و
[CONTRIBUTING.md](CONTRIBUTING.md#ai-contributors-welcome) للمساهمة.

## التثبيت

1. نزّل أحدث `MAGNUS-BACKUP-vX.Y.zip` من [الإصدارات](https://github.com/Satyam8873/MAGNUS-BACKUP/releases).
2. فلاشها في مدير KernelSU / APatch / Magisk, قابلة للاستخدام فورًا، دون حاجة لإعادة التشغيل.
3. افتح **واجهة WebUI** للوحدة لإعداد النسخ الاحتياطي وتشغيله. هذا كل شيء.

**الإصدارات.** ستة ملفات zip لكل إصدار. `universal-full`, كل المعماريات وكل الثنائيات مُضمَّنة (بما فيها `rclone` لمزودي السحابة و`restic` للقطات)، يعمل دون اتصال تماماً ولا يُنزَّل أي شيء أبداً، يعمل على أي جهاز، الأكبر. `universal-lite`, كل المعماريات دون أكبر ثنائيين (`rclone`، `restic`)، الأصغر؛ ولا يزال يدعم النسخ المحلي و SSH/SFTP و `rsync` دون أي تنزيل، وأول مرة تستخدم فيها وجهة سحابية (`rclone`) أو وضع اللقطات (`restic`) يعرض تنزيل تلك الإضافة الصغيرة الخاصة بالمعمارية مرة واحدة (مُتحقَّق منها عبر SHA-256) ويخزّنها مؤقتاً، فتعمل تلك الميزات أيضاً. `<abi>-full` (`arm64-v8a`، `armeabi-v7a`، `x86`، `x86_64`), معمارية واحدة مع كل الثنائيات مُضمَّنة، أصغر من `universal-full`. تعرف معماريتك؟ اختر `<abi>-full`؛ تريد الأصغر ولا تمانع تنزيلاً لمرة واحدة للسحابة أو اللقطات؟ `universal-lite`؛ تريد كل شيء مُضمَّناً بلا أي تنزيل (دون اتصال / للاستعادة)؟ إصدار full. انظر [الإصدارات](https://github.com/Satyam8873/MAGNUS-BACKUP/releases).

جديد هنا؟ يرافقك [دليل المستخدم](docs/USER-GUIDE.md) من التثبيت حتى الاستعادة.

## الأمان

يعمل Magnus Backup بصلاحيات الجذر ويتعامل مع بيانات تطبيقاتك، واختياريًا مع بيانات اعتمادك وعبارات مرور التشفير؛ قد تحتوي النسخة الاحتياطية على بيانات حساسة، لذا احمِها بعبارة مرور واحفظها في مكان تثق به. تُخزَّن بيانات الاعتماد مشفّرة أثناء السكون، ولا تُكتب أبدًا كنص صريح، والتشفير غير مرتبط أبدًا بعتاد الجهاز، لذا فإن عبارة المرور هي ما يحمي النسخة الاحتياطية المشفّرة. أبلغ عن أي ثغرة وفقًا لـ [SECURITY.md](SECURITY.md).

## البناء

الوحدة عبارة عن shell + WebUI إضافة إلى ثنائيات ساكنة لكل ABI (`tar`، `zstd`، `lz4`،
`rclone`، `rsync`، ssh، `restic`) مبنية لـ `armeabi-v7a`، `arm64-v8a`، `x86`،
`x86_64`. راجع [CONTRIBUTING.md](CONTRIBUTING.md) وسير عمل CI.

## قابلية النقل

نسخك الاحتياطية **ليست محبوسة داخل هذه الوحدة**. كل شيء يستخدم صيغًا قياسية
(`tar`، `gzip`، `zstd`، `age`، `zip`، `restic`) تُفتح على Windows وmacOS وLinux
بأدوات شائعة أو مديري ملفات. وتأتي كل نسخة معمّاة مع ملاحظة **RECOVERY** تحتوي على
الأوامر الدقيقة لفك التعمية والاستخراج على حاسوب.

## التحديثات التزايدية (VDLU)

يأتي Magnus Backup مزوّدًا بالمحرك **[VDLiveUpdate](https://github.com/VD171/VDLiveUpdate) (VDLU)** (مُضمَّن في `vdlu/`): تُحدِّث الوحدة نفسها بجلب الملفات التي تغيّرت فقط (كتل معنونة بالمحتوى + ملف `manifest.json` موقَّع)، بدلًا من إعادة تنزيل ملف `.zip` بالكامل. ملف التعريف **المُقوَّى**: توقيع ed25519 إلزامي والرجوع إلى إصدار أقدم محظور؛ ويبقى ملف `.zip` الكامل صالحًا كبديل احتياطي.

- **LIVE فقط** (دون إعادة تشغيل): تُطبَّق التحديثات عند الإقلاع التالي عبر `service.sh`، في الخلفية، ولا تفعل شيئًا عندما لا يكون هناك feed يمكن الوصول إليه.
- **الحالة** في `/data/adb/vdbackup/vdlu/`، خارج الوحدة، لذا تبقى بعد إعادة الفلاش.
- **WebUI:** لوحة **التحديثات** مع إشعار منبثق للتقدّم وزر إلغاء؛ والتحديث التلقائي اختياري.

## التوثيق

- **[الويكي](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/ar-Home)**: التوثيق، قابل للتصفح على الإنترنت.
- **[دليل المستخدم](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/ar-USER-GUIDE)**: من البداية إلى النهاية، من التثبيت حتى الاستعادة.
- **[وكلاء الذكاء الاصطناعي](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/ar-AI-AGENTS)**: قُد كل إجراء بلا واجهة عبر واجهة JSON البرمجية.
- **[البنية](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/ar-ARCHITECTURE)** و**[هيكل الملفات](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/ar-FILE-STRUCTURE)**: كيف تعمل.
- **[الملفات الثنائية المُضمَّنة](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/ar-BINARIES)**: المصدر وبصمة SHA-256 لكل ملف ثنائي مُترجَم مسبقًا، للتدقيق الكامل.
- **[الاستعادة](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/ar-RECOVERY)**: افتح وفك تشفير نسخة احتياطية على حاسوب دون الوحدة.
- **[المساهمة](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/ar-CONTRIBUTING)** و**[الأمان](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/ar-SECURITY)**.
- **[سجل التغييرات](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/ar-CHANGELOG)** و**[مدونة السلوك](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/ar-CODE_OF_CONDUCT)**.

<!-- /vd-docs -->

## انظر أيضًا

- **[COPG-VD](https://github.com/VD171/COPG-VD)**: انتحال شامل لبصمة الجهاز و Play Integrity، للجهاز بأكمله مع نطاق لكل تطبيق و WebUI.
- **[VDdropbear](https://github.com/VD171/VD-dropbear)**: خادم SSH مستقل يعمل بصلاحية root (Dropbear).
- **[VDGoogle](https://github.com/VD171/VD-Google)**: خدمات Google الخاصة بك (RCS وWallet وشهادات Play Integrity)، تُقرأ على جهازك دون إنترنت.
- **[VDInstaller](https://github.com/VD171/VD-Installer)**: مثبّت تثبيت جانبي سلس بصلاحية root لملفات APK المفردة والمجمّعة والمقسّمة، مع مفتاح لمدقّق Play Protect وانتحال مصدر التثبيت.
- **[VDInfos](https://github.com/VD171/VD-Infos)**: مُنقّح لطرق الجهاز يقرأ كل عنصر من خلال كل طريقة قادرة على قراءته ويقارن بينها جنبًا إلى جنب.
- **[VDLiveUpdate](https://github.com/VD171/VDLiveUpdate)**: محرّك تحديث ذاتي تدريجي بلا فلاش، مدمج في وحدات KernelSU و APatch و Magisk.
- **[VDModules](https://github.com/VD171/VD-Modules)**: موطن وفهرس نظام VD171 البيئي لأندرويد.
- **[@VictorGabriel7Dev/build.prop](https://github.com/VictorGabriel7Dev/build.prop)**: مجموعة بيانات من بصمات `build.prop` لأجهزة Pixel (مشتق من [@T3SL4](https://github.com/0x11DFE)).
- **[@VictorGabriel7Dev/mtproto-store](https://github.com/VictorGabriel7Dev/mtproto-store)**: استخدم Telegram كمخزن كائنات من خلال أداة Go CLI صغيرة.

## جهات الاتصال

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

## الرخصة

[GNU AGPL-3.0-or-later](LICENSE). حقوق النسخ الشبكية: إن شغّلت نسخة معدَّلة,
ولو كخدمة، فعليك أن تُتيح مصدرها.

## العلامات التجارية

Magnus Backup مشروع مستقل وغير رسمي. وهو غير مرتبط بشركة Google LLC أو أي مورّد آخر، ولا معتمَد منها ولا برعايتها. "Google Drive" و"Android" والأسماء والشعارات ذات الصلة علامات تجارية لأصحابها. يعمل Magnus Backup على جهازك ويرفع فقط إلى الوجهات التي تُعِدّها.

## الوسوم

`android` `backup` `restore` `app-data` `migration` `neo-backup` `databackup` `kernelsu` `apatch` `magisk` `webui` `root` `tar` `zstd` `restic` `rclone` `age` `encryption` `ssaid` `appops` `on-device` `agpl` `ai-friendly` `telegram` `rcs` `vdbackup`

---

📣 **انضم إلى القناة للتحديثات:** @Priv8_VD https://t.me/Priv8_VD
