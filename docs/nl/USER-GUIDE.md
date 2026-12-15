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

> **Languages:** [English](../USER-GUIDE.md) · [العربية](../ar/USER-GUIDE.md) · [Čeština](../cs/USER-GUIDE.md) · [Deutsch](../de/USER-GUIDE.md) · [Español](../es/USER-GUIDE.md) · [فارسی](../fa/USER-GUIDE.md) · [Français](../fr/USER-GUIDE.md) · [हिन्दी](../hi/USER-GUIDE.md) · [Bahasa Indonesia](../id/USER-GUIDE.md) · [Italiano](../it/USER-GUIDE.md) · [日本語](../ja/USER-GUIDE.md) · [한국어](../ko/USER-GUIDE.md) · Nederlands · [Polski](../pl/USER-GUIDE.md) · [Português](../pt/USER-GUIDE.md) · [Русский](../ru/USER-GUIDE.md) · [Svenska](../sv/USER-GUIDE.md) · [ไทย](../th/USER-GUIDE.md) · [Türkçe](../tr/USER-GUIDE.md) · [Українська](../uk/USER-GUIDE.md) · [Tiếng Việt](../vi/USER-GUIDE.md) · [中文](../zh/USER-GUIDE.md)

---

# Magnus Backup-gebruikershandleiding

Een complete, vriendelijke rondleiding door Magnus Backup, van het installeren van de module tot
het maken van je eerste backup, het herstellen ervan, het naar de cloud sturen, het inplannen
en het jaren later openen op een pc. Als je eerder Swift Backup, Neo-Backup of
Android-DataBackup hebt gebruikt, zal dit vertrouwd aanvoelen, alleen gebeurt alles op één
plek, met niets om te "toestaan".

## Inhoudsopgave

