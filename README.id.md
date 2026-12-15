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
  <b>Pencadangan dan pemulihan penuh aplikasi dan data sebagai root, sepenuhnya dikendalikan dari sebuah WebUI.</b><br>
  Modul KernelSU / APatch / Magisk. Tanpa permintaan "grant su", tanpa mengalihkan <code>sucompat</code>.
</p>

<p align="center">
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/releases">Releases</a> ·
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/id-Home">Wiki</a> ·
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/id-USER-GUIDE">Panduan pengguna</a> ·
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/id-AI-AGENTS">Agen AI</a> ·
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/id-ARCHITECTURE">Arsitektur</a> ·
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/id-BINARIES">Biner bawaan</a> ·
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/id-CHANGELOG">Changelog</a> ·
  <a href="https://xdaforums.com/t/VD-Backup.4807267/">XDA thread</a>
</p>

> **Languages:** [English](README.md) · [العربية](README.ar.md) · [Čeština](README.cs.md) · [Deutsch](README.de.md) · [Español](README.es.md) · [فارسی](README.fa.md) · [Français](README.fr.md) · [हिन्दी](README.hi.md) · Bahasa Indonesia · [Italiano](README.it.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Nederlands](README.nl.md) · [Polski](README.pl.md) · [Português](README.pt.md) · [Русский](README.ru.md) · [Svenska](README.sv.md) · [ไทย](README.th.md) · [Türkçe](README.tr.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · [中文](README.zh.md)

| Home | Apps | Schedule |
|:---:|:---:|:---:|
| <img src="docs/screenshots/id/home-dark.png" alt="Home" width="100%"> | <img src="docs/screenshots/id/apps-dark.png" alt="Apps" width="100%"> | <img src="docs/screenshots/id/schedule-dark.png" alt="Schedule" width="100%"> |
| **Tujuan** | **Pengaturan** | **Log aktivitas** |
| <img src="docs/screenshots/id/destinations-dark.png" alt="Destinations" width="100%"> | <img src="docs/screenshots/id/settings-dark.png" alt="Settings" width="100%"> | <img src="docs/screenshots/id/activitylog-dark.png" alt="Activity log" width="100%"> |

---

## Mengapa

Magnus Backup adalah **modul WebUI** root yang mencadangkan dan memulihkan aplikasi Anda beserta
datanya **tanpa aplikasi pendamping untuk fitur inti**: karena modulnya sudah root, tidak ada yang
perlu "diizinkan". Tujuannya mencakup segala hal yang dilakukan aplikasi pencadangan populer, dalam
satu tempat, dengan WebUI yang rapi.

Ia dimaksudkan sebagai **penerus** terbuka dan root-native dari **Swift Backup, Neo-Backup, dan
Android-DataBackup**: gabungan dari apa yang mereka lakukan, di bawah AGPLv3, dan bahkan dapat
mengimpor cadangan Neo-Backup dan Android-DataBackup yang sudah ada agar Anda bisa berpindah.

## Fitur

- **Aplikasi:** APK (basis + split), data aplikasi (`/data/data`), data terlindungi perangkat
  (`/data/user_de`), data eksternal (`Android/data`), OBB, media.
- **Data sistem/khusus:** izin, AppOps, dan (opt-in) SSAID, di mana root mengizinkan.
- **Mode pencadangan:** **Penuh** (`tar.zst` portabel), **Snapshot** (inkremental +
  berversi, via `restic`) dan **Cermin** (sinkronisasi 1:1, via `rclone`/`rsync`).
- **Pelestarian setia:** konteks SELinux, uid/gid, mode, xattr dan kapabilitas.
- **Kompresi:** tidak ada / lz4 / zstd / gzip (gzip = "mode kompatibilitas", terbuka di mana saja).
- **Enkripsi:** opsional dan portabel (`age` + frasa sandi, atau zip AES-256), tidak pernah
  terikat ke perangkat keras, sehingga sebuah cadangan dapat dipulihkan di perangkat lain atau dibuka di PC. Sebuah cadangan terenkripsi juga menyegel metadata-nya (izin, label aplikasi, daftar berkas), sehingga berkasnya saja tidak mengungkap apa pun, sementara WebUI tetap mendaftarnya seketika.
- **Tujuan:** lokal, SFTP, SCP, SMB, WebDAV, FTP, S3 dan 70+ lainnya (`rclone`),
  ditambah repo `rsync` dan `restic`. Google Drive opsional melalui pendamping kecil yang opt-in.
- **Telegram:** cadangkan ke saluran Telegram pribadi sebagai penyimpanan cloud tanpa batas melalui MTProto, pulihkan dan hapus juga dari WebUI.
- **Integritas:** setiap arsip diverifikasi terhadap manifes, dry-run dan restore-test memungkinkan
  Anda memeriksa sebuah cadangan tanpa menyentuh apa pun.
- **Pemulihan selektif & massal:** pulihkan subset mana pun dari item sebuah cadangan, atau pilih beberapa
  cadangan sekaligus dan pulihkan semuanya dalam satu kali, hapus cadangan dan simpan log aktivitas/audit dari
  setiap tindakan destruktif.
- **Cadangan khusus:** pesan (SMS/MMS/RCS), kontak dan log panggilan, Wi-Fi dan Bluetooth,
  dengan ekspor JSON portabel opsional yang dapat Anda buka di PC.
- **File sistem (`/data/adb`):** backup lingkungan root itu sendiri (modul, data dan
  konfigurasinya) semuanya atau subpohon yang Anda pilih dari pohon file, dengan setiap file
  direstore ke pemilik dan konteks SELinux aslinya agar root tetap bekerja. Lanjutan, hanya yang Anda pilih.
- **Penjadwalan + otomasi:** tugas **backup atau restore** berulang yang menargetkan satu aplikasi, sekumpulan,
  atau semua aplikasi, untuk satu atau beberapa pengguna Android (termasuk profil kerja), dengan pemangkasan keep-N, ditambah pencadangan otomatis opt-in saat pemasangan/pembaruan
  dan daftar aplikasi yang dikecualikan.
- **Sumber pemasangan:** aplikasi yang dipulihkan melaporkan Play Store sebagai sumber pemasangannya
  secara default (dapat dialihkan), opt-in tingkat lanjut juga memalsukan paket penginisiasi dan sumbernya.
- **Pemasangan aplikasi-sistem:** pasang aplikasi terpasang, atau pulihkan yang telah dicadangkan,
  sebagai aplikasi sistem tanpa menyentuh partisi `/system` yang asli (sub-modul overlay systemless,
  sadar-NoMount), dengan saran dan pemeriksaan untuk menyembunyikannya dengan HMA-OSS dan SUSFS.
- **Latar belakang:** pencadangan/pemulihan berjalan terpisah dan tetap hidup setelah WebUI ditutup,
  dengan notifikasi mulai/selesai.
- **Impor masuk:** mengimpor cadangan Neo-Backup dan Android-DataBackup yang sudah ada,
  termasuk yang terenkripsi dengan kata sandi.

## Agen AI

Magnus Backup dibangun agar menyambut asisten dan agen AI, bukan hanya orang. Mesinnya berbicara JSON
(setiap verba `helper.sh` mengembalikan satu objek JSON), kode, dokumentasi, dan struktur berkasnya
ditata untuk pembacaan mesin, dan kontribusi berbantuan AI ditinjau serta diterima seperti kontribusi
lainnya. Sebuah agen dapat mengelola **setiap** tindakan modul tanpa antarmuka melalui API yang sama
yang digunakan WebUI, lihat **[docs/AI-AGENTS.md](docs/AI-AGENTS.md)** untuk permukaan kendali
lengkap, dan [CONTRIBUTING.md](CONTRIBUTING.md#ai-contributors-welcome) untuk berkontribusi.

## Pemasangan

1. Unduh `MAGNUS-BACKUP-vX.Y.zip` terbaru dari [Rilis](https://github.com/Satyam8873/MAGNUS-BACKUP/releases).
2. Flash di manajer KernelSU / APatch / Magisk, langsung bisa dipakai, tanpa perlu reboot.
3. Buka **WebUI** modul untuk mengonfigurasi dan menjalankan pencadangan. Selesai.

**Edisi.** Setiap rilis hadir sebagai enam zip. `universal-full`, setiap arsitektur dan setiap biner tertanam (termasuk `rclone` untuk penyedia cloud dan `restic` untuk snapshot), sepenuhnya offline, tidak pernah ada yang diunduh, perangkat apa pun, terbesar. `universal-lite`, setiap arsitektur tanpa dua biner terbesar (`rclone`, `restic`), terkecil, tetap bisa backup lokal, SSH/SFTP dan `rsync` tanpa unduhan, dan pertama kali kamu memakai tujuan cloud (`rclone`) atau mode snapshot (`restic`) ia menawarkan untuk mengunduh addon kecil per-arsitektur itu sekali (diverifikasi dengan SHA-256) lalu menyimpannya di cache, sehingga fitur-fitur itu pun berfungsi. `<abi>-full` (`arm64-v8a`, `armeabi-v7a`, `x86`, `x86_64`), satu arsitektur dengan setiap biner tertanam, lebih kecil dari `universal-full`. Tahu arsitekturmu -> pilih `<abi>-full`, mau yang terkecil dan tidak keberatan dengan satu kali unduhan untuk cloud atau snapshot -> `universal-lite`, mau semuanya tertanam tanpa unduhan apa pun (offline / pemulihan) -> edisi full. Lihat [Rilis](https://github.com/Satyam8873/MAGNUS-BACKUP/releases).

Baru di sini? [Panduan pengguna](docs/USER-GUIDE.md) memandu Anda dari pemasangan hingga pemulihan.

## Keamanan

Magnus Backup berjalan sebagai root dan menangani data aplikasi Anda dan, secara opsional, kredensial serta frasa sandi enkripsi Anda, sebuah cadangan dapat memuat data sensitif, jadi lindungi dengan frasa sandi dan simpan di tempat yang Anda percayai. Kredensial disimpan terenkripsi saat tidak digunakan, tidak pernah dalam teks biasa, dan enkripsi tidak pernah terikat pada perangkat keras perangkat, sehingga frasa sandilah yang melindungi cadangan terenkripsi. Laporkan kerentanan sesuai [SECURITY.md](SECURITY.md).

## Pembangunan

Modul ini adalah shell + WebUI ditambah biner statis per-ABI (`tar`, `zstd`, `lz4`,
`rclone`, `rsync`, ssh, `restic`) yang dibangun untuk `armeabi-v7a`, `arm64-v8a`, `x86`,
`x86_64`. Lihat [CONTRIBUTING.md](CONTRIBUTING.md) dan alur kerja CI.

## Portabilitas

Cadangan Anda **tidak terkunci di modul ini**. Semuanya memakai format standar
(`tar`, `gzip`, `zstd`, `age`, `zip`, `restic`) yang terbuka di Windows, macOS, dan Linux dengan
alat umum atau manajer berkas. Setiap cadangan terenkripsi disertai catatan **RECOVERY** yang berisi
perintah persis untuk mendekripsi dan mengekstrak di PC.

## Pembaruan inkremental (VDLU)

Magnus Backup menyertakan mesin **[VDLiveUpdate](https://github.com/VD171/VDLiveUpdate) (VDLU)** (tertanam di `vdlu/`): modul memperbarui dirinya sendiri dengan hanya
mengambil berkas yang berubah (blob yang dialamatkan berdasarkan konten + sebuah `manifest.json` bertanda
tangan), alih-alih mengunduh ulang seluruh `.zip`. Profil **diperkuat**: tanda tangan ed25519 wajib dan
penurunan versi diblokir, `.zip` lengkap tetap valid sebagai cadangan.

- **Hanya LIVE** (tanpa boot ulang): pembaruan diterapkan pada boot berikutnya melalui `service.sh`, di latar belakang, tanpa efek apa pun ketika tidak ada feed yang dapat dijangkau.
- **Status** di `/data/adb/vdbackup/vdlu/`, di luar modul, sehingga bertahan dari flash ulang.
- **WebUI:** panel **Pembaruan** dengan toast progres dan batal, pembaruan otomatis bersifat opt-in.

## Dokumentasi

- **[Wiki](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/id-Home)**: dokumentasi, dapat dijelajahi daring.
- **[Panduan pengguna](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/id-USER-GUIDE)**: menyeluruh, dari pemasangan hingga pemulihan.
- **[Agen AI](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/id-AI-AGENTS)**: kendalikan setiap tindakan tanpa antarmuka melalui JSON API.
- **[Arsitektur](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/id-ARCHITECTURE)** dan **[Struktur berkas](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/id-FILE-STRUCTURE)**: cara kerjanya.
- **[Biner bawaan](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/id-BINARIES)**: asal-usul dan SHA-256 setiap biner prakompilasi, untuk audit penuh.
- **[Pemulihan](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/id-RECOVERY)**: buka dan dekripsi cadangan di PC, tanpa modul.
- **[Berkontribusi](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/id-CONTRIBUTING)** dan **[Keamanan](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/id-SECURITY)**.
- **[Changelog](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/id-CHANGELOG)** dan **[Pedoman Perilaku](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/id-CODE_OF_CONDUCT)**.

<!-- /vd-docs -->

## Lihat juga

- **[COPG-VD](https://github.com/VD171/COPG-VD)**: pemalsuan sidik jari perangkat global dan Play Integrity, seluruh perangkat dengan cakupan per-aplikasi dan sebuah WebUI.
- **[VDdropbear](https://github.com/VD171/VD-dropbear)**: sebuah daemon SSH ber-root mandiri (Dropbear).
- **[VDGoogle](https://github.com/VD171/VD-Google)**: layanan Google Anda (RCS, Wallet, atestasi Play Integrity), dibaca di perangkat tanpa internet.
- **[VDInstaller](https://github.com/VD171/VD-Installer)**: penginstal sideload root yang mulus untuk APK tunggal, massal, dan terpisah, dengan sakelar verifier Play Protect dan pemalsuan sumber pemasangan.
- **[VDInfos](https://github.com/VD171/VD-Infos)**: debugger metode perangkat yang membaca setiap item melalui semua metode yang bisa membacanya lalu membandingkannya secara berdampingan.
- **[VDLiveUpdate](https://github.com/VD171/VDLiveUpdate)**: mesin pembaruan mandiri inkremental tanpa flash yang disematkan ke dalam modul KernelSU, APatch, dan Magisk.
- **[VDModules](https://github.com/VD171/VD-Modules)**: rumah dan katalog ekosistem Android VD171.
- **[@VictorGabriel7Dev/build.prop](https://github.com/VictorGabriel7Dev/build.prop)**: kumpulan data sidik jari `build.prop` Pixel (fork dari [@T3SL4](https://github.com/0x11DFE)).
- **[@VictorGabriel7Dev/mtproto-store](https://github.com/VictorGabriel7Dev/mtproto-store)**: gunakan Telegram sebagai penyimpanan objek dari sebuah Go CLI mungil.

## Kontak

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

## Lisensi

[GNU AGPL-3.0-or-later](LICENSE). Copyleft jaringan: jika Anda menjalankan versi yang dimodifikasi,
bahkan sebagai layanan, Anda harus menyediakan sumbernya.

## Merek Dagang

Magnus Backup adalah proyek independen dan tidak resmi. Proyek ini tidak berafiliasi dengan, didukung oleh, atau disponsori oleh Google LLC maupun vendor lainnya. "Google Drive", "Android", serta nama dan logo terkait adalah merek dagang dari pemiliknya masing-masing. Magnus Backup berjalan di perangkat Anda dan hanya mengunggah ke tujuan yang Anda konfigurasikan.

## Tags

`android` `backup` `restore` `app-data` `migration` `neo-backup` `databackup` `kernelsu` `apatch` `magisk` `webui` `root` `tar` `zstd` `restic` `rclone` `age` `encryption` `ssaid` `appops` `on-device` `agpl` `ai-friendly` `telegram` `rcs` `vdbackup`

---

📣 **Gabung ke channel untuk pembaruan:** @Priv8_VD https://t.me/Priv8_VD
