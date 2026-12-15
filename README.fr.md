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
  <b>Sauvegarde et restauration complètes des applis et des données en root, pilotées entièrement depuis une WebUI.</b><br>
  Module KernelSU / APatch / Magisk. Aucune invite "accorder su", aucun basculement de <code>sucompat</code>.
</p>

<p align="center">
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/releases">Releases</a> ·
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/fr-Home">Wiki</a> ·
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/fr-USER-GUIDE">Guide de l'utilisateur</a> ·
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/fr-AI-AGENTS">Agents d'IA</a> ·
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/fr-ARCHITECTURE">Architecture</a> ·
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/fr-BINARIES">Binaires inclus</a> ·
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/fr-CHANGELOG">Journal des modifications</a> ·
  <a href="https://xdaforums.com/t/VD-Backup.4807267/">XDA thread</a>
</p>

> **Languages:** [English](README.md) · [العربية](README.ar.md) · [Čeština](README.cs.md) · [Deutsch](README.de.md) · [Español](README.es.md) · [فارسی](README.fa.md) · Français · [हिन्दी](README.hi.md) · [Bahasa Indonesia](README.id.md) · [Italiano](README.it.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Nederlands](README.nl.md) · [Polski](README.pl.md) · [Português](README.pt.md) · [Русский](README.ru.md) · [Svenska](README.sv.md) · [ไทย](README.th.md) · [Türkçe](README.tr.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · [中文](README.zh.md)

| Home | Apps | Schedule |
|:---:|:---:|:---:|
| <img src="docs/screenshots/fr/home-dark.png" alt="Home" width="100%"> | <img src="docs/screenshots/fr/apps-dark.png" alt="Apps" width="100%"> | <img src="docs/screenshots/fr/schedule-dark.png" alt="Schedule" width="100%"> |
| **Destinations** | **Paramètres** | **Journal d'activité** |
| <img src="docs/screenshots/fr/destinations-dark.png" alt="Destinations" width="100%"> | <img src="docs/screenshots/fr/settings-dark.png" alt="Settings" width="100%"> | <img src="docs/screenshots/fr/activitylog-dark.png" alt="Activity log" width="100%"> |

---

## Pourquoi

Magnus Backup est un **module WebUI** root qui sauvegarde et restaure vos applis et leurs
données **sans appli compagnon pour les fonctions principales**: parce que le module est
déjà root, il n'y a rien à "autoriser". Il vise à couvrir tout ce que font les applis de
sauvegarde populaires, au même endroit, avec une WebUI épurée.

Il se veut le **successeur** ouvert et root-natif de **Swift Backup, Neo-Backup et
Android-DataBackup** : l'union de ce qu'ils font, sous AGPLv3, et il peut même
importer les sauvegardes existantes de Neo-Backup et d'Android-DataBackup pour que vous puissiez migrer.

## Fonctionnalités

- **Applis :** APK (base + splits), données de l'appli (`/data/data`), données protégées par l'appareil
  (`/data/user_de`), données externes (`Android/data`), OBB, médias.
- **Données système/spéciales :** permissions, AppOps et (en option) SSAID, là où le root l'autorise.
- **Modes de sauvegarde :** **Complète** (`tar.zst` portable), **Instantané** (incrémental +
  versionné, via `restic`) et **Miroir** (synchronisation 1:1, via `rclone`/`rsync`).
- **Préservation fidèle :** contextes SELinux, uid/gid, modes, xattr et capabilities.
- **Compression :** aucune / lz4 / zstd / gzip (gzip = "mode compatibilité", s'ouvre partout).
- **Chiffrement :** optionnel et portable (`age` + phrase secrète, ou zip AES-256), jamais
  lié au matériel de l'appareil, de sorte qu'une sauvegarde se restaure sur un autre appareil ou s'ouvre sur un PC.
  Une sauvegarde chiffrée scelle aussi ses métadonnées (permissions, nom de l'app, liste des fichiers), donc les
  fichiers seuls ne révèlent rien, tandis que la WebUI la liste toujours instantanément.
- **Destinations :** local, SFTP, SCP, SMB, WebDAV, FTP, S3 et plus de 70 (`rclone`),
  ainsi que les dépôts `rsync` et `restic`. Google Drive en option via un petit compagnon opt-in.
- **Telegram :** sauvegardez vers un canal Telegram privé comme stockage cloud illimité via MTProto, restauration et suppression aussi depuis la WebUI.
- **Intégrité :** chaque archive est vérifiée par rapport au manifeste, dry-run et
  restore-test vous permettent de contrôler une sauvegarde sans rien toucher.
- **Restauration sélective et par lot :** restaurez n'importe quel sous-ensemble des éléments d'une sauvegarde,
  ou sélectionnez plusieurs sauvegardes et restaurez-les toutes en une fois, supprimez des sauvegardes et
  conservez un journal d'activité/d'audit de chaque action destructrice.
- **Sauvegardes spéciales :** messages (SMS/MMS/RCS), contacts et journal d'appels, Wi-Fi et Bluetooth,
  avec une exportation JSON portable optionnelle que vous pouvez ouvrir sur un PC.
- **Fichiers système (`/data/adb`) :** sauvegardez l'environnement root lui-même (les modules, leurs
  données et configs) tout ou un sous-arbre que vous choisissez dans une arborescence de fichiers, chaque
  fichier étant restauré avec son propriétaire et son contexte SELinux d'origine pour que root continue de
  fonctionner. Avancé, seulement ce que vous choisissez.
- **Planification + automatisation :** tâches récurrentes de **sauvegarde ou de restauration** ciblant une
  seule appli, un ensemble, ou toutes les applis, pour un ou plusieurs utilisateurs Android (un profil professionnel inclus), avec élagage keep-N, plus une sauvegarde automatique opt-in à
  l'installation/mise à jour et une liste d'applis exclues.
- **Source d'installation :** les applis restaurées indiquent le Play Store comme source
  d'installation par défaut (désactivable), une option avancée opt-in forge également le paquet et la source à l'origine de l'installation.
- **Montage d'appli système :** montez une appli installée, ou restaurez-en une sauvegardée, en tant
  qu'appli système sans toucher à la vraie partition `/system` (sous-module d'overlay sans système,
  compatible NoMount), avec une suggestion et une vérification pour la masquer avec HMA-OSS et SUSFS.
- **En arrière-plan :** backup/restore s'exécutent détachés et survivent à la fermeture de la WebUI, avec
  des notifications de début/fin.
- **Migrer vers ici :** importe les sauvegardes existantes de Neo-Backup et d'Android-DataBackup,
  y compris celles protégées par mot de passe.

## Agents d'IA

Magnus Backup est conçu pour accueillir les assistants et agents d'IA, pas seulement les personnes.
Le engine parle JSON (chaque verbe de `helper.sh` renvoie un seul objet JSON), le
code, la documentation et la structure des fichiers sont agencés pour la lecture par machine, et
les contributions assistées par IA sont examinées et acceptées comme toute autre. Un agent peut administrer
**chaque** action du module sans interface via la même API que celle qu'utilise la WebUI -
voir **[docs/AI-AGENTS.md](docs/AI-AGENTS.md)** pour la surface de contrôle complète, et
[CONTRIBUTING.md](CONTRIBUTING.md#ai-contributors-welcome) pour contribuer.

## Installation

1. Téléchargez le `MAGNUS-BACKUP-vX.Y.zip` le plus récent depuis [Versions](https://github.com/Satyam8873/MAGNUS-BACKUP/releases).
2. Installez-le dans le gestionnaire KernelSU / APatch / Magisk, utilisable immédiatement, sans redémarrage.
3. Ouvrez la **WebUI** du module pour configurer et lancer les sauvegardes. C'est tout.

**Éditions.** Chaque release est livrée en six zips. `universal-full`, toutes les architectures et tous les binaires intégrés (dont `rclone` pour les fournisseurs cloud et `restic` pour les instantanés), entièrement hors ligne, rien n'est jamais téléchargé, n'importe quel appareil, le plus gros. `universal-lite`, toutes les architectures sans les deux plus gros binaires (`rclone`, `restic`), le plus petit, gère toujours les sauvegardes locales, SSH/SFTP et `rsync` sans aucun téléchargement, et la première fois que vous utilisez une destination cloud (`rclone`) ou le mode instantané (`restic`), il propose de télécharger une seule fois ce petit module complémentaire propre à l'architecture (vérifié par SHA-256) et le met en cache, de sorte que ces fonctions marchent aussi. `<abi>-full` (`arm64-v8a`, `armeabi-v7a`, `x86`, `x86_64`), une seule architecture avec tous les binaires intégrés, plus petit que `universal-full`. Vous connaissez votre architecture -> choisissez `<abi>-full`, vous voulez le plus petit et un téléchargement unique pour le cloud ou les instantanés ne vous dérange pas -> `universal-lite`, vous voulez tout intégré sans aucun téléchargement (hors ligne / récupération) -> une édition full. Voir [Versions](https://github.com/Satyam8873/MAGNUS-BACKUP/releases).

Nouveau ici ? Le [Guide de l'utilisateur](docs/USER-GUIDE.md) vous accompagne de l'installation à la restauration.

## Sécurité

Magnus Backup s'exécute en root et manipule les données de vos applications et, en option, vos identifiants et phrases de passe de chiffrement, une sauvegarde peut contenir des données sensibles, alors protégez-la avec une phrase de passe et conservez-la dans un endroit de confiance. Les identifiants sont stockés chiffrés au repos, jamais en clair, et le chiffrement n'est jamais lié au matériel de l'appareil, de sorte que la phrase de passe est ce qui protège une sauvegarde chiffrée. Signalez une vulnérabilité conformément à [SECURITY.md](SECURITY.md).

## Build

Le module, c'est du shell + WebUI plus des binaires statiques par ABI (`tar`, `zstd`, `lz4`,
`rclone`, `rsync`, ssh, `restic`) compilés pour `armeabi-v7a`, `arm64-v8a`, `x86`,
`x86_64`. Voir [CONTRIBUTING.md](CONTRIBUTING.md) et les workflows de CI.

## Portabilité

Vos sauvegardes **ne sont pas enfermées dans ce module**. Tout utilise des formats standard
(`tar`, `gzip`, `zstd`, `age`, `zip`, `restic`) qui s'ouvrent sous Windows, macOS et
Linux avec des outils courants ou des gestionnaires de fichiers. Chaque sauvegarde chiffrée est livrée avec une
note **RECOVERY** contenant les commandes exactes pour déchiffrer et extraire sur un PC.

## Mises à jour incrémentielles (VDLU)

Magnus Backup embarque l'engine **[VDLiveUpdate](https://github.com/VD171/VDLiveUpdate) (VDLU)** (intégré dans `vdlu/`): le module se met à jour en ne récupérant que les
fichiers qui ont changé (blobs adressés par contenu + un `manifest.json` signé), au lieu de retélécharger tout
le `.zip`. Profil **durci**: la signature ed25519 est obligatoire et les rétrogradations sont bloquées, le
`.zip` complet reste valide comme solution de repli.

- **LIVE uniquement** (sans redémarrage): les mises à jour s'appliquent au prochain démarrage via `service.sh`, en arrière-plan, sans effet quand aucun feed n'est accessible.
- **État** dans `/data/adb/vdbackup/vdlu/`, hors du module, pour survivre à un reflash.
- **WebUI:** un panneau **Mises à jour** avec un toast de progression et une annulation, la mise à jour automatique est en option.

## Documentation

- **[Wiki](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/fr-Home)**: la documentation, consultable en ligne.
- **[Guide de l'utilisateur](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/fr-USER-GUIDE)**: de bout en bout, de l'installation à la restauration.
- **[Agents d'IA](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/fr-AI-AGENTS)**: pilotez chaque action sans interface via l'API JSON.
- **[Architecture](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/fr-ARCHITECTURE)** et **[Structure des fichiers](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/fr-FILE-STRUCTURE)**: comment ça marche.
- **[Binaires inclus](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/fr-BINARIES)**: provenance et SHA-256 de chaque binaire précompilé, pour un audit complet.
- **[Récupération](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/fr-RECOVERY)**: ouvrir et déchiffrer une sauvegarde sur un PC, sans le module.
- **[Comment contribuer](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/fr-CONTRIBUTING)** et **[Sécurité](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/fr-SECURITY)**.
- **[Journal des modifications](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/fr-CHANGELOG)** et **[Code de conduite](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/fr-CODE_OF_CONDUCT)**.

<!-- /vd-docs -->

## Voir aussi

- **[COPG-VD](https://github.com/VD171/COPG-VD)**: usurpation globale de l'empreinte de l'appareil et de Play Integrity, pour tout l'appareil avec une portée par application et une WebUI.
- **[VDdropbear](https://github.com/VD171/VD-dropbear)**: un démon SSH autonome en root (Dropbear).
- **[VDGoogle](https://github.com/VD171/VD-Google)**: vos services Google (RCS, Wallet, attestations Play Integrity), lus sur votre appareil sans internet.
- **[VDInstaller](https://github.com/VD171/VD-Installer)**: un installateur root par sideload sans friction pour les APK uniques, par lots et scindés, avec un commutateur pour le vérificateur Play Protect et l'usurpation de la source d'installation.
- **[VDInfos](https://github.com/VD171/VD-Infos)**: un débogueur de méthodes pour l'appareil qui lit chaque élément via toutes les méthodes capables de le lire et les compare côte à côte.
- **[VDLiveUpdate](https://github.com/VD171/VDLiveUpdate)**: un moteur d'auto-mise à jour incrémentale et sans flash, intégré aux modules KernelSU, APatch et Magisk.
- **[VDModules](https://github.com/VD171/VD-Modules)**: le foyer et le catalogue de l'écosystème Android de VD171.
- **[@VictorGabriel7Dev/build.prop](https://github.com/VictorGabriel7Dev/build.prop)**: un jeu de données d'empreintes `build.prop` de Pixel (fork de [@T3SL4](https://github.com/0x11DFE)).
- **[@VictorGabriel7Dev/mtproto-store](https://github.com/VictorGabriel7Dev/mtproto-store)**: utilisez Telegram comme stockage d'objets depuis un petit CLI Go.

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

## Licence

[GNU AGPL-3.0-or-later](LICENSE). Copyleft réseau : si vous exécutez une version modifiée,
même en tant que service, vous devez en proposer le code source.

## Marques

Magnus Backup est un projet indépendant et non officiel. Il n'est pas affilié à Google LLC ni à aucun autre fournisseur, et n'est ni approuvé ni sponsorisé par eux. "Google Drive", "Android" et les noms et logos associés sont des marques commerciales de leurs propriétaires respectifs. Magnus Backup s'exécute sur votre appareil et n'envoie des données qu'aux destinations que vous configurez.

## Tags

`android` `backup` `restore` `app-data` `migration` `neo-backup` `databackup` `kernelsu` `apatch` `magisk` `webui` `root` `tar` `zstd` `restic` `rclone` `age` `encryption` `ssaid` `appops` `on-device` `agpl` `ai-friendly` `telegram` `rcs` `vdbackup`

---

📣 **Rejoignez le canal pour les mises à jour :** @Priv8_VD https://t.me/Priv8_VD