- [1. Wat Magnus Backup is](#1-wat-vdbackup-is)
- [2. Vereisten](#2-vereisten)
- [3. Installeren en eerste keer draaien](#3-installeren-en-eerste-keer-draaien)
- [4. De WebUI-rondleiding](#4-de-webui-rondleiding)
- [5. Een backup maken](#5-een-backup-maken)
  - [5.1 Kiezen wat je back-upt](#51-kiezen-wat-je-back-upt)
  - [5.2 Backup-modi: Full, Snapshot, Mirror](#52-backup-modi-full-snapshot-mirror)
  - [5.3 Compressie](#53-compressie)
  - [5.4 Versleuteling](#54-versleuteling)
  - [5.5 Verify en dry-run](#55-verify-en-dry-run)
  - [5.6 Speciale back-ups (berichten, belgeschiedenis, Wi-Fi, Bluetooth, agenda, achtergrond, DNS, systeeminstellingen)](#56-speciale-back-ups-berichten-belgeschiedenis-wi-fi-bluetooth-agenda-achtergrond-dns-systeeminstellingen)
  - [5.7 Zelfstandige back-ups van mappen en bestanden](#57-zelfstandige-back-ups-van-mappen-en-bestanden)
  - [5.8 Systeembestanden (/data/adb)](#58-systeembestanden-dataadb)
- [6. Een backup herstellen](#6-een-backup-herstellen)
- [7. Bestemmingen: lokaal en op afstand](#7-bestemmingen-lokaal-en-op-afstand)
  - [7.1 Je instellingen back-uppen](#71-je-instellingen-back-uppen)
- [8. Inplannen en retentie](#8-inplannen-en-retentie)
- [9. Inmigreren: Neo-Backup en Android-DataBackup importeren](#9-inmigreren-neo-backup-en-android-databackup-importeren)
- [10. SSAID (apparaat-ANDROID_ID)](#10-ssaid-apparaat-android_id)
- [11. Overdraagbaarheid: backups openen op een pc](#11-overdraagbaarheid-backups-openen-op-een-pc)
- [12. Magnus Backup aansturen vanuit een AI-assistent](#12-vdbackup-aansturen-vanuit-een-ai-assistent)
- [13. Problemen oplossen en FAQ](#13-problemen-oplossen-en-faq)
- [14. Verwijderen](#14-verwijderen)

---

## 1. Wat Magnus Backup is

Magnus Backup is een root-module met een ingebouwde WebUI die je apps en hun gegevens back-upt en
herstelt. Het is ontworpen als de open, root-native opvolger van Swift Backup, Neo-Backup en
Android-DataBackup: het beoogt de vereniging te doen van wat die tools doen, op één enkele
plek, en het kan zelfs je bestaande Neo-Backup- en Android-DataBackup-backups importeren,
zodat je kunt overstappen zonder iets te verliezen.

Het belangrijkste verschil met een gewone backup-app: Magnus Backup draait **volledig vanuit de
WebUI van je root-beheerder**, en de module is al root. Er is geen begeleidingsapp te
installeren voor de kernfuncties, geen "su verlenen"-prompt om goed te keuren en niets om in
te schakelen. Je opent de WebUI, kiest wat je back-upt en voert het uit.

Alles wat Magnus Backup produceert gebruikt **standaardformaten** (tar, gzip, zstd, age, zip,
restic), zodat je backups nooit vastzitten aan de module en nooit gebonden zijn aan jouw
specifieke apparaat. Zie [sectie 11](#11-overdraagbaarheid-backups-openen-op-een-pc).

## Schermafbeeldingen

| Start | Apps | Planning |
|:---:|:---:|:---:|
| ![Start](../screenshots/nl/home-dark.png) | ![Apps](../screenshots/nl/apps-dark.png) | ![Planning](../screenshots/nl/schedule-dark.png) |
| **Bestemmingen** | **Instellingen** | **Activiteitenlogboek** |
| ![Bestemmingen](../screenshots/nl/destinations-dark.png) | ![Instellingen](../screenshots/nl/settings-dark.png) | ![Activiteitenlogboek](../screenshots/nl/activitylog-dark.png) |

## 2. Vereisten

- **Een geroot Android-apparaat** beheerd door **KernelSU**, **APatch** of **Magisk**.
  Magnus Backup wordt als module geïnstalleerd vanuit die beheerder.
- Voldoende vrije opslag voor je backups (lokale backups bevinden zich onder de
  statusmap van de module, zie [sectie 3](#3-installeren-en-eerste-keer-draaien)).
- Niets anders. De module bundelt alle binaries die het nodig heeft (tar, zstd, lz4, rclone,
  rsync, ssh, restic), zodat **lokale backup en restore volledig offline werken**. Alleen
  cloudbestemmingen praten met het netwerk.

Enkele fijnmazige extra's (AppOps, SSAID, een paar bevoorrechte systeemonderdelen) steunen op
het Android-framework, de module behandelt deze intern, met een pure-shell-fallback, en ze
degraderen gracieus wanneer ze op jouw apparaat niet beschikbaar zijn.

## 3. Installeren en eerste keer draaien

1. Download de nieuwste `MAGNUS-BACKUP-vX.Y.zip`-release.
2. Flash in je KernelSU-/APatch-/Magisk-beheerder de module-zip zoals elke andere module.
3. Het is onmiddellijk bruikbaar, **geen herstart nodig**. (Een herstart is alleen ooit
   relevant bij het herstellen van SSAID, zie [sectie 10](#10-ssaid-apparaat-android_id).)
4. Open de **WebUI** van de module vanuit de beheerder. Dat is de volledige interface.

**Welke editie je downloadt.** Elke release wordt geleverd als meerdere flashbare zip-edities,
zodat je alleen downloadt wat je nodig hebt. Kies er een:

- **`MAGNUS-BACKUP-<ver>-universal-full.zip`**: elke CPU-architectuur en elke binary ingebouwd,
  inclusief `rclone` (cloudproviders: Google Drive, S3 en 70+ andere rclone-backends) en
  `restic` (gededupliceerde snapshots). Volledig offline, er wordt nooit iets gedownload.
  Werkt op elk apparaat. Grootste download.
- **`MAGNUS-BACKUP-<ver>-universal-lite.zip`**: elke architectuur, maar **zonder** de twee
  grootste binaries (`rclone` en `restic`). Kleinste download, doet nog steeds lokale,
  SSH/SFTP- en rsync-backups zonder download, met overdraagbare `age`-versleuteling. De eerste
  keer dat je een cloud-bestemming (`rclone`) of snapshot-modus (`restic`) gebruikt, biedt de
  WebUI aan die kleine architectuurspecifieke add-on eenmalig te downloaden (geverifieerd met
  SHA-256) en te cachen, daarna werken die functies ook.
- **`MAGNUS-BACKUP-<ver>-<abi>-full.zip`** (een van `arm64-v8a`, `armeabi-v7a`, `x86`,
  `x86_64`), één enkele architectuur met elke binary ingebouwd (dezelfde functies als
  `universal-full` maar alleen voor de architectuur van jouw apparaat, dus kleiner dan
  `universal-full`).

Als je de architectuur van je apparaat kent en alles ingebouwd wilt, kies dan de bijpassende
**`<abi>-full`** (de meeste telefoons zijn **`arm64-v8a`**). Als je de kleinste download wilt
en een eenmalige, met SHA-256 geverifieerde download bij het eerste gebruik van cloudproviders
(`rclone`) of snapshots (`restic`) geen bezwaar vindt, kies dan **`universal-lite`**. Als je
alles ingebouwd wilt zonder downloads (offline / herstel) en niet zeker bent van de
architectuur, kies dan een **full**-editie. Bij installatie houdt de module alleen
de architectuur van jouw apparaat over, ongeacht de editie die je flasht.

Bij de eerste keer draaien zet de module een standaardconfiguratie neer (alleen als er nog
geen bestaat), zodat je instellingen behouden blijven over module-updates heen.

**Waar de status leeft.** Magnus Backups werkgegevens, je configuratie, geplande taken, opgeslagen
bestemmingen, versleutelde inloggegevens, logboeken en auditspoor, en het staging-gebied -
bevinden zich onder:

```
/data/adb/vdbackup/
```

**Waar backups leven.** De backups zelf worden geschreven naar gebruikerszichtbare,
inloggegevens-versleutelde opslag (zodat ze pas leesbaar zijn nadat je het apparaat hebt
ontgrendeld, en ze het verwijderen van de module overleven), één map per Android-gebruiker:

```
/sdcard/VDBackup/            (= /data/media/<user>/VDBackup)
```

Houd dit om twee redenen in gedachten: backups nemen ruimte in onder `/sdcard/VDBackup`, en
`/data/adb/vdbackup/logs/` is waar je kijkt als er iets misgaat.

## 4. De WebUI-rondleiding

De WebUI is georganiseerd in enkele tabbladen:

- **Home**: een startoverzicht dat aantallen van je backups toont (apps, backups, mappen en geplande taken) en een opslagbalk voor hoeveel ruimte je backups gebruiken ten opzichte van de vrije ruimte, met statusbadges, kopiëren naar klembord van hashes en paden, en een actie **Controleren op updates**.
- **Apps**: de lijst met geïnstalleerde apps (gebruiker en systeem), elk getoond met zijn
  echte naam, zijn pakketnaam en zijn pictogram (pictogrammen laden lui en worden gecachet,
  zodat de lijst responsief blijft). De knop op een rij back-upt de app, op de rij tikken opent
  de backup-geschiedenis van die app, waar je elke eerdere backup kunt herstellen. Je kunt de lijst
  filteren op **backup-status**, niet geback-upt, geback-upt, of bijgewerkt sinds de laatste backup, en
  elke rij draagt een klein badge voor zijn status, zodat de apps die nog een backup nodig hebben, of een
  verse na een update, gemakkelijk te vinden zijn.
- **Back-ups**: de backups die je al hebt, elk toont de app-naam op één regel en het pakket op
  de volgende. Tik op een backup om de volledige details te zien (versie, datum, grootte,
  opgenomen items, machtigingstellingen en het apparaat waar het vandaan kwam). Hier herstel je
  ook, voer je een restore-test uit, verwijder je een backup of importeer je backups uit
  Neo-Backup of Android-DataBackup.
- **Bestemmingen**: beheer waar backups naartoe gaan: lokale opslag plus eventuele
  remote-bestemmingen die je toevoegt (zie [sectie 7](#7-bestemmingen-lokaal-en-op-afstand)). Je
  kunt een bestemming hier testen voordat je erop vertrouwt.
- **Instellingen**: een licht/donker-themaschakelaar, een accentkleurkiezer (presets, een aangepaste
  kleur, of resetten) en een taalkiezer (de interface wordt rechts-naar-links weergegeven voor
  Arabisch en Perzisch), een interfaceschaal-schuifregelaar die je sleept om de hele interface
  (header, inhoud en onderste navigatie samen) te herschalen van 85% tot 120% (100% is de standaard), voor schermen met
  verschillende pixeldichtheden, standaardwaarden voor
  nieuwe taken (standaardcompressie, verify aan/uit, standaardversleuteling), het netwerkbeleid
  voor cloudoverdrachten (zie [sectie 7](#7-bestemmingen-lokaal-en-op-afstand)), automatische back-up en de lijst met uitgesloten
  apps, de installatiebron-optie, de
  versleutelingssleutel en het inplannen. Aan/uit-instellingen gebruiken schakelaars in Android-stijl.
- **Over**: versie, links, de zusterprojecten (Zie ook), het auditmanifest van de gebundelde binaries, en een actie **Controleren op updates** die meldt of er een nieuwere versie is gepubliceerd (met de bijbehorende release-notes). Elke update installeer je via je root-manager, net zoals je de module hebt geflasht.

De app controleert ook zelf op een nieuwere versie telkens als je hem opent (hooguit eens per uur) en toont de updatebanner alleen als er een is, blijft stil als up-to-date of offline.

Bevestigingen en meldingen gebruiken in-app-dialogen (niet de oude systeem-pop-ups), en een
herstel of import vraagt je te erkennen dat het de huidige app-gegevens overschrijft voordat
het doorgaat.

Backups en herstelbewerkingen draaien **losgekoppeld** als een root-achtergrondproces. Je kunt
de WebUI sluiten, of zelfs de root-beheerder sluiten, en de operatie gaat door. Wanneer je
terugkomt, haakt de WebUI opnieuw aan en toont live voortgang met een gelokaliseerd faselabel.
Voor een lopende taak toont de voortgangskaart ook de live overdrachtssnelheid en de geschatte
resterende tijd, plus een itemteller (bijvoorbeeld "12 van 40") met de naam van het huidige item.
Op ROM's die shell-meldingen doorgeven krijg je ook een Android-melding wanneer een taak start
en eindigt, hoe dan ook is de in-app-voortgangskaart de betrouwbare indicator.

## 5. Een backup maken

De basisstroom: open **Apps**, kies een app, selecteer wat je wilt opnemen, kies een modus,
stel compressie en (optioneel) versleuteling in, voer dan uit. De voortgang verschijnt live en
een melding vertelt je wanneer het klaar is.

Terwijl een backup of herstel loopt, heeft de voortgangskaart een knop **Annuleren**. Een backup annuleren stopt hem en verwijdert elke gedeeltelijke kopie die al was begonnen, zodat er niets half geschreven achterblijft. Een herstel annuleren stopt het ook, maar de app kan gedeeltelijk hersteld achterblijven, dus Magnus Backup waarschuwt je eerst, voer het herstel opnieuw uit om het af te maken.

In het back-updialoogvenster kun je ook de **bestemming** voor deze back-up kiezen, lokale opslag of een toegevoegde cloud-/externe bestemming, zonder eerst de standaardbestemming in Instellingen te wijzigen.

Magnus Backup voert tijdens een backup twee automatische beveiligingen uit, beide standaard aan in Instellingen. **"Pauzeren om af te koelen wanneer het apparaat heet wordt"** laat een lange taak op adem komen en wacht tot het apparaat is afgekoeld als het echt heet is, zodat een grote backup de telefoon nooit oververhit, alleen het tempo verandert, nooit de getrouwheid. **"Vrije ruimte controleren vóór een batchback-up"** schat in wat een back-up van meerdere apps nodig heeft en stopt aan het begin, in plaats van halverwege, als de opslag het niet zou kunnen bevatten.

### 5.1 Kiezen wat je back-upt

Voor elke app kun je elke combinatie van deze items opnemen:

| Item | Wat het is |
|------|-----------|
| **APK** | De geïnstalleerde app zelf (basis-APK + eventuele split-APK's). |
| **data** | De privégegevens van de app (`/data/data`). Dit zijn de gebruikelijke "app-gegevens". |
| **device-protected data** | Direct-boot-/apparaatbeschermde opslag (`/data/user_de`). Sommige apps bewaren hier instellingen. |
| **external** | De externe gegevens van de app onder `Android/data`. |
| **OBB** | De OBB-uitbreidingsbestanden van de app (`Android/obb`), gebruikt door sommige games. |
| **media** | De media van de app onder `Android/media`. |

Een goede standaard voor "back-up deze app volledig" is om ze allemaal op te nemen. Als je
alleen de gegevens wilt (bijvoorbeeld om een game-save te verplaatsen), kun je het APK en de
grote OBB-/media-items uitvinken.

Magnus Backup behoudt ook de dingen die een herstel getrouw maken: SELinux-contexten,
uid/gid-eigendom, bestandsmodi, uitgebreide attributen (xattr) en capabilities.

### 5.2 Backup-modi: Full, Snapshot, Mirror

Magnus Backup biedt drie modi. De WebUI selecteert **Volledig** vooraf, wat voor de meeste mensen de
juiste keuze is.

- **Volledig**: een complete, op zichzelf staande, overdraagbare backup geschreven als `tar.zst`
  (of je gekozen compressie). Elke keer dat je het draait levert een alleenstaande backup op
  die je overal naartoe kunt kopiëren en op een pc kunt openen. Het best voor: een schone,
  overdraagbare snapshot van een app die je kunt archiveren en verplaatsen. Dit is de standaard
  en de meest overdraagbare optie.
- **Momentopname**: incrementeel en geversioneerd, ondersteund door `restic`. Elke keer dat je het
  draait voegt een nieuwe moment-in-tijd-snapshot toe aan een repository, slaat alleen op wat
  veranderd is en dedupliceert over snapshots heen. Het best voor: een lopende geschiedenis van
  een app bijhouden zonder bij elke keer de volle grootte te betalen.
- **Spiegel**: een 1:1-synchronisatie van de live-gegevens naar de bestemming, ondersteund door
  `rclone`/`rsync`. Het houdt de bestemming identiek aan wat er op dit moment op het apparaat
  staat (gewijzigde bestanden worden gekopieerd, verwijderde bestanden worden op de bestemming
  verwijderd). Het best voor: een snelle, altijd actuele kopie, bijvoorbeeld naar een
  cloud-remote. Merk op dat het APK ook in een mirror gecomprimeerd wordt opgeslagen, nooit ruw.

### 5.3 Compressie

Je kunt de compressie voor een Full-backup kiezen:

- **geen**: geen compressie (snelst, grootst).
- **lz4**: zeer snel, lichte compressie.
- **zstd**: de standaard, een sterke balans tussen snelheid en verhouding. Je kunt ook een
  niveau kiezen (bijvoorbeeld een hoger niveau voor een kleiner bestand).
- **gzip**: de **"compatibiliteitsmodus"**. gzip opent met ingebouwde tools op praktisch elke
  computer en in de meeste bestandsbeheerders, zonder iets extra's te installeren. Kies dit
  wanneer je er het meest om geeft het archief overal te kunnen openen.

Als je niet kiest, gebruikt Magnus Backup zijn geconfigureerde standaard (zstd op een verstandig
niveau).

### 5.4 Versleuteling

Versleuteling is **optioneel** en overdraagbaar. Magnus Backup versleutelt met **age** met behulp
van een wachtwoordzin (scrypt), die specifiek is gekozen voor overdraagbaarheid: elk standaard
`age`-gereedschap op elk besturingssysteem kan je backup ontsleutelen met alleen de
wachtwoordzin. Versleuteling is **nooit** gebonden aan de hardwaresleutels van je apparaat,
zodat een versleutelde backup op een ander apparaat herstelt en op een pc opent. (Een
compatibele AES-256-zip-modus is ook beschikbaar voor versleutelde archieven die je met een
dubbelklik en een wachtwoord wilt openen.)

Wanneer een backup is versleuteld, wordt ook zijn **metadata verzegeld**, de machtigingen,
het app-label, de bestandsgroottes en de bestandslijst zijn allemaal versleuteld, zodat iemand
die alleen de bestanden in handen krijgt (een cloudkopie, een verwijderde SD-kaart) er niets
uit leert. De WebUI vermeldt je versleutelde backups nog steeds meteen, omdat een kleine
listing-stub versleuteld wordt bewaard met een sleutel die alleen op dit apparaat bestaat, en een
backup die naar een ander apparaat is verplaatst blijft daar vermeldbaar zodra je de
wachtwoordzin invoert. Alleen de pakketnaam van de app blijft zichtbaar in de mapnaam, zodat de
backups draagbaar en makkelijk te beheren blijven.

Om versleuteling te gebruiken, genereer je de versleutelingssleutel eenmaal (Instellingen),
schakel je vervolgens versleuteling in voor je taak en stel je een wachtwoordzin in. De
wachtwoordzin is wat de backup beschermt, kies er dus een sterke, er is geen hardwaresleutel
en geen herstelachterdeur.

**De APK-regel (belangrijk):**

- Het **APK wordt altijd gecomprimeerd opgeslagen**, nooit ruw, om ruimte te besparen.
- Het **APK wordt standaard niet versleuteld**, omdat het APK van een app openbare inhoud is.
- APK-versleuteling en gegevensversleuteling zijn **onafhankelijke schakelaars**. Het
  inschakelen van gegevensversleuteling versleutelt het APK **niet**. Als je specifiek wilt dat
  het APK ook versleuteld wordt, schakel dan de APK-versleutelingsschakelaar expliciet in.

### 5.5 Verify en dry-run

Twee veiligheidsopties helpen je een backup te vertrouwen voordat je erop vertrouwt:

- **Verify**: na het schrijven re-hasht Magnus Backup elk archief en controleert het tegen het
  manifest. Dit staat **standaard aan voor Full**-backups. Als een bestand niet overeenkomt,
  mislukt de taak met een duidelijke fout in plaats van je met een stilzwijgend beschadigde
  backup achter te laten.
- **Dry-run**: plant de taak en rapporteert de groottes die het zou produceren **zonder iets
  te schrijven**. Gebruik het om ruimte in te schatten of je itemselectie te controleren
  voordat je het echte ding draait.

Wanneer een backup naar een **cloud**-bestemming gaat, voegt Magnus Backup twee extra beveiligingen
toe. Het voert een afsluitende **checksum-verified**-stap uit die de geüploade kopie opnieuw
vergelijkt met het origineel op de remote, en laat de taak mislukken (in plaats van een
beschadigde kopie in de cloud achter te laten) als ze niet overeenkomen. En voor een Full-upload
controleert het de **vrije ruimte** van de remote en stopt het vroegtijdig met een duidelijke
**"not enough space"**-fout als de backup niet zou passen, in plaats van de remote te vullen en
halverwege te mislukken. (De ruimtecontrole geldt voor Full-uploads, Mirror is een delta-sync en
is vrijgesteld.)

### 5.6 Speciale back-ups (berichten, belgeschiedenis, Wi-Fi, Bluetooth, agenda, achtergrond, DNS, systeeminstellingen)

Onder de app-lijsten op het **Back-ups**-tabblad dekken **Speciale back-ups** systeembrede
gegevens die niet aan één enkele app gebonden zijn. Kies de categorieën en back-up ze, ze worden
gearchiveerd met hetzelfde behoud van SELinux/xattr en optionele versleuteling als app-backups.
De categorieën zijn:

| Categorie | Wat het is |
|-----------|-----------|
| **Berichten (SMS/MMS)** | Je tekstberichten. |
| **RCS-chat (Google Messages)** | Je RCS-chats uit Google Messages, als ruwe kopie (wordt op hetzelfde apparaat teruggezet) plus een leesbare export. |
| **Contacten en belgeschiedenis** | Je contacten en belgeschiedenis. |
| **Wi-Fi-netwerken** | Je opgeslagen Wi-Fi-netwerken. |
| **Bluetooth** | Je Bluetooth-koppelingen. |
| **Agenda** | De agenda-provider (app en gegevens). Er wordt ook een **overdraagbare `calendar.json`** geschreven, zodat je afspraken zonder de module op een pc leesbaar zijn. |
| **Achtergrond** | Je start- en vergrendelscherm-achtergrond plus `wallpaper_info.xml`, opgeslagen als de ruwe afbeelding. |
| **DNS** | Je private DNS-modus en -server. |
| **Systeeminstellingen** | Een volledige dump van de system-, global- en secure-instellingen van het apparaat. |

Voor berichten, belgeschiedenis en contacten wordt ook een **overdraagbare kopie** (te openen
JSON) geschreven, zodat je een apparaatoverschrijdende kopie hebt die je zonder de module op een
pc kunt lezen.

**Systeeminstellingen is opt-in en overschrijft bij herstel je apparaatinstellingen.** Net als
SSAID (zie [sectie 10](#10-ssaid-apparaat-android_id)) is de categorie **Systeeminstellingen** de gevoeligste: het
herstellen ervan overschrijft je apparaatbrede instellingen, dus het staat uit tenzij je het
bewust selecteert, vraagt je eerst om erkenning en wordt naar het activiteitenlogboek geschreven.

Het herstellen van een speciale back-up overschrijft live systeemgegevens en vereist een
herstart, dus het is afgeschermd achter een prominente erkenning en is betrouwbaar op hetzelfde
apparaat en dezelfde ROM. Herstelbewerkingen zijn **idempotent**: de ruwe categorieën
(berichten, contacten, Wi-Fi, Bluetooth, agenda) worden hersteld door de gegevens te
**vervangen** in plaats van samen te voegen, zodat dezelfde backup tweemaal herstellen nooit
duplicaten maakt, en DNS en systeeminstellingen worden eenvoudigweg opnieuw toegepast.

### 5.7 Zelfstandige back-ups van mappen en bestanden

Soms wil je een gewone map of een gewoon bestand back-uppen dat geen app is, een cameramap,
een documentenmap, een enkele database. Magnus Backup kan **elk absoluut pad** op gedeelde opslag of
onder `/data` back-uppen, met hetzelfde overdraagbare formaat als een app-backup: een
`tar.zst`-archief plus een `manifest.json`, SHA-256-verzegeld, met een RECOVERY-notitie wanneer
je het versleutelt. Deze pad-back-ups worden apart bewaard, onder een `.paths`-map in je
backups-map.

- **Kies een pad en back-up het.** De bron moet een absoluut pad zijn onder een van de toegestane
  locaties (`/storage/emulated`, `/data/media`, `/sdcard`, `/data`). Paden die met `..` naar
  buiten proberen te klimmen worden geweigerd.
- **Herstellen schrijft terug naar de oorspronkelijke locatie**, dus, zoals elk herstel, is het
  destructief en vraagt het je om **bevestiging** voordat het iets overschrijft.
- Net als app-backups draaien pad-back-ups en -herstelbewerkingen **losgekoppeld** met live
  voortgang, gebruiken ze de door jou gekozen compressie en kunnen ze met een wachtwoordzin
  worden versleuteld.

### 5.8 Systeembestanden (`/data/adb`)

`/data/adb` is waar je root-manager de geïnstalleerde modules, hun gegevens en hun configuratie
bewaart, de root-omgeving zelf. Magnus Backup kan hiervan een back-up maken, geheel of gedeeltelijk,
zodat je je root-setup kunt meenemen over een wipe of een ROM-wissel heen.

- **Totaal of selectief.** Maak een back-up van heel `/data/adb`, of open de bestandsboom en kies
  precies de mappen en bestanden die je wilt, een half aangevinkte map bevat alleen de kinderen die
  je hebt aangevinkt.
- **Alles blijft in jouw handen.** De boom is neutraal, niets is vooraf geselecteerd of verborgen,
  behalve de eigen werkbestanden van Magnus Backup, die anders gewoon zichzelf zouden back-uppen.
  Compressie en versleuteling zijn dezelfde draagbare opties als bij elke andere back-up.
- **Herstellen houdt root werkend.** Elk bestand wordt teruggeschreven met zijn oorspronkelijke
  eigenaar, groep, modus en SELinux-context, één bestand per keer, over de levende boom (nooit een
  totale wipe), zodat de verschillende contexten onder `/data/adb` behouden blijven en je
  root-manager nog steeds opstart.
- **Geavanceerd.** Dit raakt de root-omgeving rechtstreeks. Herstellen is destructief en vraagt je
  om te bevestigen, een selectief herstel schrijft alleen de paden terug die je hebt gekozen. Voordat
  het iets overschrijft, maakt Magnus Backup een rollback-momentopname van precies de paden die het zal
  aanraken, bewaard buiten `/data/adb`, zodat het herstel ongedaan kan worden gemaakt, en als die
  momentopname niet gemaakt kan worden stopt het herstel in plaats van onherstelbaar te overschrijven.

## 6. Een backup herstellen

Open het **Back-ups**-tabblad, kies de backup die je wilt en start het herstel. Omdat herstel
een destructieve actie is, vraagt Magnus Backup je eerst om **bevestiging**, en het legt de actie
vast in een lokaal auditlogboek.

Een herstel is **getrouw**: Magnus Backup wist de huidige staat van de app en pakt de backup uit,
zodat de app wordt teruggezet naar de **exacte staat** die in die backup is vastgelegd
(inclusief eigendom, modi, SELinux-contexten en xattr). Het is geen samenvoeging, het is een
echt herstel naar het moment in de tijd van de backup. Omdat een herstel als root draait,
controleert Magnus Backup ook elk archief voordat het iets uitpakt en weigert het een gemanipuleerd
archief dat buiten zijn doel probeert te schrijven, zodat een aangepaste backup nooit de rest
van je systeem kan overschrijven.

Nuttige herstelopties:

- **Restore-test**: pakt de backup uit naar een tijdelijk staging-gebied en verifieert het
  **zonder de live-app aan te raken**. Dit is de veilige manier om te bevestigen dat een backup
  intact en herstelbaar is voordat je iets overschrijft. Als de test mislukt, krijg je een
  duidelijke fout en blijft je geïnstalleerde app onaangeraakt.
- **Gedeeltelijk herstel**: herstel alleen enkele van de items die geback-upt zijn.
  Bijvoorbeeld alleen de app-gegevens herstellen zonder het APK opnieuw te installeren, of de
  save-bestanden herstellen zonder de grote OBB/media. Kies de gewenste items op het
  herstelscherm.
- Voor **Momentopname**- en **Spiegel**-backups haalt het herstel respectievelijk uit de
  geversioneerde repository of de gespiegelde kopie.
- **Installatiebron**: standaard meldt een herstelde app de **Play Store** als zijn
  installatiebron (in plaats van er sideloaded uit te zien), wat de meeste apps en app-controles
  verwachten. Je kunt dit globaal uitschakelen in Instellingen of per herstel, en wanneer het uit
  staat wordt de oorspronkelijke installatiebron behouden. Een geavanceerde, optionele
  **"vervals de initiërende bron"**-schakelaar gaat verder en laat ook het initiërende pakket en
  de pakketbron van de app Play-geïnstalleerd lijken, het bewerkt de systeempakketdatabase (eerst
  geback-upt) en wordt na een herstart van kracht.
- **Als system-app herstellen**: vink voor een app die een system-app was **Als system-app herstellen** aan
  op het herstelscherm. In plaats van hem op `/data` te installeren, koppelt Magnus Backup de geback-upte APK (en
  zijn splits) aan onder `/system`, zodat het systeem hem bij de **volgende herstart** als een echte
  system-app herkent, en zijn gegevens dan worden toegepast. Eén herstart is nodig, en de gegevens van een
  versleutelde back-up worden daarna met de hand hersteld. Zoals bij elke als systeem aangekoppelde app,
  overweeg hem met **HMA-OSS** te verbergen en zijn aankoppelpad met **SUSFS**.

**Herstel in batch.** Het **Back-ups**-tabblad heeft een **Selecteren**-modus, net zoals het Apps-tabblad
die heeft voor back-up in batch. Zet **Selecteren** aan, vink met de selectievakjes de backups aan die je
wilt, en herstel ze allemaal tegelijk. Eén optiedialoog dekt de hele selectie, de bevestiging van
overschrijven, de restore-test en de keuze voor de installatiebron gelden voor elke backup die je koos -
en ze worden de een na de ander hersteld.

**Een backup verwijderen.** Open de details van een backup (of de geschiedenis van een app) en
gebruik **Verwijderen**, je wordt om bevestiging gevraagd en de verwijdering wordt naar het
activiteitenlogboek geschreven. Je kunt ook begrenzen hoeveel backups per app bewaard blijven
(retentie), zodat oude automatisch worden gesnoeid.

**Een geïnstalleerde app als system-app aankoppelen.** Vanuit de backup-geschiedenis van een app
stageert **Als systeem aankoppelen** de APK('s) van de app in een Magnus Backup-overlay-submodule,
zodat de root-beheerder hem vanuit `/system/app` (of `/system/priv-app`) serveert, de echte
`/system`-partitie wordt nooit aangeraakt. Een bevoorrechte app krijgt ook automatisch zijn privapp-permissions-allowlist weggeschreven, zodat zijn bevoorrechte permissies worden verleend op ROM's die ze afdwingen. Met **NoMount** op KernelSU wordt het live toegepast;
anders wordt het na een herstart toegepast. Dit hangt nooit af van of NoMount geïnstalleerd is. De lijst
**Aangekoppelde system-apps** op het **Back-ups**-tabblad toont elke app die op deze manier is aangekoppeld,
laat je er een **ontkoppelen**, en controleert of elke daadwerkelijk in HMA-OSS verborgen is. Na een
aankoppeling stelt Magnus Backup voor om de app met **HMA-OSS** en zijn aankoppelpad met **SUSFS** te verbergen,
zodat een system-app die je hebt toegevoegd geen root onthult.

**De installatiebron van een geïnstalleerde app instellen of wissen.** Vanuit de
backup-geschiedenis van een app opent **Installatiebron** een dialoogvenster dat toont wat het
systeem momenteel registreert als de installateur van de app, en waarschuwt het je als de app een
verrader is: een system-app die nog steeds een store-installer draagt, wat geen enkele echte
system-app heeft. Je kunt de bron **wissen** (zodat hij op een echte system-app lijkt) of **op de
Play Store instellen** (zodat hij store-geïnstalleerd lijkt). De pakketdatabase wordt eerst
geback-upt en de wijziging wordt na een herstart van kracht. De bron wissen is de natuurlijke
vervolgstap op het aankoppelen van een app als system-app.

## 7. Bestemmingen: lokaal en op afstand

Standaard worden backups geschreven naar **lokale** opslag onder de statusmap van de module.
Je kunt ook remote-bestemmingen toevoegen in het **Bestemmingen**-tabblad. Voor een lokale bestemming
opent **Bladeren** een mapkiezer zodat je een submap kunt kiezen in plaats van het pad te typen. De kiezer
toont een snelkoppeling naar elk opslagvolume, zodat je een backup kunt maken naar de interne opslag of
naar een verwisselbare **SD-kaart of USB-station**, bestemmingen die niet versleuteld zouden blijven in rust
(systeempaden zoals `/data/adb`) worden geweigerd. Voor een **remote** bestemming (een cloud- of rclone-remote) is het optionele
**path**-veld een submap op de remote om back-ups in te bewaren, bijvoorbeeld `Backups/Phone`, in plaats
van de root. Laat het leeg om de root te gebruiken. Elke app krijgt daarin nog steeds zijn eigen map.

Remote-transport wordt afgehandeld door de gebundelde tools:

- **rclone**: de hub voor een enorm scala aan remotes: **SFTP, SMB, WebDAV, FTP, S3, Google
  Drive** en 70+ meer diensten.
- **rsync** en de **ssh/scp/sftp**-suite, voor delta-sync en gewone SSH-doelen.
- **restic**: versleutelde, gededupliceerde **Momentopname**-repositories (lokaal of op afstand).
- **Telegram**: je eigen Telegram-account als onbeperkte offsite-opslag. Kies de bestemming **Telegram**, log één keer in (telefoon -> code -> tweefactorwachtwoord als je dat hebt), en back-ups worden naar een privékanaal geüpload. **Herstellen uit Telegram** op het tabblad Backups haalt een back-up terug naar dit apparaat, waar hij als elke lokale back-up wordt teruggezet. Terugzetten op **hetzelfde apparaat** is het betrouwbare geval (de sessie blijft op dat apparaat).

**Een cloud-remote aanmaken (geen SSH nodig).** Kies in het Bestemmingen-tabblad het
**rclone**-bestemmingstype en gebruik **Cloud-remote toevoegen**. Je kunt **elke rclone-backend**
verbinden: de keuzelijst biedt de populaire (**Google Drive, Dropbox, OneDrive, Box, pCloud,
Mega, Backblaze B2, S3, SFTP, WebDAV, FTP, SMB**) plus een optie **Aangepast (geavanceerd)** waar
je elk ander backendtype en de bijbehorende `key=value`-parameters typt. Vul de velden in
(host/gebruiker/wachtwoord, of de S3-sleutels, bijvoorbeeld) en sla op. Voor providers die je met
een browser laten aanmelden (Google Drive, Dropbox, OneDrive, Box, pCloud) gebruik je de knop
**Autoriseren in browser**: die meldt je aan via de eigen browser van de telefoon en legt de
token automatisch vast, dus **er is geen pc nodig** (een token handmatig plakken werkt nog steeds
als fallback). De remote verschijnt dan in de remote-lijst van de bestemming. Wachtwoorden worden
versluierd opgeslagen, nooit in klare tekst. Je kunt je remotes vanaf dezelfde plek opsommen en
verwijderen.

Twee regels houden remote-gebruik veilig:

- **Inloggegevens worden versleuteld opgeslagen** in rust in de statusmap van de module, nooit
  in klare tekst.
- **Valideer voordat je het gebruikt.** Gebruik de bestemmingstest in het Bestemmingen-tabblad
  om te bevestigen dat een bestemming werkt voordat je er een echte backup op richt.

**Netwerkbeleid (wifi versus mobiele data).** In Instellingen laat "Cloudoverdrachten via" je
beperken welke verbinding cloudoverdrachten mogen gebruiken: **Wi-Fi en mobiele data** (de
standaard), **Alleen Wi-Fi** of **Alleen mobiele data**. Wanneer je het beperkt, controleert
elke cloudoverdracht, handmatig of gepland, upload of herstel, eerst de actieve verbinding en
weigert op de verkeerde te draaien, zodat een alleen-wifi-beleid nooit mobiele data verbruikt.
Lokale backups worden nooit beïnvloed.

**Houd een lokale kopie, of ga alleen-op-afstand.** Wanneer een backup naar een externe bestemming gaat die Magnus Backup zelf kan opsommen en terughalen (Telegram of een rclone-remote), is die **standaard alleen-op-afstand**: de backup wordt geüpload en er blijft niets op dit apparaat staan, wat ruimte bespaart en geen lokaal spoor achterlaat. Zet **"Een lokale kopie bewaren wanneer een back-up naar een bestemming gaat"** aan in Instellingen om de kopie ook op het apparaat te houden voor een onmiddellijk lokaal herstel. Hoe dan ook kun je een externe backup terugkrijgen met **Herstellen van cloud-remote** op het tabblad Backups, dat je externe backups opsomt en de door jou gekozen backup terughaalt.

**Google Drive.** Je hebt twee manieren om Google Drive te bereiken:

1. **Via rclone**: voeg Drive toe als een rclone-remote zoals elke andere bestemming, zonder
   extra app en **zonder Google Cloud-account**. Draai op een willekeurige computer eenmaal
   `rclone authorize "drive"`, log in op je Google-account in de browser en plak de token die
   het afdrukt in het tokenveld van de Drive-remote.
2. **Via de optionele begeleider**: een piepkleine, opt-in-begeleidingsapp die de
   Google-aanmelding en de Drive-upload afhandelt. Het wordt **alleen geïnstalleerd wanneer je
   expliciet de Google Drive-begeleidingsbestemming kiest**, nooit standaard, en het wordt
   verwijderd wanneer je het uitschakelt. Het eenmalige Google-toestemmingsscherm is de enige
   stap die buiten de WebUI gebeurt. Wanneer de begeleider is geïnstalleerd, herinnert Magnus Backup
   je eraan hem **altijd te verbergen met [HMA-OSS](https://github.com/frknkrc44/HMA-OSS)** zodat zijn aanwezigheid geen root of een
   ontgrendelde bootloader verraadt, en het biedt aan hem voor je aan de [HMA-OSS](https://github.com/frknkrc44/HMA-OSS)-lijst toe te voegen. Magnus Backup herinnert je er ook aan, wanneer je lokale back-ups hebt, om de back-upmap (/sdcard/VDBackup) om dezelfde reden met SUSFS te verbergen.

### 7.1 Je instellingen back-uppen

Je Magnus Backup-configuratie zelf, de bestemmingen, planningen, voorinstellingen en opgeslagen inloggegevens, kan naar één bestand worden geschreven en naar een ander apparaat worden meegenomen of na een schone installatie worden hersteld. In **Instellingen**, onder **Instellingen back-up**:

- **Instellingen exporteren** schrijft een versleuteld bestand naar `VDBackup/.export`. Het vraagt altijd om een wachtwoordzin, omdat het bestand je externe wachtwoorden bevat.
- **Instellingen importeren** leest zo'n bestand terug en voegt het samen met dit apparaat, zonder iets te verwijderen wat er al is.
- **Opgeslagen inloggegevens wissen** verwijdert de opgeslagen externe wachtwoorden en de versleutelingssleutel van het apparaat in één stap, je bestemmingen, planningen en back-ups blijven op hun plaats.

## 8. Inplannen en retentie

Magnus Backup kan backups, en herstelbewerkingen, automatisch volgens een schema uitvoeren. In de
planner definieer je een taak met:

- een **doel**: een enkele app, een set apps, of **alle apps** (minus de uitgesloten-apps-lijst)
  - en de te gebruiken items/modus,
- de **gebruikers om te back-uppen**: op een apparaat met meer dan één gebruiker kies je specifieke
  gebruikers of **Alle gebruikers** (wat ook een later toegevoegde gebruiker dekt, zoals een werkprofiel),
  en de taak draait dan één back-up per gebruiker,
- een **actie**: **Back-up maken** (de standaard) of **Nieuwste herstellen**, die de meest recente backup van
  elke doel-app herstelt,
- een bestemming,
- een **cron-achtig schema**: elk uur, dagelijks of wekelijks, op een tijd die je kiest (HH:MM),
- een **retentie**-instelling: **bewaar N** meest recente backups voor die taak, oudere worden
  automatisch gesnoeid,
- optionele **uitvoeringsvoorwaarden**: alleen op **Wi-Fi**, alleen tijdens **opladen**, alleen
  op of boven een **minimum accuniveau**, en alleen op gekozen **weekdagen**.

Geplande taken worden geactiveerd door een boot-tijd-heartbeat in de module: wanneer een taak
verschuldigd is draait het, legt zijn laatste-looptijd vast zodat het niet twee keer afgaat, en
past retentie toe om oude backups te snoeien. Omdat alles als root op de achtergrond draait,
hebben geplande backups niet nodig dat de WebUI open is.

**Uitvoeringsvoorwaarden (gates).** Een geplande taak kan voorwaarden dragen waaraan voldaan moet
zijn voordat hij draait: alleen Wi-Fi, alleen opladen, een minimum accuniveau en specifieke
weekdagen. Wanneer een taak verschuldigd is maar aan een voorwaarde niet is voldaan, wordt hij
**overgeslagen en bij de volgende controle opnieuw geprobeerd**: zijn schema rukt niet op, zodat
hij draait zodra de voorwaarde is vervuld. Een ingebouwde thermische veiligheidscontrole slaat een
geplande taak ook over terwijl het apparaat te heet is. Elke dergelijke overslag wordt
vastgelegd in het activiteitenlogboek.

**Gepland herstel overschrijft bij elke run.** Een **Nieuwste herstellen**-taak herstelt bij elke keer dat
hij afgaat opnieuw de meest recente backup van elke doel-app, en herstel is destructief: bij elke run
**overschrijft het de huidige gegevens van de app** met de meest recente backup. Dit is bewust en
opt-in, kies het alleen wanneer je de doelen op hun meest recente backup wilt houden.

**Automatische back-up bij installatie/update.** In Instellingen kun je **automatische back-up**
inschakelen: dezelfde achtergrond-heartbeat merkt apps op die nieuw geïnstalleerd of bijgewerkt
zijn en back-upt ze voor je (met keep-N-retentie). De eerste keer draaien registreert alleen wat
er geïnstalleerd is, zodat het inschakelen nooit je hele apparaat in één keer back-upt.

**Uitgesloten apps (blocklist).** Ook in Instellingen kun je apps uitsluiten waarvan je nooit
wilt dat ze automatisch of volgens een schema geback-upt worden, je kunt er meerdere tegelijk
toevoegen (multiselectie), en uitgesloten apps worden door beide overgeslagen.

**Back-upvoorinstellingen.** Ook in Instellingen kun je benoemde voorinstellingen opslaan, sets van op te nemen items, zoals alleen APK of APK + OBB, en er een kiezen in het back-updialoog om de itemkeuzes in één keer te vullen.

**Back-upitems per app.** Ook in Instellingen kun je precies kiezen welke items elke app back-upt in bulk-, automatische en geplande back-ups, bijvoorbeeld alleen APK, of APK + OBB. Bij een losse handmatige back-up kun je nog steeds kiezen, uitgaand van de set van de app. Apps die je hier niet instelt, back-uppen alles.

**App-tags.** Tik op een app in Instellingen (Items en tags per app) om deze vrije labels te geven, bijvoorbeeld games of work. Je labels verschijnen dan als tik-om-te-schakelen chips boven de app-lijst: tik er een of meer aan om de apps te tonen die een ervan dragen, en back-up de hele groep in één keer. Je kunt het ook openen via het tabblad Apps: tik op een app en dan op Items en tags.

**Activiteitenlogboek.** Het Schema-tabblad heeft een knop **Activiteitenlogboek bekijken** die
een volledig scherm (direct) opent met het lokale auditspoor, backups, herstelbewerkingen,
verwijderingen, geplande en automatische runs, en snoeiingen, nieuwste eerst. Een actie
**Logboek exporteren** slaat een logbestand (onder de backupmap) op dat je aan een feedback- of
bugrapport kunt toevoegen.

## 9. Inmigreren: Neo-Backup en Android-DataBackup importeren

Als je van Neo-Backup of Android-DataBackup komt, hoef je niet opnieuw te beginnen. Vanuit het
**Back-ups**-tabblad kun je je bestaande backups **importeren**:

1. Wijs Magnus Backup naar je bestaande Neo-Backup- of Android-DataBackup-backuplocatie (import-scan
   somt op wat het daar vindt).
2. Kies welke backups je wilt importeren.
3. Start de import. Zoals andere langdurige operaties draait het losgekoppeld met live voortgang.

**Wachtwoordversleutelde Neo-Backup-backups worden ondersteund.** De AES-256-versleutelde
backups van Neo-Backup kunnen worden geïmporteerd, je wordt **om het wachtwoord gevraagd**
wanneer het nodig is, en het wachtwoord wordt alleen gebruikt om te ontsleutelen, nooit
opgeslagen in de opdrachtregel.

## 10. SSAID (apparaat-ANDROID_ID)

SSAID is de per-app-`ANDROID_ID`, een identificatie op apparaatniveau die sommige apps lezen.
Magnus Backup kan er een back-up van maken en het herstellen, maar dit is het gevoeligste wat het
aanraakt, dus het wordt met extra zorg behandeld:

- **Het is OPTIONEEL en standaard UIT.** Magnus Backup zal **nooit** SSAID vastleggen of herstellen
  tenzij je het expliciet inschakelt voor die taak. De WebUI toont een duidelijk gemarkeerde,
  gemarkeerde "Optioneel"-kennisgeving overal waar SSAID verschijnt (backup, restore en import),
  en het blijft uit totdat je je ervoor aanmeldt.
- **Het wordt bij herstel pas na een herstart toegepast.** De Android-instellingenprovider
  cachet deze waarden, zodat een hersteld SSAID pas van kracht wordt nadat je het apparaat
  herstart.
- **De vorige waarde wordt altijd eerst geback-upt.** Voordat een SSAID wordt overschreven,
  kopieert Magnus Backup de live `settings_ssaid.xml` byte-voor-byte naar een backup met tijdstempel
  (die nooit automatisch wordt verwijderd). Als die veiligheidskopie niet kan worden gemaakt,
  gebeurt het overschrijven niet. Om terug te rollen, herstel je dat opgeslagen bestand en
  herstart je.

**Aanbeveling:** laat SSAID uit tenzij je specifiek weet dat je het nodig hebt (bijvoorbeeld
een bepaalde app die zich aan de apparaat-ID koppelt en die je bewust migreert). Voor gewone
app- en gegevensbackups heb je het niet nodig.

## 11. Overdraagbaarheid: backups openen op een pc

Je backups zitten **niet vast aan deze module** en zijn **nooit hardwaregebonden**. Alles
gebruikt standaardformaten, zodat je een backup op Windows, macOS of Linux kunt openen zonder
Magnus Backup geïnstalleerd.

Een Full-backupmap bevat een `manifest.json` (de bron van waarheid die elk bestand, de
app-versie en de oorspronkelijke eigenaar/context beschrijft), de APK's als `*.apk.zst` en de
gegevensarchieven als `<item>.tar.zst` (of `.tar.gz` / `.tar.lz4`), optioneel met een
achterliggende `.age` wanneer versleuteld.

Om er een op een pc te openen, kort gezegd:

- **Ontsleutelen** (alleen als het bestand eindigt op `.age`) met het standaard `age`-gereedschap
  en je wachtwoordzin of sleutelbestand.
- **Decomprimeren en uitpakken**: `.tar.zst` met `zstd` dan `tar`, `.tar.gz` met `tar` direct;
  `.tar.lz4` via `zstd --format=lz4`. Een APK is gewoon een zstd-gecomprimeerd APK, dus het
  decomprimeren van `base.apk.zst` geeft je een normaal installeerbaar `base.apk`.

Elke versleutelde backup wordt geleverd met een **RECOVERY**-notitie die de exacte
kopieer-plak-commando's voor Windows, macOS en Linux bevat. Zie
[`../module/etc/RECOVERY.md`](RECOVERY.md) voor de volledige, stap-voor-stap-kit.

Merk op dat SELinux-contexten, uid/gid en modi binnen de tar worden opgeslagen en alleen
correct opnieuw worden toegepast wanneer je op Android herstelt, op een pc krijg je nog steeds
al je bestanden, alleen zonder dat het Android-specifieke eigendom wordt afgedwongen.

## 12. Magnus Backup aansturen vanuit een AI-assistent

Magnus Backup is gebouwd om vriendelijk te zijn voor AI-assistenten en -agenten, niet alleen voor
mensen. De WebUI is slechts één client van een kleine JSON-API, een agent kan **elke** actie
van de module headless beheren via diezelfde API (elk commando geeft een enkel JSON-object
terug, langdurige operaties draaien losgekoppeld en je polt hun voortgang, en dezelfde
veiligheidsrails gelden, SSAID blijft opt-in, muterende acties blijven bevestigd en
geaudit).

Als je wilt dat een assistent je backups en herstelbewerkingen voor je uitvoert, wijs hem dan
naar [`AI-AGENTS.md`](AI-AGENTS.md), dat het volledige besturingsoppervlak documenteert: het
commandocontract, elk verb met zijn argumenten en retourwaarde, en de veiligheidsregels die
een agent moet respecteren.

## 13. Problemen oplossen en FAQ

**Waar zijn de logboeken?** Onder de module-statusmap, `/data/adb/vdbackup/logs/`. Live
voortgang voor een lopende operatie staat in `progress-<opid>.json`, en het **auditspoor** van
muterende acties (restore, delete, import, SSAID-wijzigingen) staat in `audit.jsonl`.

**Een backup/restore lijkt vast te zitten of ik heb de WebUI gesloten.** Operaties draaien
losgekoppeld, dus het sluiten van de WebUI stopt ze niet. Heropen de WebUI en het haakt
opnieuw aan bij elke lopende operatie en toont de huidige voortgang.

**Ik kreeg een `ERR_...`-bericht.** Fouten worden gemeld met een duidelijke code. Een paar
veelvoorkomende:
- `ERR_VERIFY`, een geschreven archief kwam niet overeen met zijn manifest-hash (de
  verificatie ving een slechte backup op). Draai de backup opnieuw.
- `ERR_RESTORE_TEST`, een restore-test is mislukt, de backup pakte niet schoon uit/verifieerde
  niet schoon en je live-app bleef onaangeraakt.
- `ERR_UNSAFE_ARCHIVE`, een archief werd geweigerd omdat het buiten zijn doelmap probeerde te
  schrijven (absolute of `..`-paden). Dit beschermt je tegen een gemanipuleerde backup, er werd
  niets geschreven.
- `ERR_QUOTA`, een cloud-remote had niet genoeg vrije ruimte voor een Full-upload, de backup
  werd gestopt voordat er iets werd geüpload.

**Mijn remote-bestemming mislukt.** Gebruik de bestemmings-**test** in het Bestemmingen-tabblad
om inloggegevens en connectiviteit te valideren. Onthoud dat alleen cloudbestemmingen het
netwerk nodig hebben, lokale backup/restore is volledig offline.

**Belt iets hiervan naar huis of downloadt het tijdens runtime?** Nee. Alle binaries zijn tijdens
de build-tijd in de module gebundeld, niets wordt tijdens runtime naar het apparaat gehaald.
Alleen cloudbestemmingen (rclone/restic/ssh) praten met het netwerk, en alleen wanneer je ze
gebruikt.

**Herstelt mijn backup op een andere telefoon?** Ja, backups zijn overdraagbaar en niet
gebonden aan apparaathardware. (SSAID is de enige apparaatspecifieke uitzondering, en het is
opt-in en wordt bij herstart toegepast, zie [sectie 10](#10-ssaid-apparaat-android_id).)

**Mijn versleutelde backup wil niet openen, ik ben de wachtwoordzin kwijt.** Er is door het
ontwerp geen herstelachterdeur, de wachtwoordzin is wat de backup beschermt. Bewaar hem veilig.

## 14. Verwijderen

Verwijder Magnus Backup zoals elke andere module via je KernelSU- / APatch- / Magisk-manager. Verwijderen **behoudt je opzet** en wist alleen tijdelijke status, dus later opnieuw installeren pakt je configuratie, bestemmingen en planningen weer op. Het behoudt je back-ups onder `/sdcard/VDBackup` (standaardformaten, op een pc te openen zonder de module), je configuratie onder `/data/adb/vdbackup`, en je opgeslagen inloggegevens, de rclone.conf en de age-sleutel onder credential-versleutelde `/data/misc_ce/0/vdbackup` (vergrendeld tot de eerste ontgrendeling). Om een hiervan ook te verwijderen, verwijder die map na het verwijderen handmatig.

<!-- doc-footer -->

---

> _Deze documentatie is gegenereerd met Claude (Anthropic) en wordt onderhouden door VD171. Correcties en verbeteringen zijn welkom, zie [CONTRIBUTING.md](CONTRIBUTING.md)._
