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
  <b>Sao lưu và khôi phục đầy đủ ứng dụng và dữ liệu với quyền root, điều khiển hoàn toàn qua WebUI.</b><br>
  Mô-đun KernelSU / APatch / Magisk. Không có lời nhắc "cấp su", không cần bật tắt <code>sucompat</code>.
</p>

<p align="center">
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/releases">Releases</a> ·
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/vi-Home">Wiki</a> ·
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/vi-USER-GUIDE">Hướng dẫn người dùng</a> ·
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/vi-AI-AGENTS">Tác nhân AI</a> ·
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/vi-ARCHITECTURE">Kiến trúc</a> ·
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/vi-BINARIES">Tệp nhị phân đi kèm</a> ·
  <a href="https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/vi-CHANGELOG">Nhật ký thay đổi</a> ·
  <a href="https://xdaforums.com/t/VD-Backup.4807267/">XDA thread</a>
</p>

> **Languages:** [English](README.md) · [العربية](README.ar.md) · [Čeština](README.cs.md) · [Deutsch](README.de.md) · [Español](README.es.md) · [فارسی](README.fa.md) · [Français](README.fr.md) · [हिन्दी](README.hi.md) · [Bahasa Indonesia](README.id.md) · [Italiano](README.it.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Nederlands](README.nl.md) · [Polski](README.pl.md) · [Português](README.pt.md) · [Русский](README.ru.md) · [Svenska](README.sv.md) · [ไทย](README.th.md) · [Türkçe](README.tr.md) · [Українська](README.uk.md) · Tiếng Việt · [中文](README.zh.md)

| Home | Apps | Schedule |
|:---:|:---:|:---:|
| <img src="docs/screenshots/vi/home-dark.png" alt="Home" width="100%"> | <img src="docs/screenshots/vi/apps-dark.png" alt="Apps" width="100%"> | <img src="docs/screenshots/vi/schedule-dark.png" alt="Schedule" width="100%"> |
| **Đích** | **Cài đặt** | **Nhật ký hoạt động** |
| <img src="docs/screenshots/vi/destinations-dark.png" alt="Destinations" width="100%"> | <img src="docs/screenshots/vi/settings-dark.png" alt="Settings" width="100%"> | <img src="docs/screenshots/vi/activitylog-dark.png" alt="Activity log" width="100%"> |

---

## Tại sao

Magnus Backup là một **mô-đun WebUI** root giúp sao lưu và khôi phục các ứng dụng cùng dữ liệu của chúng
**mà không cần ứng dụng đồng hành cho các tính năng cốt lõi**: bởi vì mô-đun đã sẵn là root, nên
không có gì để "cho phép". Nó hướng tới việc gói gọn mọi thứ mà các ứng dụng sao lưu phổ biến làm
được vào một nơi, với một WebUI gọn gàng.

Nó được định vị là **người kế nhiệm mở, root-native của Swift Backup, Neo-Backup và
Android-DataBackup**: hợp nhất những gì chúng làm, dưới giấy phép AGPLv3, và thậm chí có thể nhập
các bản sao lưu Neo-Backup và Android-DataBackup hiện có để bạn chuyển sang.

## Tính năng

- **Ứng dụng:** APK (base + splits), dữ liệu ứng dụng (`/data/data`), dữ liệu được thiết bị bảo vệ
  (`/data/user_de`), dữ liệu bên ngoài (`Android/data`), OBB, phương tiện.
- **Dữ liệu hệ thống/đặc biệt:** quyền, AppOps và (tùy chọn bật) SSAID, trong phạm vi root cho phép.
- **Chế độ sao lưu:** **Đầy đủ** (`tar.zst` khả chuyển), **Ảnh chụp** (tăng dần +
  có phiên bản, qua `restic`) và **Phản chiếu** (đồng bộ 1:1, qua `rclone`/`rsync`).
- **Bảo toàn trung thực:** ngữ cảnh SELinux, uid/gid, chế độ, xattr và capabilities.
- **Nén:** none / lz4 / zstd / gzip (gzip = "chế độ tương thích", mở được ở mọi nơi).
- **Mã hóa:** tùy chọn và khả chuyển (`age` + cụm mật khẩu, hoặc zip AES-256), không bao giờ
  gắn với phần cứng của thiết bị, nên một bản sao lưu có thể khôi phục trên thiết bị khác hoặc mở trên PC.
  Một bản sao lưu đã mã hóa cũng niêm phong siêu dữ liệu của nó (quyền, nhãn ứng dụng, danh sách tập tin), nên chỉ riêng các tập tin chẳng để lộ gì, trong khi WebUI vẫn liệt kê nó tức thì.
