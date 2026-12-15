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
  <b>root 権限によるアプリとデータの完全なバックアップと復元, すべて WebUI から操作。</b><br>
  KernelSU / APatch / Magisk モジュール。「su を許可」のプロンプトなし、<code>sucompat</code> の切り替えも不要。
</p>

<p align="center">
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/releases">Releases</a> ·
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/ja-Home">Wiki</a> ·
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/ja-USER-GUIDE">ユーザーガイド</a> ·
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/ja-AI-AGENTS">AI エージェント</a> ·
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/ja-ARCHITECTURE">アーキテクチャ</a> ·
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/ja-BINARIES">同梱バイナリ</a> ·
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/ja-CHANGELOG">変更履歴</a> ·
  <a href="https://xdaforums.com/t/VD-Backup.4807267/">XDA thread</a>
</p>

> **Languages:** [English](README.md) · [العربية](README.ar.md) · [Čeština](README.cs.md) · [Deutsch](README.de.md) · [Español](README.es.md) · [فارسی](README.fa.md) · [Français](README.fr.md) · [हिन्दी](README.hi.md) · [Bahasa Indonesia](README.id.md) · [Italiano](README.it.md) · 日本語 · [한국어](README.ko.md) · [Nederlands](README.nl.md) · [Polski](README.pl.md) · [Português](README.pt.md) · [Русский](README.ru.md) · [Svenska](README.sv.md) · [ไทย](README.th.md) · [Türkçe](README.tr.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · [中文](README.zh.md)

| Home | Apps | Schedule |
|:---:|:---:|:---:|
| <img src="docs/screenshots/ja/home-dark.png" alt="Home" width="100%"> | <img src="docs/screenshots/ja/apps-dark.png" alt="Apps" width="100%"> | <img src="docs/screenshots/ja/schedule-dark.png" alt="Schedule" width="100%"> |
| **保存先** | **設定** | **アクティビティログ** |
| <img src="docs/screenshots/ja/destinations-dark.png" alt="Destinations" width="100%"> | <img src="docs/screenshots/ja/settings-dark.png" alt="Settings" width="100%"> | <img src="docs/screenshots/ja/activitylog-dark.png" alt="Activity log" width="100%"> |

---

## なぜ

Magnus Backup は、アプリとそのデータをバックアップおよび復元する root の **WebUI モジュール** です。
**主要機能にコンパニオンアプリは不要**: モジュール自体がすでに root なので、「許可」する対象が
ありません。人気のバックアップアプリが行うすべてを、すっきりした WebUI で一か所にまとめることを
目指しています。

これは、オープンで root ネイティブな **Swift Backup、Neo-Backup、Android-DataBackup の後継** を
目指すものです。それらの機能の和集合を AGPLv3 のもとで提供し、さらに既存の Neo-Backup および
Android-DataBackup のバックアップをインポートして移行することもできます。

## 機能

- **アプリ:** APK (base + splits)、アプリデータ (`/data/data`)、デバイス保護データ
  (`/data/user_de`)、外部データ (`Android/data`)、OBB、メディア。
- **システム/特殊データ:** 権限、AppOps、(オプトインで) SSAID など、root が許す範囲で。
- **バックアップモード:** **フル** (ポータブルな `tar.zst`)、**スナップショット** (`restic` による増分 +
  バージョン管理)、**ミラー** (`rclone`/`rsync` による 1:1 同期)。
- **忠実な保持:** SELinux コンテキスト、uid/gid、モード、xattr、ケーパビリティ。
- **圧縮:** none / lz4 / zstd / gzip (gzip =「互換モード」、どこでも開ける)。
- **暗号化:** オプションでポータブル (`age` + パスフレーズ、または AES-256 zip), デバイスの
  ハードウェアに紐付かないため、バックアップを別のデバイスで復元したり PC で開いたりできます。
  暗号化されたバックアップはメタデータ（権限、アプリのラベル、ファイル一覧）も封印するため、
  ファイルだけからは何も分からず、それでいて WebUI は即座に一覧表示します。
- **保存先:** ローカル、SFTP、SCP、SMB、WebDAV、FTP、S3 ほか 70 以上 (`rclone`)、さらに `rsync`
  および `restic` リポジトリ。小さなオプトインのコンパニオンによる Google Drive も任意で利用できます。
- **Telegram:** プライベートな Telegram チャンネルへ MTProto 経由で無制限のクラウドストレージとしてバックアップ、復元と削除も WebUI から。
- **整合性:** すべてのアーカイブはマニフェストと照合して検証されます。dry-run と復元テストにより、
  何も変更せずにバックアップを確認できます。
- **選択的復元と一括復元:** バックアップの項目の任意の一部を復元でき、あるいは複数のバックアップを
  まとめて選んで一度に復元でき、バックアップの削除や、すべての破壊的な操作の活動/監査ログの保持も
  行えます。
- **特殊バックアップ:** メッセージ (SMS/MMS/RCS)、連絡先と通話履歴、Wi-Fi と Bluetooth。PC で開ける
  ポータブルな JSON エクスポートも任意で付けられます。
- **システムファイル (`/data/adb`):** root 環境そのもの（モジュール、そのデータや設定）を
  バックアップします。すべて、またはファイルツリーから選んだサブツリーを対象にでき、各ファイルは
  元の所有者と SELinux コンテキストで復元されるので root は動き続けます。上級者向け。選んだものだけ。
- **スケジュール + 自動化:** 単一のアプリ, 集合, またはすべてのアプリを、1 人以上の Android ユーザー (仕事用プロファイルを含む) にわたって対象とする **バックアップまたは復元**
  の定期ジョブ (keep-N 方式で古い世代を刈り込み) に加え、インストール/更新時のオプトインの自動バックアップと
  除外アプリ一覧。
- **インストール元:** 復元したアプリは、デフォルトでインストール元として Play ストアを報告します
  (切り替え可能)。高度なオプトインでは、呼び出し元パッケージとソースも偽装します。
- **システムアプリのマウント:** 実際の `/system` パーティションに触れずに、インストール済みアプリをマウントしたり、
  バックアップしたアプリを復元したりしてシステムアプリにします (systemless なオーバーレイのサブモジュール、NoMount 対応)。
  あわせて、HMA-OSS と SUSFS で隠すための提案と確認を行います。
- **バックグラウンド:** バックアップ/復元はデタッチして実行され、WebUI を閉じても継続し、
  開始時と終了時に通知します。
- **移行 (インポート):** 既存の Neo-Backup および Android-DataBackup のバックアップを、
  パスワードで暗号化されたものも含めてインポートします。

## AI エージェント

Magnus Backup は、人だけでなく AI アシスタントやエージェントにも親しみやすいように作られています。
エンジンは JSON を話し (`helper.sh` のすべての verb は単一の JSON オブジェクトを返します)、コード、
ドキュメント、ファイル構成は機械による読み取りを念頭に配置され、AI 支援による貢献も他と同じように
レビューされ受け入れられます。エージェントは、WebUI が使うのと同じ API を通じて、モジュールの
**すべての** アクションをヘッドレスで操作できます, 完全な制御面については
**[docs/AI-AGENTS.md](docs/AI-AGENTS.md)** を、貢献については
[CONTRIBUTING.md](CONTRIBUTING.md#ai-contributors-welcome) を参照してください。

## インストール

1. 最新の `MAGNUS-BACKUP-vX.Y.zip` を [リリース](https://github.com/Satyam8873/MAGNUS-BACKUP/releases) から
   ダウンロードします。
2. KernelSU / APatch / Magisk のマネージャーでフラッシュします, すぐに使え、再起動は不要です。
3. モジュールの **WebUI** を開いて設定し、バックアップを実行します。これだけです。

**エディション。** 各リリースは 6 つの zip で提供されます。`universal-full`, すべてのアーキテクチャとすべてのバイナリを埋め込み (クラウドプロバイダー用の `rclone`、スナップショット用の `restic` を含む)、完全オフラインで何もダウンロードされず、どの端末でも使え、最大。`universal-lite`, すべてのアーキテクチャから最大の 2 つのバイナリ (`rclone`、`restic`) を除いたもので、最小。ローカル・SSH/SFTP・`rsync` のバックアップはダウンロードなしで引き続き可能で、クラウドの保存先 (`rclone`) やスナップショットモード (`restic`) を初めて使うときに、そのアーキテクチャ別の小さなアドオンを一度だけダウンロードするか尋ね (SHA-256 で検証)、キャッシュするので、それらの機能も使えるようになります。`<abi>-full` (`arm64-v8a`、`armeabi-v7a`、`x86`、`x86_64`), 単一アーキテクチャにすべてのバイナリを埋め込み、`universal-full` より小さい。自分のアーキテクチャが分かる -> `<abi>-full`、最小でクラウドやスナップショット用の一度きりのダウンロードを許容できる -> `universal-lite`、すべてを埋め込みでダウンロードなし (オフライン / 復旧) にしたい -> full エディション。[リリース](https://github.com/Satyam8873/MAGNUS-BACKUP/releases) を参照してください。

はじめての方へ: [ユーザーガイド](docs/USER-GUIDE.md) がインストールから復元までを案内します。

## セキュリティ

Magnus Backup は root として動作し、アプリのデータと、必要に応じて認証情報や暗号化パスフレーズを扱います。バックアップには機微なデータが含まれることがあるため、パスフレーズで保護し、信頼できる場所に保管してください。認証情報は保存時に暗号化され、平文で保存されることはなく、暗号化が端末のハードウェアに結び付けられることもないため、暗号化されたバックアップを守るのはパスフレーズです。脆弱性は [SECURITY.md](SECURITY.md) に従って報告してください。

## ビルド

モジュールは shell + WebUI に加え、`armeabi-v7a`、`arm64-v8a`、`x86`、`x86_64` 向けにビルドされた
ABI ごとの静的バイナリ (`tar`、`zstd`、`lz4`、`rclone`、`rsync`、ssh、`restic`) で構成されます。
[CONTRIBUTING.md](CONTRIBUTING.md) と CI ワークフローを参照してください。

## ポータビリティ

バックアップは **このモジュールに縛られません**。すべて標準フォーマット
(`tar`、`gzip`、`zstd`、`age`、`zip`、`restic`) を使用し、Windows、macOS、Linux で一般的な
ツールやファイルマネージャーから開けます。暗号化された各バックアップには、PC で復号して展開する
ための正確なコマンドを記した **RECOVERY** ノートが同梱されます。

## 差分アップデート (VDLU)

Magnus Backup は **[VDLiveUpdate](https://github.com/VD171/VDLiveUpdate) (VDLU)** エンジンを同梱しています (`vdlu/` に同梱)。モジュールは `.zip` 全体を再ダウンロードするのではなく、変更されたファイルだけを取得して自分自身を更新します (コンテンツアドレス指定のブロブ + 署名付きの `manifest.json`)。**堅牢化** プロファイル: ed25519 署名は必須で、ダウングレードはブロックされます。完全な `.zip` はフォールバックとして引き続き有効です。

- **LIVE のみ** (再起動なし): アップデートは `service.sh` 経由で次回起動時にバックグラウンドで適用され、到達可能なフィードがない場合は何もしません。
- **状態** は `/data/adb/vdbackup/vdlu/` にあり、モジュールの外にあるため再フラッシュしても残ります。
- **WebUI:** 進捗トーストとキャンセルを備えた **アップデート** パネル。自動更新はオプトインです。

## ドキュメント

- **[Wiki](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/ja-Home)**: オンラインで閲覧できるドキュメント。
- **[ユーザーガイド](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/ja-USER-GUIDE)**: インストールから復元まで、一通り解説。
- **[AI エージェント](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/ja-AI-AGENTS)**: JSON API を通じてすべてのアクションをヘッドレスで操作。
- **[アーキテクチャ](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/ja-ARCHITECTURE)** と **[ファイル構成](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/ja-FILE-STRUCTURE)**: 仕組みの解説。
- **[同梱バイナリ](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/ja-BINARIES)**: すべてのビルド済みバイナリの出所と SHA-256、完全な監査のため。
- **[復元](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/ja-RECOVERY)**: モジュールなしで PC 上でバックアップを開いて復号。
- **[貢献](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/ja-CONTRIBUTING)** と **[セキュリティ](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/ja-SECURITY)**。
- **[変更履歴](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/ja-CHANGELOG)** と **[行動規範](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/ja-CODE_OF_CONDUCT)**。

<!-- /vd-docs -->

## 関連項目

- **[COPG-VD](https://github.com/VD171/COPG-VD)**: アプリごとのスコープと WebUI を備えた、端末全体のグローバルなデバイスフィンガープリントと Play Integrity の偽装。
- **[VDdropbear](https://github.com/VD171/VD-dropbear)**: 単体で動作する root 権限の SSH デーモン (Dropbear)。
- **[VDGoogle](https://github.com/VD171/VD-Google)**: あなたのGoogleサービス（RCS、Wallet、Play Integrity認証）を、インターネットなしで端末上で読み取ります。
- **[VDInstaller](https://github.com/VD171/VD-Installer)**: Play Protect 検証の切り替えとインストール元の偽装を備えた、単体・一括・分割 APK 向けの摩擦のない root サイドロードインストーラー。
- **[VDInfos](https://github.com/VD171/VD-Infos)**: 各項目を、それを読み取れるあらゆる方法で読み取り、結果を並べて比較する端末メソッドのデバッガー。
- **[VDLiveUpdate](https://github.com/VD171/VDLiveUpdate)**: KernelSU・APatch・Magisk モジュールに組み込む、フラッシュ不要の差分自己更新エンジン。
- **[VDModules](https://github.com/VD171/VD-Modules)**: VD171のAndroidエコシステムの拠点でありカタログ.
- **[@VictorGabriel7Dev/build.prop](https://github.com/VictorGabriel7Dev/build.prop)**: Pixel の `build.prop` フィンガープリントのデータセット（[@T3SL4](https://github.com/0x11DFE) のフォーク）。
- **[@VictorGabriel7Dev/mtproto-store](https://github.com/VictorGabriel7Dev/mtproto-store)**: 小さな Go CLI から Telegram をオブジェクトストアとして使えます。

## 連絡先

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

## ライセンス

[GNU AGPL-3.0-or-later](LICENSE)。ネットワークコピーレフト: 改変版をサービスとして実行する
場合でも、そのソースを提供しなければなりません。

## 商標

Magnus Backup は独立した非公式のプロジェクトです。Google LLC その他いかなるベンダーとも提携、承認、または後援の関係にありません。「Google Drive」「Android」および関連する名称やロゴは、それぞれの所有者の商標です。Magnus Backup はお使いのデバイス上で動作し、設定した保存先にのみアップロードします。

## タグ

`android` `backup` `restore` `app-data` `migration` `neo-backup` `databackup` `kernelsu` `apatch` `magisk` `webui` `root` `tar` `zstd` `restic` `rclone` `age` `encryption` `ssaid` `appops` `on-device` `agpl` `ai-friendly` `telegram` `rcs` `vdbackup`

---

📣 **更新はチャンネルに参加してください：** @Priv8_VD https://t.me/Priv8_VD
