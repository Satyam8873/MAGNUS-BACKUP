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
  <b>रूट के रूप में पूर्ण ऐप और डेटा बैकअप तथा पुनर्स्थापना, पूरी तरह एक WebUI से संचालित।</b><br>
  KernelSU / APatch / Magisk मॉड्यूल। कोई "grant su" संकेत नहीं, कोई <code>sucompat</code> टॉगल नहीं।
</p>

<p align="center">
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/releases">Releases</a> ·
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/hi-Home">Wiki</a> ·
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/hi-USER-GUIDE">उपयोक्ता मार्गदर्शिका</a> ·
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/hi-AI-AGENTS">एआई एजेंट</a> ·
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/hi-ARCHITECTURE">आर्किटेक्चर</a> ·
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/hi-BINARIES">साथ दी गई बाइनरी</a> ·
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/hi-CHANGELOG">बदलाव सूची</a> ·
  <a href="https://xdaforums.com/t/VD-Backup.4807267/">XDA thread</a>
</p>

> **Languages:** [English](README.md) · [العربية](README.ar.md) · [Čeština](README.cs.md) · [Deutsch](README.de.md) · [Español](README.es.md) · [فارسی](README.fa.md) · [Français](README.fr.md) · हिन्दी · [Bahasa Indonesia](README.id.md) · [Italiano](README.it.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Nederlands](README.nl.md) · [Polski](README.pl.md) · [Português](README.pt.md) · [Русский](README.ru.md) · [Svenska](README.sv.md) · [ไทย](README.th.md) · [Türkçe](README.tr.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · [中文](README.zh.md)

| Home | Apps | Schedule |
|:---:|:---:|:---:|
| <img src="docs/screenshots/hi/home-dark.png" alt="Home" width="100%"> | <img src="docs/screenshots/hi/apps-dark.png" alt="Apps" width="100%"> | <img src="docs/screenshots/hi/schedule-dark.png" alt="Schedule" width="100%"> |
| **गंतव्य** | **सेटिंग्स** | **गतिविधि लॉग** |
| <img src="docs/screenshots/hi/destinations-dark.png" alt="Destinations" width="100%"> | <img src="docs/screenshots/hi/settings-dark.png" alt="Settings" width="100%"> | <img src="docs/screenshots/hi/activitylog-dark.png" alt="Activity log" width="100%"> |

---

## क्यों

Magnus Backup एक रूट **WebUI मॉड्यूल** है जो आपके ऐप्स और उनके डेटा का बैकअप लेता और पुनर्स्थापित करता है,
**मुख्य सुविधाओं के लिए किसी साथी ऐप के बिना**: क्योंकि मॉड्यूल पहले से ही रूट है, इसलिए "अनुमति देने"
जैसा कुछ नहीं है। इसका लक्ष्य है कि लोकप्रिय बैकअप ऐप्स जो कुछ करते हैं वह सब एक ही जगह, एक साफ-सुथरी
WebUI के साथ उपलब्ध हो।

इसे **Swift Backup, Neo-Backup और Android-DataBackup** के खुले, रूट-मूल **उत्तराधिकारी** के रूप में
बनाया गया है: उन सबके कामों का मेल, AGPLv3 के तहत, और यह मौजूदा Neo-Backup तथा Android-DataBackup
बैकअप तक आयात कर सकता है ताकि आप आसानी से स्थानांतरित हो सकें।

## सुविधाएँ

- **ऐप्स:** APK (बेस + स्प्लिट्स), ऐप डेटा (`/data/data`), डिवाइस-सुरक्षित डेटा
  (`/data/user_de`), बाहरी डेटा (`Android/data`), OBB, मीडिया।
- **सिस्टम/विशेष डेटा:** अनुमतियाँ, AppOps, और (ऑप्ट-इन) SSAID, जहाँ रूट अनुमति देता है।
- **बैकअप मोड:** **पूर्ण** (पोर्टेबल `tar.zst`), **स्नैपशॉट** (वृद्धिशील +
  संस्करणित, `restic` के ज़रिए) और **मिरर** (1:1 सिंक, `rclone`/`rsync` के ज़रिए)।
- **निष्ठापूर्ण संरक्षण:** SELinux संदर्भ, uid/gid, मोड, xattr और क्षमताएँ (capabilities)।
- **संपीड़न:** कोई नहीं / lz4 / zstd / gzip (gzip = "संगतता मोड", कहीं भी खुलता है)।
- **एन्क्रिप्शन:** वैकल्पिक और पोर्टेबल (`age` + पासफ़्रेज़, या AES-256 zip), कभी भी डिवाइस हार्डवेयर
  से बँधा नहीं, इसलिए बैकअप किसी दूसरे डिवाइस पर पुनर्स्थापित होता है या किसी PC पर खुलता है।
  एक एन्क्रिप्टेड बैकअप अपने मेटाडेटा (अनुमतियाँ, ऐप लेबल, फ़ाइल सूची) को भी सील कर देता है, इसलिए
  अकेली फ़ाइलें कुछ नहीं बतातीं, जबकि WebUI फिर भी उसे तुरंत सूचीबद्ध करता है।
- **गंतव्य:** लोकल, SFTP, SCP, SMB, WebDAV, FTP, S3 और 70+ और (`rclone`),
  साथ ही `rsync` और `restic` रिपॉज़िटरी। एक छोटे, ऑप्ट-इन साथी के ज़रिए वैकल्पिक Google Drive।
- **Telegram:** MTProto के ज़रिए एक निजी Telegram चैनल में असीमित क्लाउड स्टोरेज के रूप में बैकअप लें, पुनर्स्थापना और हटाना भी WebUI से।
- **अखंडता:** हर आर्काइव को मैनिफ़ेस्ट के विरुद्ध सत्यापित किया जाता है, dry-run और restore-test आपको
  किसी बैकअप को बिना कुछ छुए जाँचने देते हैं।
- **चयनात्मक और बैच पुनर्स्थापना:** किसी बैकअप के आइटम का कोई भी उपसमुच्चय पुनर्स्थापित करें, या कई बैकअप मल्टी-सेलेक्ट
  करके उन सभी को एक साथ पुनर्स्थापित करें, बैकअप हटाएँ और हर विध्वंसक क्रिया का एक गतिविधि/ऑडिट लॉग रखें।
- **विशेष बैकअप:** संदेश (SMS/MMS/RCS), संपर्क और कॉल लॉग, Wi-Fi और Bluetooth, एक वैकल्पिक पोर्टेबल JSON
  निर्यात के साथ जिसे आप किसी PC पर खोल सकते हैं।
- **सिस्टम फ़ाइलें (`/data/adb`):** स्वयं root परिवेश का बैकअप लें (मॉड्यूल, उनका डेटा और कॉन्फ़िग) यह सब या एक
  उपवृक्ष जिसे आप एक फ़ाइल ट्री से चुनते हैं, जिसमें हर फ़ाइल उसके मूल स्वामी और SELinux संदर्भ के साथ पुनर्स्थापित
  होती है ताकि root काम करता रहे। उन्नत, केवल वही जो आप चुनते हैं।
- **शेड्यूलिंग + ऑटोमेशन:** एक अकेले ऐप, एक समूह, या सभी ऐप्स को लक्षित करने वाले दोहराए जाने वाले **बैकअप या restore**
  कार्य, एक या अधिक Android उपयोगकर्ताओं के लिए (एक कार्य प्रोफ़ाइल सहित), keep-N छँटाई के साथ, साथ ही इंस्टॉल/अपडेट पर ऑप्ट-इन स्वचालित बैकअप और एक बहिष्कृत-ऐप्स सूची।
- **इंस्टॉल स्रोत:** पुनर्स्थापित ऐप्स डिफ़ॉल्ट रूप से अपने इंस्टॉल स्रोत के रूप में Play Store बताते हैं
  (टॉगल करने योग्य), एक उन्नत ऑप्ट-इन आरंभकर्ता पैकेज और स्रोत को भी गढ़ देता है।
- **सिस्टम-ऐप माउंटिंग:** असली `/system` विभाजन को छुए बिना किसी इंस्टॉल्ड ऐप को, या किसी बैकअप की गई ऐप
  को, सिस्टम ऐप के रूप में माउंट करें (systemless ओवरले उप-मॉड्यूल, NoMount-सजग), उसे HMA-OSS और SUSFS से
  छिपाने के सुझाव और जाँच के साथ।
- **पृष्ठभूमि:** बैकअप/पुनर्स्थापना अलग से चलती है और WebUI बंद करने पर भी चलती रहती है, आरंभ/समाप्ति
  सूचनाओं के साथ।
- **आयात:** मौजूदा Neo-Backup और Android-DataBackup बैकअप आयात करता है, जिनमें पासवर्ड-एन्क्रिप्टेड
  भी शामिल हैं।

## AI एजेंट

Magnus Backup को केवल लोगों के लिए ही नहीं, बल्कि एआई सहायकों और एजेंटों के लिए भी स्वागतयोग्य बनाया
गया है। इंजन JSON बोलता है (हर `helper.sh` क्रिया एक एकल JSON ऑब्जेक्ट लौटाती है), कोड, दस्तावेज़ और
फ़ाइल संरचना मशीन-पठन के लिए व्यवस्थित हैं, और एआई-सहायित योगदानों की समीक्षा और स्वीकृति किसी भी अन्य
की तरह होती है। एक एजेंट उसी API के ज़रिए, जिसे WebUI उपयोग करती है, मॉड्यूल की **हर** क्रिया को बिना
इंटरफ़ेस के संचालित कर सकता है, पूर्ण नियंत्रण सतह के लिए
**[docs/AI-AGENTS.md](docs/AI-AGENTS.md)** देखें, और योगदान के लिए
[CONTRIBUTING.md](CONTRIBUTING.md#ai-contributors-welcome) देखें।

## स्थापना

1. नवीनतम `MAGNUS-BACKUP-vX.Y.zip` को [रिलीज़](https://github.com/Satyam8873/MAGNUS-BACKUP/releases) से डाउनलोड करें।
2. इसे KernelSU / APatch / Magisk प्रबंधक में फ़्लैश करें, तुरंत उपयोग योग्य, रीबूट की आवश्यकता नहीं।
3. बैकअप को कॉन्फ़िगर करने और चलाने के लिए मॉड्यूल की **WebUI** खोलें। बस इतना ही।

**संस्करण।** हर रिलीज़ छह zips के रूप में आती है। `universal-full`, हर आर्किटेक्चर और हर binary एम्बेडेड (cloud प्रदाताओं के लिए `rclone` और snapshots के लिए `restic` सहित), पूरी तरह ऑफ़लाइन, कभी कुछ भी डाउनलोड नहीं होता, कोई भी डिवाइस, सबसे बड़ा। `universal-lite`, हर आर्किटेक्चर, पर दो सबसे बड़ी binaries (`rclone`, `restic`) हटाकर, सबसे छोटा, अब भी बिना कोई डाउनलोड किए local, SSH/SFTP और `rsync` बैकअप करता है, और जब आप पहली बार किसी cloud गंतव्य (`rclone`) या snapshot मोड (`restic`) का उपयोग करते हैं तो वह उस छोटे प्रति-आर्किटेक्चर ऐडऑन को एक बार डाउनलोड करने की पेशकश करता है (SHA-256 से सत्यापित) और उसे कैश कर लेता है, जिससे वे सुविधाएँ भी काम करने लगती हैं। `<abi>-full` (`arm64-v8a`, `armeabi-v7a`, `x86`, `x86_64`), एक ही आर्किटेक्चर, हर binary एम्बेडेड के साथ, `universal-full` से छोटा। अपना आर्किटेक्चर जानते हैं -> `<abi>-full` चुनें, सबसे छोटा चाहिए और cloud या snapshots के लिए एक बार का डाउनलोड मंज़ूर है -> `universal-lite`, सब कुछ एम्बेडेड, बिना किसी डाउनलोड के (ऑफ़लाइन / रिकवरी) चाहिए -> कोई full संस्करण। [रिलीज़](https://github.com/Satyam8873/MAGNUS-BACKUP/releases) देखें।

यहाँ नए हैं? [उपयोक्ता मार्गदर्शिका](docs/USER-GUIDE.md) आपको स्थापना से पुनर्स्थापना तक ले जाती है।

## सुरक्षा

Magnus Backup root के रूप में चलता है और आपके ऐप डेटा को और, वैकल्पिक रूप से, आपके क्रेडेंशियल और एन्क्रिप्शन पासफ़्रेज़ को संभालता है, एक बैकअप में संवेदनशील डेटा हो सकता है, इसलिए इसे किसी पासफ़्रेज़ से सुरक्षित रखें और ऐसी जगह रखें जिस पर आप भरोसा करते हैं। क्रेडेंशियल विश्राम अवस्था में एन्क्रिप्टेड रूप में संग्रहीत होते हैं, कभी भी सादे पाठ में नहीं, और एन्क्रिप्शन कभी भी डिवाइस हार्डवेयर से बँधा नहीं होता, इसलिए एन्क्रिप्टेड बैकअप की रक्षा पासफ़्रेज़ ही करता है। किसी भेद्यता की सूचना [SECURITY.md](SECURITY.md) के अनुसार दें।

## बिल्ड

मॉड्यूल shell + WebUI के साथ-साथ प्रति-ABI स्थिर बाइनरियाँ (`tar`, `zstd`, `lz4`,
`rclone`, `rsync`, ssh, `restic`) है, जो `armeabi-v7a`, `arm64-v8a`, `x86`,
`x86_64` के लिए बनाई गई हैं। [CONTRIBUTING.md](CONTRIBUTING.md) और CI वर्कफ़्लो देखें।

## पोर्टेबिलिटी

आपके बैकअप **इस मॉड्यूल में बंद नहीं हैं**। सब कुछ मानक प्रारूपों
(`tar`, `gzip`, `zstd`, `age`, `zip`, `restic`) का उपयोग करता है जो Windows, macOS और Linux पर
सामान्य उपकरणों या फ़ाइल प्रबंधकों से खुलते हैं। हर एन्क्रिप्टेड बैकअप के साथ एक **RECOVERY** नोट आता है
जिसमें किसी PC पर डिक्रिप्ट और एक्सट्रैक्ट करने के ठीक-ठीक कमांड होते हैं।

## वृद्धिशील अपडेट (VDLU)

Magnus Backup **[VDLiveUpdate](https://github.com/VD171/VDLiveUpdate) (VDLU)** इंजन के साथ आता है (`vdlu/` में अंतर्निहित): मॉड्यूल पूरे `.zip` को दोबारा डाउनलोड करने के बजाय केवल बदली हुई फ़ाइलों को लाकर खुद को अपडेट करता है (कंटेंट-एड्रेस्ड ब्लॉब्स + एक हस्ताक्षरित `manifest.json`)। **सुदृढ़** प्रोफ़ाइल: ed25519 हस्ताक्षर अनिवार्य है और डाउनग्रेड अवरुद्ध रहते हैं, पूरा `.zip` एक फ़ॉलबैक के रूप में मान्य बना रहता है।

- **केवल LIVE** (कोई रीबूट नहीं): अपडेट अगले बूट पर `service.sh` के ज़रिए पृष्ठभूमि में लागू होते हैं, और जब कोई feed पहुँच योग्य नहीं होता तो कुछ नहीं करते।
- **स्थिति** `/data/adb/vdbackup/vdlu/` में है, मॉड्यूल के बाहर, ताकि यह रीफ़्लैश के बाद भी बनी रहे।
- **WebUI:** प्रगति टोस्ट और रद्द करने वाला एक **अपडेट** पैनल, स्वतः-अपडेट वैकल्पिक (opt-in) है।

## दस्तावेज़ीकरण

- **[विकी](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/hi-Home)**: दस्तावेज़, ऑनलाइन ब्राउज़ करने योग्य।
- **[उपयोक्ता मार्गदर्शिका](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/hi-USER-GUIDE)**: आद्योपांत, स्थापना से पुनर्स्थापना तक।
- **[एआई एजेंट](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/hi-AI-AGENTS)**: JSON API के ज़रिए हर क्रिया को बिना इंटरफ़ेस के चलाएँ।
- **[आर्किटेक्चर](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/hi-ARCHITECTURE)** और **[फ़ाइल संरचना](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/hi-FILE-STRUCTURE)**: यह कैसे काम करता है।
- **[साथ दी गई बाइनरी](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/hi-BINARIES)**: हर पूर्व-संकलित बाइनरी का स्रोत और SHA-256, पूर्ण ऑडिट के लिए।
- **[रिकवरी](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/hi-RECOVERY)**: मॉड्यूल के बिना PC पर बैकअप खोलें और डिक्रिप्ट करें।
- **[योगदान](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/hi-CONTRIBUTING)** और **[सुरक्षा](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/hi-SECURITY)**।
- **[बदलाव सूची](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/hi-CHANGELOG)** और **[आचार संहिता](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/hi-CODE_OF_CONDUCT)**।

<!-- /vd-docs -->

## यह भी देखें

- **[COPG-VD](https://github.com/VD171/COPG-VD)**: वैश्विक डिवाइस फ़िंगरप्रिंट और Play Integrity स्पूफिंग, प्रति-ऐप स्कोप और एक WebUI के साथ पूरे डिवाइस पर।
- **[VDdropbear](https://github.com/VD171/VD-dropbear)**: एक स्वतंत्र, root युक्त SSH डीमन (Dropbear)।
- **[VDGoogle](https://github.com/VD171/VD-Google)**: आपकी Google सेवाएँ (RCS, Wallet, Play Integrity प्रमाणन), आपके डिवाइस पर बिना इंटरनेट के पढ़ी जाती हैं।
- **[VDInstaller](https://github.com/VD171/VD-Installer)**: सिंगल, बैच और स्प्लिट APKs के लिए एक सहज root साइडलोड इंस्टॉलर, जिसमें Play Protect वेरिफायर टॉगल और इंस्टॉल-सोर्स स्पूफिंग है।
- **[VDInfos](https://github.com/VD171/VD-Infos)**: एक डिवाइस मेथड डिबगर जो हर आइटम को उसे पढ़ सकने वाले हर मेथड से पढ़ता है और उन्हें आमने-सामने रखकर तुलना करता है।
- **[VDLiveUpdate](https://github.com/VD171/VDLiveUpdate)**: KernelSU, APatch और Magisk मॉड्यूल में एम्बेडेड एक फ्लैशलेस, इंक्रीमेंटल सेल्फ-अपडेट इंजन।
- **[VDModules](https://github.com/VD171/VD-Modules)**: VD171 के Android पारिस्थितिकी तंत्र का घर और कैटलॉग.
- **[@VictorGabriel7Dev/build.prop](https://github.com/VictorGabriel7Dev/build.prop)**: Pixel `build.prop` फ़िंगरप्रिंट का एक डेटासेट ([@T3SL4](https://github.com/0x11DFE) का फ़ोर्क)।
- **[@VictorGabriel7Dev/mtproto-store](https://github.com/VictorGabriel7Dev/mtproto-store)**: एक छोटे Go CLI से Telegram को ऑब्जेक्ट स्टोर के रूप में उपयोग करें।

## संपर्क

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

## लाइसेंस

[GNU AGPL-3.0-or-later](LICENSE)। नेटवर्क कॉपीलेफ़्ट: यदि आप एक संशोधित संस्करण चलाते हैं,
चाहे एक सेवा के रूप में ही क्यों न हो, तो आपको उसका स्रोत उपलब्ध कराना होगा।

## ट्रेडमार्क

Magnus Backup एक स्वतंत्र, अनौपचारिक परियोजना है। यह Google LLC या किसी अन्य विक्रेता से संबद्ध, समर्थित या प्रायोजित नहीं है। "Google Drive", "Android" तथा संबंधित नाम और लोगो अपने-अपने स्वामियों के ट्रेडमार्क हैं। Magnus Backup आपके डिवाइस पर चलता है और केवल उन्हीं गंतव्यों पर अपलोड करता है जिन्हें आप कॉन्फ़िगर करते हैं।

## Tags

`android` `backup` `restore` `app-data` `migration` `neo-backup` `databackup` `kernelsu` `apatch` `magisk` `webui` `root` `tar` `zstd` `restic` `rclone` `age` `encryption` `ssaid` `appops` `on-device` `agpl` `ai-friendly` `telegram` `rcs` `vdbackup`

---

📣 **अपडेट के लिए चैनल से जुड़ें:** @Priv8_VD https://t.me/Priv8_VD