- **Đích đến:** cục bộ, SFTP, SCP, SMB, WebDAV, FTP, S3 và hơn 70 loại khác (`rclone`), cùng với
  kho `rsync` và `restic`. Tùy chọn Google Drive qua một ứng dụng đồng hành nhỏ bật theo lựa chọn.
- **Telegram:** sao lưu vào một kênh Telegram riêng tư như kho lưu trữ đám mây không giới hạn qua MTProto, khôi phục và xóa cũng từ WebUI.
- **Tính toàn vẹn:** mọi archive đều được kiểm tra đối chiếu với manifest, dry-run và kiểm thử khôi
  phục cho phép bạn kiểm tra một bản sao lưu mà không đụng chạm đến bất cứ thứ gì.
- **Khôi phục chọn lọc và hàng loạt:** khôi phục bất kỳ tập con nào các mục của một bản sao lưu,
  hoặc chọn nhiều bản sao lưu và khôi phục tất cả cùng một lúc, xóa các bản sao lưu và giữ một
  nhật ký hoạt động/kiểm toán cho mọi hành động phá hủy.
- **Sao lưu đặc biệt:** tin nhắn (SMS/MMS/RCS), danh bạ và nhật ký cuộc gọi, Wi-Fi và Bluetooth,
  với một bản xuất JSON khả chuyển tùy chọn mà bạn có thể mở trên PC.
- **Tệp hệ thống (`/data/adb`):** sao lưu chính môi trường root (các mô-đun, dữ liệu và cấu hình
  của chúng) toàn bộ hoặc một cây con mà bạn chọn từ một cây tệp, với mỗi tệp được khôi phục về
  chủ sở hữu và ngữ cảnh SELinux ban đầu của nó để root vẫn hoạt động. Nâng cao, chỉ những gì bạn
  chọn.
- **Lập lịch + tự động hóa:** các tác vụ **sao lưu hoặc khôi phục** định kỳ nhắm tới một ứng
  dụng, một tập hợp, hoặc tất cả ứng dụng, cho một hoặc nhiều người dùng Android (bao gồm cả một hồ sơ công việc), với việc tỉa bớt theo kiểu keep-N, cùng với tự động
  sao lưu opt-in khi cài đặt/cập nhật và một danh sách ứng dụng loại trừ.
- **Nguồn cài đặt:** các ứng dụng đã khôi phục báo cáo Play Store là nguồn cài đặt của chúng
  theo mặc định (có thể bật/tắt), một tùy chọn opt-in nâng cao còn giả mạo cả gói khởi tạo và nguồn.
- **Gắn ứng dụng hệ thống:** gắn một ứng dụng đã cài, hoặc khôi phục một ứng dụng đã sao lưu, làm ứng dụng
  hệ thống mà không chạm vào phân vùng `/system` thật (mô-đun con overlay không-hệ-thống, nhận biết NoMount),
  kèm gợi ý và kiểm tra để ẩn nó bằng HMA-OSS và SUSFS.
- **Nền:** sao lưu/khôi phục chạy tách rời và vẫn tiếp tục khi đóng WebUI, kèm thông báo khi bắt đầu
  và khi hoàn thành.
- **Di chuyển vào (nhập):** nhập các bản sao lưu Neo-Backup và Android-DataBackup hiện có, kể cả
  các bản được mã hóa bằng mật khẩu.

## Tác nhân AI

