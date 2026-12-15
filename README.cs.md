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
  <b>Úplné zálohování a obnova aplikací a dat jako root, plně ovládané přes WebUI.</b><br>
  Modul KernelSU / APatch / Magisk. Žádná výzva "udělit su", žádné přepínání <code>sucompat</code>.
</p>

<p align="center">
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/releases">Releases</a> ·
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/cs-Home">Wiki</a> ·
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/cs-USER-GUIDE">Uživatelská příručka</a> ·
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/cs-AI-AGENTS">AI agenti</a> ·
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/cs-ARCHITECTURE">Architektura</a> ·
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/cs-BINARIES">Přibalené binárky</a> ·
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/cs-CHANGELOG">Seznam změn</a> ·
  <a href="https://xdaforums.com/t/VD-Backup.4807267/">XDA thread</a>
</p>

> **Languages:** [English](README.md) · [العربية](README.ar.md) · Čeština · [Deutsch](README.de.md) · [Español](README.es.md) · [فارسی](README.fa.md) · [Français](README.fr.md) · [हिन्दी](README.hi.md) · [Bahasa Indonesia](README.id.md) · [Italiano](README.it.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Nederlands](README.nl.md) · [Polski](README.pl.md) · [Português](README.pt.md) · [Русский](README.ru.md) · [Svenska](README.sv.md) · [ไทย](README.th.md) · [Türkçe](README.tr.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · [中文](README.zh.md)

| Home | Apps | Schedule |
|:---:|:---:|:---:|
| <img src="docs/screenshots/cs/home-dark.png" alt="Home" width="100%"> | <img src="docs/screenshots/cs/apps-dark.png" alt="Apps" width="100%"> | <img src="docs/screenshots/cs/schedule-dark.png" alt="Schedule" width="100%"> |
| **Cíle** | **Nastavení** | **Protokol aktivity** |
| <img src="docs/screenshots/cs/destinations-dark.png" alt="Destinations" width="100%"> | <img src="docs/screenshots/cs/settings-dark.png" alt="Settings" width="100%"> | <img src="docs/screenshots/cs/activitylog-dark.png" alt="Activity log" width="100%"> |

---

## Proč

Magnus Backup je root-**modul WebUI**, který zálohuje a obnovuje vaše aplikace a jejich data
**bez doprovodné aplikace pro základní funkce**: protože modul už běží jako root, není co
"povolovat". Jeho cílem je pokrýt vše, co dělají oblíbené zálohovací aplikace, na jednom
místě a s přehledným WebUI.

Je zamýšlen jako otevřený, nativně-rootový **nástupce Swift Backup, Neo-Backup a
Android-DataBackup**: sjednocení toho, co dělají, pod licencí AGPLv3, a dokonce umí
importovat existující zálohy Neo-Backup a Android-DataBackup, abyste mohli přejít.

## Funkce

- **Aplikace:** APK (základ + splity), data aplikací (`/data/data`), data chráněná
  zařízením (`/data/user_de`), externí data (`Android/data`), OBB, média.
- **Systémová/zvláštní data:** oprávnění, AppOps a (volitelně) SSAID, kde to root umožňuje.
- **Režimy zálohování:** **Úplná** (přenosný `tar.zst`), **Snímek** (přírůstkový +
  verzovaný, přes `restic`) a **Zrcadlo** (synchronizace 1:1, přes `rclone`/`rsync`).
- **Věrné zachování:** kontexty SELinux, uid/gid, režimy, xattr a capabilities.
- **Komprese:** žádná / lz4 / zstd / gzip (gzip = "režim kompatibility", otevře se kdekoli).
- **Šifrování:** volitelné a přenosné (`age` + heslo nebo AES-256 zip), nikdy nevázané
  na hardware zařízení, takže se záloha obnoví na jiném zařízení nebo otevře na počítači.
  Šifrovaná záloha navíc zapečetí svá metadata (oprávnění, název aplikace, seznam souborů),
  takže ze samotných souborů nic nevyčtete, a přitom je WebUI stále okamžitě vypíše.
- **Cíle:** místní, SFTP, SCP, SMB, WebDAV, FTP, S3 a dalších 70+ (`rclone`),
  plus repozitáře `rsync` a `restic`. Volitelně Google Drive přes drobného volitelného společníka.
- **Telegram:** zálohuj do soukromého kanálu Telegramu jako neomezené cloudové úložiště přes MTProto, obnovení i mazání také z WebUI.
- **Integrita:** každý archiv je ověřen proti manifestu, zkušební běh (dry-run) a test
  obnovy umožňují zkontrolovat zálohu, aniž byste cokoli změnili.
- **Selektivní a dávková obnova:** obnovte libovolnou podmnožinu položek zálohy nebo vyberte
  více záloh a obnovte je všechny najednou, mažte zálohy a veďte protokol aktivity/auditu
  každé destruktivní akce.
- **Speciální zálohy:** zprávy (SMS/MMS/RCS), kontakty a seznam hovorů, Wi-Fi a Bluetooth,
  s volitelným přenosným exportem do JSON, který otevřete na PC.
- **Systémové soubory (`/data/adb`):** zazálohujte samotné rootové prostředí (moduly, jejich data a
  konfigurace) celé, nebo podstrom, který si vyberete ze stromu souborů, přičemž každý soubor se obnoví
  k původnímu vlastníkovi a kontextu SELinux, takže root dál funguje. Pokročilé, jen to, co zvolíte.
- **Plánování + automatizace:** opakující se úlohy **zálohy nebo obnovy** cílící na jednu
  aplikaci, sadu nebo všechny aplikace, pro jednoho či více uživatelů Androidu (včetně pracovního profilu), s prořezáváním keep-N, plus volitelná automatická
  záloha při instalaci/aktualizaci a seznam vyloučených aplikací.
- **Zdroj instalace:** obnovené aplikace ve výchozím nastavení hlásí jako zdroj instalace
  Play Store (přepínatelné), pokročilá volitelná možnost také zfalšuje iniciující balíček a zdroj.
- **Připojení jako systémová aplikace:** připojte nainstalovanou aplikaci, nebo obnovte zálohovanou,
  jako systémovou, aniž byste se dotkli skutečného oddílu `/system` (bezsystémový overlay podmodul,
  s ohledem na NoMount), s návrhem a kontrolou, aby byla skryta pomocí HMA-OSS a SUSFS.
- **Na pozadí:** zálohování/obnova běží odpojeně a přežijí zavření WebUI, s oznámeními
  o začátku/dokončení.
- **Migrace:** importuje existující zálohy Neo-Backup a Android-DataBackup, včetně těch
  zašifrovaných heslem.

## AI agenti

Magnus Backup je postaven tak, aby byl vstřícný k asistentům a agentům AI, nejen k lidem.
Engine mluví JSON (každé sloveso `helper.sh` vrací jediný objekt JSON), kód, dokumentace
a struktura souborů jsou uspořádány pro strojové čtení a příspěvky s pomocí AI se posuzují
a přijímají jako kterékoli jiné. Agent může spravovat **každou** akci modulu bezhlavě přes
stejné API, které používá WebUI, úplnou řídicí plochu najdete v
**[docs/AI-AGENTS.md](docs/AI-AGENTS.md)** a chcete-li přispět, v
[CONTRIBUTING.md](CONTRIBUTING.md#ai-contributors-welcome).

## Instalace

1. Stáhněte nejnovější `MAGNUS-BACKUP-vX.Y.zip` z [Vydání](https://github.com/Satyam8873/MAGNUS-BACKUP/releases).
2. Nainstalujte jej ve správci KernelSU / APatch / Magisk, použitelný okamžitě, restart není potřeba.
3. Otevřete **WebUI** modulu, abyste nakonfigurovali a spouštěli zálohy. A je to.

**Edice.** Každé vydání se dodává jako šest zipů. `universal-full`, každá architektura a každá binárka zabudovaná (včetně `rclone` pro cloudové poskytovatele a `restic` pro snímky), plně offline, nikdy se nic nestahuje, jakékoli zařízení, největší. `universal-lite`, každá architektura bez dvou největších binárek (`rclone`, `restic`), nejmenší, stále zvládá lokální zálohy, SSH/SFTP a `rsync` bez jakéhokoli stahování a při prvním použití cloudového cíle (`rclone`) nebo režimu snímků (`restic`) nabídne jednorázové stažení onoho malého doplňku pro danou architekturu (ověřeného přes SHA-256) a uloží jej do mezipaměti, takže poté fungují i tyto funkce. `<abi>-full` (`arm64-v8a`, `armeabi-v7a`, `x86`, `x86_64`), jediná architektura se všemi binárkami zabudovanými, menší než `universal-full`. Znáte svou architekturu -> zvolte `<abi>-full`, chcete nejmenší a nevadí vám jednorázové stažení pro cloud nebo snímky -> `universal-lite`, chcete vše zabudované bez jakéhokoli stahování (offline / obnova) -> edici full. Viz [Vydání](https://github.com/Satyam8873/MAGNUS-BACKUP/releases).

Jste tu noví? [Uživatelská příručka](docs/USER-GUIDE.md) vás provede od instalace až po obnovu.

## Bezpečnost

Magnus Backup běží jako root a pracuje s daty vašich aplikací a volitelně s vašimi přihlašovacími údaji a šifrovacími heslovými frázemi, záloha může obsahovat citlivá data, proto ji chraňte heslovou frází a uchovávejte na místě, kterému důvěřujete. Přihlašovací údaje jsou uloženy šifrovaně v klidu, nikdy v otevřeném textu, a šifrování není nikdy vázáno na hardware zařízení, takže to, co chrání šifrovanou zálohu, je heslová fráze. Zranitelnost nahlaste podle [SECURITY.md](SECURITY.md).

## Sestavení

Modul tvoří shell + WebUI plus statické binárky pro každou ABI (`tar`, `zstd`, `lz4`,
`rclone`, `rsync`, ssh, `restic`) sestavené pro `armeabi-v7a`, `arm64-v8a`, `x86`,
`x86_64`. Viz [CONTRIBUTING.md](CONTRIBUTING.md) a pracovní postupy CI.

## Přenositelnost

Vaše zálohy **nejsou uzamčené v tomto modulu**. Vše používá standardní formáty
(`tar`, `gzip`, `zstd`, `age`, `zip`, `restic`), které se otevřou ve Windows, macOS i
Linuxu běžnými nástroji nebo správci souborů. Každá šifrovaná záloha je dodávána s
poznámkou **RECOVERY** obsahující přesné příkazy pro dešifrování a rozbalení na počítači.

## Přírůstkové aktualizace (VDLU)

Magnus Backup obsahuje **[VDLiveUpdate](https://github.com/VD171/VDLiveUpdate) (VDLU)** engine (vestavěný v `vdlu/`): modul se aktualizuje tak, že stahuje jen
soubory, které se změnily (obsahově adresované bloby + podepsaný `manifest.json`), místo opětovného stažení
celého `.zip`. **Zpevněný** profil: podpis ed25519 je povinný a downgrady jsou blokovány, úplný `.zip`
zůstává platný jako záloha.

- **Pouze LIVE** (bez restartu): aktualizace se použijí při příštím startu přes `service.sh`, na pozadí, bez efektu, když není dostupný žádný feed.
- **Stav** v `/data/adb/vdbackup/vdlu/`, mimo modul, takže přežije přeflashování.
- **WebUI:** panel **Aktualizace** s toastem průběhu a zrušením, automatická aktualizace je volitelná (opt-in).

## Dokumentace

- **[Wiki](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/cs-Home)**: dokumentace k procházení online.
- **[Uživatelská příručka](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/cs-USER-GUIDE)**: od začátku do konce, od instalace po obnovu.
- **[AI agenti](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/cs-AI-AGENTS)**: řiďte každou akci bezhlavě přes JSON API.
- **[Architektura](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/cs-ARCHITECTURE)** a **[Struktura souborů](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/cs-FILE-STRUCTURE)**: jak to funguje.
- **[Přibalené binárky](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/cs-BINARIES)**: původ a SHA-256 každé předkompilované binárky, pro úplný audit.
- **[Obnovení](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/cs-RECOVERY)**: otevřete a dešifrujte zálohu na počítači, bez modulu.
- **[Přispívání](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/cs-CONTRIBUTING)** a **[Bezpečnost](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/cs-SECURITY)**.
- **[Seznam změn](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/cs-CHANGELOG)** a **[Kodex chování](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/cs-CODE_OF_CONDUCT)**.

<!-- /vd-docs -->

## Viz také

- **[COPG-VD](https://github.com/VD171/COPG-VD)**: globální falšování otisku zařízení a Play Integrity, pro celé zařízení s rozsahem pro jednotlivé aplikace a s WebUI.
- **[VDdropbear](https://github.com/VD171/VD-dropbear)**: samostatný rootovaný SSH démon (Dropbear).
- **[VDGoogle](https://github.com/VD171/VD-Google)**: tvoje služby Google (RCS, Wallet, atestace Play Integrity), čtené v zařízení bez internetu.
- **[VDInstaller](https://github.com/VD171/VD-Installer)**: bezproblémový rootový instalátor pro sideload jednotlivých, dávkových a rozdělených APK, s přepínačem ověřování Play Protect a falšováním zdroje instalace.
- **[VDInfos](https://github.com/VD171/VD-Infos)**: ladicí nástroj metod zařízení, který čte každou položku všemi metodami, jež ji umí přečíst, a porovnává je vedle sebe.
- **[VDLiveUpdate](https://github.com/VD171/VDLiveUpdate)**: přírůstkový engine pro samoaktualizaci bez flashování, vložený do modulů KernelSU, APatch a Magisk.
- **[VDModules](https://github.com/VD171/VD-Modules)**: domov a katalog ekosystému Androidu od VD171.
- **[@VictorGabriel7Dev/build.prop](https://github.com/VictorGabriel7Dev/build.prop)**: datová sada otisků `build.prop` z Pixelu (fork od [@T3SL4](https://github.com/0x11DFE)).
- **[@VictorGabriel7Dev/mtproto-store](https://github.com/VictorGabriel7Dev/mtproto-store)**: použijte Telegram jako úložiště objektů z drobného Go CLI.

## Kontakty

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

## Licence

[GNU AGPL-3.0-or-later](LICENSE). Síťový copyleft: pokud provozujete upravenou verzi,
i jako službu, musíte nabídnout její zdrojový kód.

## Ochranné známky

Magnus Backup je nezávislý, neoficiální projekt. Není spojen se společností Google LLC ani s žádným jiným dodavatelem, není jí podporován ani sponzorován. "Google Drive", "Android" a související názvy a loga jsou ochranné známky příslušných vlastníků. Magnus Backup běží na vašem zařízení a nahrává pouze do cílů, které nastavíte.

## Tagy

`android` `backup` `restore` `app-data` `migration` `neo-backup` `databackup` `kernelsu` `apatch` `magisk` `webui` `root` `tar` `zstd` `restic` `rclone` `age` `encryption` `ssaid` `appops` `on-device` `agpl` `ai-friendly` `telegram` `rcs` `vdbackup`

---

📣 **Připojte se ke kanálu pro aktualizace:** @Priv8_VD https://t.me/Priv8_VD