Magnus Backup được xây dựng để chào đón các trợ lý và tác nhân AI, không chỉ con người. Engine nói JSON
(mọi verb của `helper.sh` trả về một đối tượng JSON duy nhất), mã nguồn, tài liệu và cấu trúc tệp
được bố trí để máy đọc, và các đóng góp có hỗ trợ của AI được xem xét và chấp nhận như mọi đóng góp
khác. Một tác nhân có thể quản trị **mọi** hành động của mô-đun theo kiểu không giao diện qua cùng
API mà WebUI dùng, xem toàn bộ bề mặt điều khiển tại **[docs/AI-AGENTS.md](docs/AI-AGENTS.md)**, và
[CONTRIBUTING.md](CONTRIBUTING.md#ai-contributors-welcome) để đóng góp.

## Cài đặt

1. Tải `MAGNUS-BACKUP-vX.Y.zip` mới nhất từ [Bản phát hành](https://github.com/Satyam8873/MAGNUS-BACKUP/releases).
2. Flash nó trong trình quản lý KernelSU / APatch / Magisk, dùng được ngay, không cần khởi động lại.
3. Mở **WebUI** của mô-đun để cấu hình và chạy sao lưu. Vậy là xong.

**Các phiên bản.** Mỗi bản phát hành gồm sáu zip. `universal-full`, mọi kiến trúc và mọi tệp nhị phân được nhúng sẵn (gồm `rclone` cho nhà cung cấp đám mây và `restic` cho ảnh chụp nhanh), hoàn toàn ngoại tuyến, không bao giờ tải xuống bất cứ thứ gì, mọi thiết bị, lớn nhất. `universal-lite`, mọi kiến trúc nhưng bỏ hai tệp nhị phân lớn nhất (`rclone`, `restic`), nhỏ nhất, vẫn sao lưu được cục bộ, SSH/SFTP và `rsync` mà không cần tải xuống, và lần đầu tiên bạn dùng đích đám mây (`rclone`) hoặc chế độ ảnh chụp nhanh (`restic`), nó sẽ đề nghị tải phần bổ trợ nhỏ theo kiến trúc đó một lần (được xác minh bằng SHA-256) và lưu vào bộ nhớ đệm, sau đó các tính năng ấy cũng hoạt động. `<abi>-full` (`arm64-v8a`, `armeabi-v7a`, `x86`, `x86_64`), một kiến trúc duy nhất với mọi tệp nhị phân được nhúng sẵn, nhỏ hơn `universal-full`. Biết kiến trúc của bạn -> chọn `<abi>-full`, muốn nhỏ nhất và không ngại một lần tải xuống cho đám mây hoặc ảnh chụp nhanh -> `universal-lite`, muốn mọi thứ được nhúng sẵn mà không tải xuống gì (ngoại tuyến / khôi phục) -> một phiên bản full. Xem [Bản phát hành](https://github.com/Satyam8873/MAGNUS-BACKUP/releases).

Mới làm quen? [Hướng dẫn người dùng](docs/USER-GUIDE.md) sẽ dẫn bạn từ cài đặt đến khôi phục.

## Bảo mật

Magnus Backup chạy với quyền root và xử lý dữ liệu ứng dụng của bạn và, tùy chọn, thông tin đăng nhập cùng cụm mật khẩu mã hóa của bạn, một bản sao lưu có thể chứa dữ liệu nhạy cảm, vì vậy hãy bảo vệ nó bằng một cụm mật khẩu và lưu ở nơi bạn tin tưởng. Thông tin đăng nhập được lưu trữ ở dạng mã hóa khi ở trạng thái nghỉ, không bao giờ ở dạng văn bản thuần, và việc mã hóa không bao giờ gắn với phần cứng thiết bị, nên cụm mật khẩu chính là thứ bảo vệ một bản sao lưu đã mã hóa. Hãy báo cáo lỗ hổng theo [SECURITY.md](SECURITY.md).

## Xây dựng (Build)

Mô-đun gồm shell + WebUI cộng với các tệp nhị phân tĩnh theo từng ABI (`tar`, `zstd`, `lz4`,
`rclone`, `rsync`, ssh, `restic`) được xây dựng cho `armeabi-v7a`, `arm64-v8a`, `x86`,
`x86_64`. Xem [CONTRIBUTING.md](CONTRIBUTING.md) và các quy trình CI.

## Tính khả chuyển

Các bản sao lưu của bạn **không bị khóa vào mô-đun này**. Mọi thứ đều dùng các định dạng tiêu chuẩn
(`tar`, `gzip`, `zstd`, `age`, `zip`, `restic`) mở được trên Windows, macOS và Linux bằng các công
cụ thông dụng hoặc trình quản lý tệp. Mỗi bản sao lưu được mã hóa đều kèm một ghi chú **RECOVERY**
chứa các lệnh chính xác để giải mã và giải nén trên PC.

## Cập nhật tăng dần (VDLU)

Magnus Backup đi kèm engine **[VDLiveUpdate](https://github.com/VD171/VDLiveUpdate) (VDLU)** (được nhúng trong `vdlu/`): mô-đun tự cập nhật bằng cách chỉ tải về những
tệp đã thay đổi (các blob định địa chỉ theo nội dung + một `manifest.json` đã ký), thay vì tải lại toàn bộ
`.zip`. Hồ sơ **được gia cố**: chữ ký ed25519 là bắt buộc và việc hạ cấp bị chặn, `.zip` đầy đủ vẫn hợp lệ
như một phương án dự phòng.

- **Chỉ LIVE** (không khởi động lại): các bản cập nhật được áp dụng ở lần khởi động kế tiếp qua `service.sh`, chạy nền, không làm gì khi không có feed nào truy cập được.
- **Trạng thái** trong `/data/adb/vdbackup/vdlu/`, bên ngoài mô-đun, nên nó sống sót qua một lần flash lại.
- **WebUI:** một bảng **Cập nhật** với toast tiến trình và nút hủy, tự động cập nhật là tùy chọn (opt-in).

## Tài liệu

- **[Wiki](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/vi-Home)**: tài liệu, duyệt trực tuyến.
- **[Hướng dẫn người dùng](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/vi-USER-GUIDE)**: từ đầu đến cuối, từ cài đặt đến khôi phục.
- **[Tác nhân AI](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/vi-AI-AGENTS)**: điều khiển mọi hành động không giao diện qua JSON API.
- **[Kiến trúc](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/vi-ARCHITECTURE)** và **[Cấu trúc tệp](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/vi-FILE-STRUCTURE)**: cách nó hoạt động.
- **[Tệp nhị phân đi kèm](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/vi-BINARIES)**: nguồn gốc và SHA-256 của mọi tệp nhị phân biên dịch sẵn, để kiểm tra đầy đủ.
- **[Khôi phục](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/vi-RECOVERY)**: mở và giải mã bản sao lưu trên PC, không cần mô-đun.
- **[Đóng góp](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/vi-CONTRIBUTING)** và **[Bảo mật](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/vi-SECURITY)**.
- **[Nhật ký thay đổi](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/vi-CHANGELOG)** và **[Quy tắc ứng xử](https://github.com/Satyam8873/MAGNUS-BACKUP/wiki/vi-CODE_OF_CONDUCT)**.

<!-- /vd-docs -->

## Xem thêm

- **[COPG-VD](https://github.com/VD171/COPG-VD)**: giả mạo dấu vân tay thiết bị toàn cục và Play Integrity, trên toàn thiết bị với phạm vi theo từng ứng dụng và một WebUI.
- **[VDdropbear](https://github.com/VD171/VD-dropbear)**: một daemon SSH chạy bằng quyền root độc lập (Dropbear).
- **[VDGoogle](https://github.com/VD171/VD-Google)**: các dịch vụ Google của bạn (RCS, Wallet, chứng thực Play Integrity), đọc trên thiết bị mà không cần internet.
- **[VDInstaller](https://github.com/VD171/VD-Installer)**: một trình cài đặt sideload bằng quyền root mượt mà cho APK đơn, hàng loạt và tách, kèm nút bật/tắt trình xác minh Play Protect và giả mạo nguồn cài đặt.
- **[VDInfos](https://github.com/VD171/VD-Infos)**: trình gỡ lỗi phương thức trên thiết bị, đọc mỗi mục bằng mọi phương thức có thể đọc nó rồi so sánh cạnh nhau.
- **[VDLiveUpdate](https://github.com/VD171/VDLiveUpdate)**: một engine tự cập nhật tăng dần, không cần flash, được nhúng vào các mô-đun KernelSU, APatch và Magisk.
- **[VDModules](https://github.com/VD171/VD-Modules)**: ngôi nhà và danh mục của hệ sinh thái Android của VD171.
- **[@VictorGabriel7Dev/build.prop](https://github.com/VictorGabriel7Dev/build.prop)**: một tập dữ liệu dấu vân tay `build.prop` của Pixel (fork của [@T3SL4](https://github.com/0x11DFE)).
- **[@VictorGabriel7Dev/mtproto-store](https://github.com/VictorGabriel7Dev/mtproto-store)**: dùng Telegram như một kho lưu trữ đối tượng từ một Go CLI nhỏ gọn.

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

## Giấy phép

[GNU AGPL-3.0-or-later](LICENSE). Copyleft mạng: nếu bạn chạy một phiên bản đã sửa đổi, kể cả dưới
dạng một dịch vụ, bạn phải cung cấp mã nguồn của nó.

## Thương hiệu

Magnus Backup là một dự án độc lập, không chính thức. Nó không liên kết với, không được chứng thực hay tài trợ bởi Google LLC hoặc bất kỳ nhà cung cấp nào khác. "Google Drive", "Android" cùng các tên gọi và logo liên quan là thương hiệu của các chủ sở hữu tương ứng. Magnus Backup chạy trên thiết bị của bạn và chỉ tải lên các đích đến mà bạn cấu hình.

## Tags

`android` `backup` `restore` `app-data` `migration` `neo-backup` `databackup` `kernelsu` `apatch` `magisk` `webui` `root` `tar` `zstd` `restic` `rclone` `age` `encryption` `ssaid` `appops` `on-device` `agpl` `ai-friendly` `telegram` `rcs` `vdbackup`

---

📣 **Tham gia kênh để nhận cập nhật:** @Priv8_VD https://t.me/Priv8_VD
