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

> **Languages:** [English](../AI-AGENTS.md) · [العربية](../ar/AI-AGENTS.md) · [Čeština](../cs/AI-AGENTS.md) · [Deutsch](../de/AI-AGENTS.md) · [Español](../es/AI-AGENTS.md) · [فارسی](../fa/AI-AGENTS.md) · [Français](../fr/AI-AGENTS.md) · [हिन्दी](../hi/AI-AGENTS.md) · [Bahasa Indonesia](../id/AI-AGENTS.md) · [Italiano](../it/AI-AGENTS.md) · [日本語](../ja/AI-AGENTS.md) · 한국어 · [Nederlands](../nl/AI-AGENTS.md) · [Polski](../pl/AI-AGENTS.md) · [Português](../pt/AI-AGENTS.md) · [Русский](../ru/AI-AGENTS.md) · [Svenska](../sv/AI-AGENTS.md) · [ไทย](../th/AI-AGENTS.md) · [Türkçe](../tr/AI-AGENTS.md) · [Українська](../uk/AI-AGENTS.md) · [Tiếng Việt](../vi/AI-AGENTS.md) · [中文](../zh/AI-AGENTS.md)

---

# AI 에이전트에서 Magnus Backup 구동하기

Magnus Backup은 AI 어시스턴트나 에이전트가 사람이 WebUI로 하는 것과 똑같이, 모듈의 **모든**
콘텐츠와 동작을 헤드리스로 관리할 수 있도록 만들어졌습니다. WebUI는 작은 JSON API의 한
클라이언트일 뿐이며, 당신의 에이전트는 또 다른 클라이언트입니다. API를 사용하고, WebUI를
스크래핑하지 마세요.

## 계약

모든 것은 기기에서 root로 실행되는 하나의 진입점을 통합니다:

```
sh /data/adb/modules/vdbackup/scripts/helper.sh <verb> <base64(JSON-args)>
```

- 인자는 단일 JSON 객체이며, **base64로 인코딩**되어 하나의 argv 토큰으로 전달됩니다.
- 명령은 stdout에 **하나의 JSON 객체**를 출력합니다: `{"ok":true,...}` 또는
  `{"ok":false,"code":"ERR_...","message":"..."}`. 이를 파싱하고, 절대 텍스트를 스크래핑하지 마세요.
- 긴 작업(`backup`, `restore`, `import`, `backup-batch`, `restore-batch`, `config-export`, `config-import`)은 즉시 `{"ok":true,"opid":"..."}`를 반환하고
  **분리된(detached)** 상태로 실행됩니다(호출자/WebUI가 사라져도 살아남습니다). 그 진행
  상황을 폴링하세요. 호출이 반환되었다고 해서 끝난 것이 아닙니다.
- `progress`와 `cancel`은 JSON 객체가 아니라 **원시 opid 문자열의 base64**를 받습니다.

셸에서 쓸 작은 헬퍼:

```sh
b64() { printf '%s' "$1" | base64 -w0; }
H=/data/adb/modules/vdbackup/scripts/helper.sh
sh "$H" backup "$(b64 '{"package":"com.example.app","mode":"full"}')"
```

워크스테이션에서 구동하려면, 기기로 향하는 평소의 root 채널(root로 실행되는 adb shell이나
SSH-to-root 설정)을 통해 그 명령을 실행하세요. 모듈은 바이너리를 번들로 제공하므로, 한번
설치되면 로컬 백업/복원에는 **인터넷이 필요 없습니다**. 클라우드 대상(`rclone`/`restic`/ssh)만
네트워크와 통신합니다.

## 동사(Verb)

| Verb | Args (JSON) | Returns |
|------|-------------|---------|
| `ping` | `{}` | `{ok,version,abi}` |
| `overview` | `{user?}` | `{ok:true,apps,instances,path_backups,jobs,backups_size,free,total}` 개수(크기는 바이트 단위): 백업이 있는 앱, 전체 백업 인스턴스, 독립 path 백업, 예약 작업, 전체 백업 크기, 그리고 백업 파일 시스템의 여유/전체. 비 detached이며 즉시 반환, WebUI 홈 개요에서 사용. |
| `config-get` | `{}` | `{ok,config}` |
| `config-set` | config 객체 (또는 `{key,value}`) | `{ok}` |
| `keygen` | `{}` | 암호화용 `age` 키쌍을 생성 |
| `list-apps` | `{user?}` | `{ok,apps:[{package,label,system,versionCode}]}` (dex, shell 폴백) |
| `label` | `{package,user?}` | `{ok,label}` (실제 현지화된 앱 이름, 컨텍스트 무관) |
| `icon` | `{package,user?,vc?}` | `{ok,package,icon}` (base64 PNG, package+`vc`별 캐시) |
| `backup` | 아래 참고 | `{ok,opid}` (detached) |
| `restore` | 아래 참고 | `{ok,opid}` (detached) |
| `import` | `{from,ref,password,ssaid,user}` | `{ok,opid}` (detached) |
| `import-scan` | `{from,path}` | `{ok,backups:[...]}` |
| `progress` | base64(opid) | 실시간 `progress-<opid>.json` |
| `cancel` | base64(opid) | `{ok,cancelled}` |
| `list-ops` | `{}` | `{ok,ops:[...]}` (재연결 후 다시 붙기) |
| `list-apps`/`icons` | `{user?}` / `{user?,items:[{package,vc}]}` | 앱 목록 / 일괄 base64 아이콘 |
| `list-backups` | `{package?}` | `{ok,backups:[{ref,package,label,versionName,versionCode,created_at,mode,note,tags,encrypted,locked,items}]}` (`encrypted` = 메타데이터가 봉인됨, `locked` = 암호화되어 있고 이 기기가 목록 스텁조차 읽을 수 없음, 예: 다른 기기에서 온 백업, 그래도 암호문으로 복원됩니다) |
| `note-set` | `{ref,note?,tags?}` | `{ok}` 백업의 사용자 지정 이름(`note`)과 자유 `tags`를 설정하거나 지웁니다. 백업과 함께 이동하는 사이드카에 저장되며 `list-backups`에서 검색할 수 있습니다. |
| `list-users` | `{}` | `{ok,users:[{id,name}]}` 기기의 Android 사용자(멀티 유저). |
| `list-dirs` | `{path, files?}` | `{ok,path,parent,dirs:[...],files?:[...]}` 경로의 하위 디렉터리(파일/폴더 선택기); 파일을 선택하는 입력을 위해 `files:true`를 전달하면 파일도 함께 나열합니다. |
| `make-dir` | `{path, name}` | `{ok,path}` 저장소 경로에 하위 폴더를 만듭니다(선택기의 새 폴더 동작); 저장소로 제한되며 슬래시가 포함된 이름은 거부합니다. |
| `path-list` | `{user?}` | `{ok,backups:[...]}` 독립 폴더/파일 백업. |
| `provenance` | `{}` | 번들 바이너리 감사 매니페스트 (`PROVENANCE.json`). |
| `backup-info` | `{ref}` | `{ok,...}` 한 백업의 전체 세부 정보 (버전, 설치 출처, 상태, 날짜, 모드, 크기, 항목, 권한 개수, 기기); 암호화된 백업의 경우 스텁 수준 필드만 포함하여 `encrypted:true`를 반환합니다 (전체 세부 정보는 봉인되어 있으며 암호문과 함께 복원 시 확인됩니다) |
| `backup-icon` | `{ref}` | `{ok,icon}` 매니페스트에서 가져온 base64 PNG (앱이 제거된 경우에도 동작) |
| `delete-backup` | `{ref}` | `{ok,deleted}` (ref는 backups 디렉터리 아래여야 함) |
| `prune` | `{package,user?,keep}` | `{ok,pruned:[...]}` 패키지의 최신 N개 유지 |
| `log-read` | `{limit?}` | `{ok,entries:[...]}` 감사 로그, 최신순 |
| `log-export` | `{user?}` | `{ok:true,path}` (백업 디렉터리 아래에 기록된 `.txt`의 절대 경로) 또는 `{ok:false,code:"ERR_LOG_EXPORT"}`. 활동 로그(`audit.jsonl`)와 짧은 빌드/기기 헤더를 사용자가 볼 수 있는 단일 텍스트 파일로 기록하여 버그 리포트에 첨부할 수 있게 합니다. 비 detached이며 즉시 반환. |
| `special-categories` | `{}` | `{ok,categories:[{id,available}]}` (messages/contacts/wifi/bluetooth/calendar/wallpaper/dns/system_settings) |
| `special-backup` | `{categories,compression?,password?,portable?}` | `{ok,opid}` 시스템 전역 백업 (detached) |
| `special-restore` | `{ref,confirm:true,categories?,password?}` | `{ok,opid}` (재부팅 필요, `confirm`이 이를 막음) |
| `special-list` | `{}` | `{ok,backups:[{ref,created_at,categories}]}` |
| `path-backup` | `{path,compression?,password?}` | `{ok,opid}` 임의의 절대 경로를 `.paths/` 아래에 `tar.zst`+`manifest.json`로 백업 (detached) |
| `path-restore` | `{ref,confirm:true,password?}` | `{ok,opid}` 경로 백업을 원래 위치로 복원 (`confirm`이 이를 막음, detached) |
| `adb-list` | `{path?}` | `{ok,entries:[{name,type,size,has_children}]}` /data/adb 트리의 한 지연 레벨 (기본 `/data/adb`), 선택기용. |
| `adb-du` | `{path}` | `{ok,size}` /data/adb 하위 트리 하나의 재귀적 바이트 크기, 요청 시. |
| `adb-backup` | `{paths?,exclude?,compression?,encrypt_data?,password?}` | `{ok,opid}` /data/adb 백업, 전체 (`paths` 생략) 또는 선택한 하위 경로, 파일별 SELinux/소유자 충실도로, `.adb/` 아래 (detached) |
| `adb-restore` | `{ref,paths?,confirm:true,password?}` | `{ok,opid}` /data/adb 백업을 살아 있는 트리 위에 복원, 전체 또는 선택한 하위 경로, 각 파일의 컨텍스트를 유지하며 (전면적 chcon은 절대 아님), `confirm`이 이를 막음 (detached) |
| `adb-backups` | `{}` | `{ok,backups:[{ref,created_at,mode,paths,encryption}]}` /data/adb 파일 시스템 백업. |
| `adb-index` | `{ref}` | `{ok,lines:[...]}` 백업의 저장된 상세 파일 목록, 복원 트리 선택기용. |
| `sysmount-status` | `{}` | `{ok,nomount,nm,ksu,live_capable}` |
| `sysmount-add` / `sysmount-del` / `sysmount-list` | `{package,priv?,force?}` | 설치된 앱을 시스템 앱으로 마운트 (시스템리스 서브모듈, NoMount로 라이브, 아니면 다음 부팅 시); `priv:true`는 `/system/priv-app`에서 제공하고 privapp-permissions 허용 목록을 자동으로 기록합니다. 패키지가 이미 마운트되어 있으면 `ERR_ALREADY_MOUNTED`(`by`와 `sub` 포함)를 반환합니다; `force:true`를 전달하면 교체합니다. |
| `sysmount-verify` | `{package?}` | `{ok,verifies:[{package,sub,ctx_ok,mounted_system,reboot_pending,healthy}]}` 각 마운트의 상태 (전체 또는 하나): `ctx_ok`는 PMS가 필요로 하는 SELinux `system_file` 레이블, `mounted_system`은 PMS가 이미 `/system`에서 제공하는지 여부, `reboot_pending`은 재부팅 대기 중인지. 설치 출처(단서)는 `install-source-status`가 확인한다 |
| `sysmount-gc` | `{}` | `{ok,container_removed}` 자가 치유: 마운트가 남아 있지 않으면 마운트 컨테이너를 제거한다 (예: 사용자가 마운트된 앱을 수동으로 삭제한 경우). 부팅 시 실행되며 UI에서 호출할 수 있다 |
| `hma-status` | `{packages:[...]}` | `{ok,hma_installed,config,results:[{package,hidden}]}` 읽기 전용: 주어진 패키지가 HMA-OSS에서 숨겨지도록 구성되어 있는가? 패키지는 라이브 구성의 블랙리스트 템플릿 `appList`나 대상별 `extraAppList` 중 하나에 있으면 `hidden`이다. HMA-OSS를 절대 변경하지 않으며(숨기는 일은 사용자 몫으로 남는다); 작동시키기 위해서가 아니라 확인하고 상기시키기 위해 쓰인다 |
| `sysmount-migrate` | `{}` | `{ok,migrated}` 일회성, 멱등: 기존 도구별 모듈에서 공유 플릿 모듈 `vdsysmount`로 마운트를 옮긴다 (두 VD 모듈 모두 여기에 마운트한다). NoMount 전환은 라이브로 일어나며; 오버레이 메타모듈이 다음 재부팅에서 이어받는다 (기존 모듈은 제거 대상으로 태그된다). 부팅 시 실행된다 |

> 시스템 앱 마운트는 공유 플릿 모듈 `/data/adb/modules/vdsysmount`에 존재한다 (먼저 마운트하는 VD 모듈이 바이트 단위로 동일하게 시드하는 중립 페이로드 모듈). 각 마운트의 출처는 `vdsysmount/.vdmeta/<sub>/<pkg>` 아래 (오버레이된 `system/` 트리 바깥) 에 보관되며, 어느 도구에서든 마운트가 하나도 남지 않으면 모듈은 스스로 파괴된다.
| `sysmount-apk` | `{apk,splits?,priv?,package?,force?}` | 사이드로드한 APK 파일을 먼저 설치하지 않고 바로 시스템 앱으로 마운트한다 (`splits`는 base와 함께 마운트되는 split-APK 경로 배열; `force:true`는 기존 마운트를 교체하고, 그렇지 않으면 `by`와 `sub`를 포함해 `ERR_ALREADY_MOUNTED`를 반환한다) (pm-install 없음, /data 항목 없음); 새 마운트는 설치 출처를 기록하지 않으므로 기본 내장된 것처럼 보인다; `priv:true`는 `/system/priv-app`에서 제공하지만 privapp-permissions 허용 목록을 자동 생성하지는 않는다 (패키지가 먼저 설치되지 않음); 마운트 폴더는 `package`가 주어지면 그 이름으로, 아니면 APK basename으로 명명된다. `{ok,folder,location,live,reboot_needed,hide_hint}`를 반환한다; `hide_hint`는 새 시스템 앱을 HMA-OSS로, 그 마운트 경로를 SUSFS로 숨기도록 제안할 것을 UI에 요청한다 |
| `install-source-status` | `{package}` | `{ok,installer,initiating,originating,package_source,system,system_mounted,is_tell}` 앱의 실시간 설치 출처와 그것이 단서인지 여부(여전히 스토어 설치자를 지닌 시스템 앱); 읽기 전용이며 모든 사용자에게 동일 |
| `install-source` | `{package,mode:"clear"\|"store",installer?}` | `{ok,opid}` 설치된 앱의 기록된 설치 출처를 설정하거나 지웁니다 (detached). `clear`는 시스템 앱처럼 보이게 만들고, `store`는 installer와 초기 패키지를 Play Store로 설정합니다. 패키지 데이터베이스가 먼저 백업됩니다; 재부팅 후에 적용 |
| `companion-status` / `companion-install` | `{}` | Google Drive 컴패니언 상태 / 온디맨드 설치 |
| `telegram-check` | `{}` | Telegram 세션 상태 (`user`가 null = 미로그인) |
| `telegram-send-code` / `telegram-sign-in` | `{phone}` / `{phone,code,password?}` | Telegram 로그인, 계정에 2FA가 있고 `password`가 없으면 `sign-in`이 `2FA_REQUIRED` 반환 |
| `telegram-logout` | `{}` | Telegram 세션 종료 |
| `telegram-list` | `{}` | Telegram 채널의 백업 (이름 `<pkg>__<ts>_<vc>.vdb.tar`) |
| `telegram-pull` | `{message_id,name}` | `{ok,opid}` Telegram 백업을 로컬 저장소로 다운로드(detached), 이후 일반 `restore` 흐름으로 복원 |
| `telegram-delete` | `{message_id}` | `{ok,deleted:[...]}` `message_id`로 Telegram 채널에서 백업 삭제 (일괄: 쉼표 구분) |
| `rclone-list` | `{dest}` | `{ok,dest,backups:[{dest,rref,package,tsvc}]}` rclone 대상에 원격 전용으로 저장된 Full 백업 (`dest`는 대상 id, `rref`는 `<pkg>/<ts_vc>`) |
| `rclone-pull` | `{dest,rref}` | `{ok,opid}` 원격 전용으로 저장된 rclone 백업을 로컬 저장소로 다운로드(detached), 이후 일반 `restore` 흐름으로 복원 |
| `rclone-delete` | `{dest,rref}` | `{ok,deleted}` rclone 원격에서 백업 하나 삭제, `rref`는 정확히 `<pkg>/<ts_vc>`여야 함 |
| `dests-list` / `dest-add` / `dest-test` / `dest-del` | `{id,type,...}` | 대상 관리 |
| `remote-add` / `remote-list` / `remote-del` | `{name,backend,params:{...}}` | rclone 원격 관리 (`type:"rclone"` 대상이 가리키는 `rclone.conf` 항목을 생성), `backend`는 임의의 rclone backend일 수 있으며 화이트리스트가 없음 |
| `remote-authorize` | `{backend}` | `{ok:true,url}` (엔진이 Android VIEW 인텐트를 통해 해당 동의 URL을 이미 휴대폰 브라우저에서 열었음) 또는 `{ok:false,code:"ERR_AUTHORIZE"}`. 기기 내 OAuth를 위해 로컬 콜백 서버(`127.0.0.1:53682`)에서 `rclone authorize <backend>`를 실행. |
| `remote-authorize-poll` | `{}` | 대기 중에는 `{ok:true,done:false,url}`, 사용자가 동의하면 `{ok:true,done:true,token}`(`remote-add`에 전달할 `token`), 또는 `{ok:false,code:"ERR_AUTHORIZE"}`. |
| `remote-authorize-cancel` | `{}` | `{ok:true,cancelled:true}`, 대기 중인 인가를 중지. |
| `cloud-status` | `{}` | `{ok,rclone,restic,fetchable,size}` (`rclone`/`restic` 바이너리가 있는지, 이 `lite` 에디션이 그것들을 가져올 수 있는지, 다운로드 크기(바이트)) |
| `cloud-fetch` | `{}` | `{ok,opid}` (detached) `lite` 에디션에서 `rclone`/`restic` 애드온을 다운로드+검증+설치 |
| `schedule-set` / `schedule-list` / `schedule-delete` | 아래 참고 | 예약 작업 (백업 또는 복원, 단일 앱, 집합, 또는 모든 앱 대상) |
| `scheduler-tick` | `{}` | 실행 예정인 작업을 수행하고 보존 정책을 적용하며 자동 백업 관찰자를 실행 (부팅 하트비트가 호출) |
| `update-check` | `{}` | `{ok,current_version,current_code,latest_version,latest_code,update_available,zipUrl,changelog,notes}` (detached 아님, 즉시 반환, 실패 시 `ERR_UPDATE_CHECK`, 아래 참고) |
| `backup-batch` | `{packages:[...], ...backup args}` | `{ok,opid}` (detached) 여러 앱을 하나의 분리된 작업으로 백업합니다. 진행 상태에 `n`/`of`가 포함됩니다. 앱별 실패가 배치를 멈추지 않습니다. |
| `restore-batch` | `{refs:[...], ...restore args}` | `{ok,opid}` (detached) 여러 백업을 하나의 분리된 작업으로 복원합니다. 진행 상태에 `n`/`of`가 포함됩니다. 앱별 실패가 배치를 멈추지 않습니다. |
| `list-volumes` | `{}` | `{ok,volumes:[{path,removable,id?}]}` 폴더 선택기용 저장소 볼륨: 내부 및 이동식 SD 카드/USB. |
| `config-export` | `{password}` | `{ok,opid}` (detached) 구성, 작업, 대상, 자격 증명, 키를 백업 폴더 아래 하나의 암호문 암호화 파일로 내보냅니다. |
| `config-import` | `{ref,password}` | `{ok,opid}` (detached) 내보낸 구성 파일을 이 기기에 다시 병합합니다(절대 무작정 덮어쓰지 않음). |
| `config-exports` | `{}` | `{ok,exports:[{ref,name,size}]}` 가져올 수 있는 암호화된 구성 파일을 나열합니다. |
| `wipe-credentials` | `{}` | `{ok,wiped}` 저장된 원격 비밀번호와 기기 암호화 키를 제거합니다. 대상, 작업, 백업은 유지됩니다. |
| `log-prune` | `{}` | `{ok}` 오래전에 완료된 작업 로그를 정리하고 감사 추적을 제한하며 오래된 아이콘을 제거합니다(부팅 서비스가 호출). |
| `sanitize` | `{}` | `{ok}` 모든 Android 사용자에서 백업 폴더의 가시성(0755)을 다시 적용하여, 원시 root 복사본이나 v1.03.2 이전 백업이 소유자 전용으로 남긴 폴더를 파일 관리자가 열 수 있게 합니다. |
| `boot-sweep` | `{}` | `{ok,reaped}` 중단되었거나 강제 종료된 백업의 잔여물을 수거합니다(부팅 서비스가 호출). 실패하거나 취소된 백업은 이미 자체 worker가 정리합니다. |

### `progress` 필드

`progress`를 폴링하면 해당 작업의 실시간 `progress-<opid>.json`이 반환됩니다. 다음 필드는
**항상 존재**합니다:

| 필드 | 타입 | 의미 |
|-------|------|---------|
| `opid` | string | 작업 id |
| `percent` | int | 0-100 진행률 |
| `phase` | string | 현재 단계 라벨 |
| `item` | string | 현재 처리 중인 item 타입 |
| `done` | bool | 종단 기록(finish / dry-run / restore-test)에서 true |

실행 중인 작업은 다음의 **선택적(optional)** 실시간 필드도 가질 수 있습니다. 알 수 없을 때는
없거나 비어 있으며, **종단 기록(finish / dry-run / restore-test)에서는 생략**됩니다:

| 필드 | 타입 | 의미 |
|-------|------|---------|
| `rate` | string | 전송 속도, 예: `"4.2 MiB/s"` (빈 값 = 알 수 없음) |
| `eta` | string | 예상 남은 시간, 예: `"1m12s"` (빈 값 = 알 수 없음) |
| `n` | int | 현재 item 인덱스 (0 = 알 수 없음) |
| `of` | int | 전체 item 개수 (0 = 알 수 없음) |
| `cur` | string | 현재 item 이름 (빈 값 = 없음) |

클라우드 전송은 `rate`/`eta`를 채웁니다(percent는 rclone에서 옴). 로컬 Full 백업은
`n`/`of`/`cur`를 채웁니다. 단계 라벨에는 체크섬 봉인 단계 **`verified`**, 그리고 클라우드 전송의
경우 **`transfer`** 및 **`mirror <item>`**가 포함됩니다.

### `backup` 인자

```json
{
  "package": "com.example.app",
  "user": 0,
  "mode": "full",                 // full | snapshot | mirror
  "compression": "zstd:10",       // none | lz4 | zstd[:N] | gzip
  "items": ["apk","data","data_de","obb","external","media"],
  "encrypt_data": false,
  "encrypt_apk": false,
  "dest": "local",                // local | <destination id>
  "verify": true,                 // re-hash each archive vs the manifest (default on for Full)
  "dry_run": false,               // true = report a size plan, write nothing
  "ssaid": false,                 // OPT-IN, see below
  "manual": false                 // true = single interactive backup, keeps these exact items;
                                  // omit/false lets config.app_items (a per-app item map) override
                                  // the set on bulk, auto and scheduled runs
}
```

`restore`/`import`은 `{ref}`(백업 디렉터리 / 스캔 ref)를 받습니다. `restore`는 추가로 다음도
받습니다: `"items"`(복원할 백업 항목 유형의 부분집합, 전부면 생략), `"test": true`(임시
디렉터리로 추출해 검증하며, 실제 앱은 건드리지 않음), snapshot/mirror를 위한 `"mode"`, 암호화된
백업을 위한 `"password"`, `"ssaid"`(옵트인), 그리고 설치 출처 옵션인 `"spoof_installer"`(기본값은
config에서, 설치 시점에 installer를 Play Store로 설정)와 `"deep_spoof": true`(고급 옵트인, 패키지
데이터베이스를 편집해 초기 패키지와 패키지 출처까지 위조하며, 재부팅 후에 적용), `"as_system": true`(백업된 APK를 설치하는 대신 시스템 앱으로 마운트합니다. 앱은 다음 재부팅 시 시스템 앱이 되며, 그때 부팅 훅이 백업된 데이터를 data-only 복원으로 적용합니다. 암호화된 데이터는 지연되지 않고 재부팅 후에 수동으로 복원됩니다), 그리고 `"data_only": true`(이미 존재하는 앱에 데이터만 복원하며, 그 부팅 훅이 사용합니다). `sysrestore-sweep`은 바로 그 부팅 훅입니다(부팅 시 service.sh에서 실행되며, 앱이 uid를 얻으면 대기 중인 restore-as-system을 각각 적용합니다). `import`은
`"from": "neo" | "databackup"`을 받고, 암호화된 Neo 백업의 경우 `"password"`를 받습니다.

### `schedule-set` 인자

예약 작업은 **하나의** 대상과 **동작**을 고릅니다:

```json
{
  "id": "nightly-games",
  "action": "backup",             // "backup" (기본값) | "restore"
  "package": "com.example.app",   // 단일 앱   (또는)
  "packages": ["com.a","com.b"],  // 앱 집합   (또는)
  "all": true,                    // 모든 앱, 제외 앱 목록 제외
  "user": 0,                      // 백업할 Android 사용자 1명 (기본값 0, 소유자)
  "users": "all",                 // 또는 여러 사용자: "all" (실행 시점의 모든 사용자) | [0, 10]
  "cron": "daily",                // hourly | daily | weekly
  "at": "02:30",                  // HH:MM
  "mode": "full",
  "dest": "local",
  "keep": 5,
  "items": ["apk","data"],
  "require_wifi": false,          // 게이트: Wi-Fi일 때만 실행
  "require_charging": false,      // 게이트: 충전 중일 때만 실행
  "min_battery": 0,               // 게이트: 이 배터리 % 이상일 때만 실행 (0-100)
  "days": [1,2,3,4,5]             // 게이트: 이 요일에만 실행 (0=일요일)
}
```

대상으로 `package`, `packages`, `all` 중 정확히 **하나**를 지정하세요. `backup` 작업은 평소의
`mode`/`dest`/`keep`/`items`를 유지합니다. `restore` 작업(`action: "restore"`)은 각 대상 앱의
**가장 최근** 백업(또는 명시적 `ref`)을 복원하며 **매 실행마다 앱의 현재 데이터를 덮어씁니다** -
이는 의도적이고 옵트인이므로, 사용자의 직접 요청이 있을 때만 설정하세요.

사용자는 `user`(단일 Android 사용자 id, 기본값 0, 소유자) 또는 `users`(id의 배열, 또는 실행 시점에 존재하는
모든 사용자를 포함하는 문자열 `"all"`)로 지정합니다. 그래서 나중에 추가된 직장 프로필도 여전히 백업됩니다.
작업은 사용자마다 한 번씩 백업을 실행하며, 두 필드 중 어느 것도 주지 않으면 소유자(사용자 0)를 사용합니다.

### 스케줄러 게이팅

스케줄된 작업은 **선택적 게이트 조건(gate conditions)**을 가질 수 있습니다. 실행 예정인 작업의
게이트가 충족되지 않으면, 그 작업은 **건너뛰어지고 스케줄을 진행하지 않은 채 다음 tick에서
재시도**됩니다(그 `last_run`이 기록되지 않으므로, 조건이 충족되는 즉시 발화합니다):

| 필드 | 타입 | 게이트 |
|-------|------|------|
| `require_wifi` | bool | Wi-Fi일 때만 실행 |
| `require_charging` | bool | 충전 중일 때만 실행 |
| `min_battery` | int (0-100) | 이 배터리 수준 이상일 때만 실행 |
| `days` | array of int (0-6, 0=일요일) | 이 요일에만 실행 |

이에 더해 최소한의 **열 안전(thermal safety)** 검사가 항상 적용됩니다: 기기가 위험할 정도로
뜨거운 동안에는 스케줄된 작업이 건너뛰어집니다. 모든 게이트에 의한 건너뜀은
`wifi` / `charging` / `battery` / `days` / `thermal` 중 하나의 `reason`과 함께
`op:"scheduler-gated"`로 audit trail에 기록됩니다.

### 배치 안정성

배치(`packages`가 있는 `backup`, `refs`가 있는 `restore`)는 각 앱을 자체 서브셸에서 실행하므로, 한 앱이 나머지를 망가뜨릴 수 없습니다:

- **`batch_app_timeout`**(설정, 초, 기본값 `1800`, `0`이면 비활성화): 앱이 이보다 오래 걸리면 해당 프로세스 트리가 종료되고 `ERR_TIMEOUT`으로 기록되며 배치가 계속되므로, 멈춘 앱 하나가 전체 실행을 절대 멈추지 않습니다.
- **부분 결과**: 종료 기록에는 `ok`, `of` 중 `n`, 실패 이유를 나타내는 `fails` 집계 `{code:count}`(예: `{"ERR_NO_SPACE":24}`), 그리고 `free`(백업 파일 시스템의 남은 바이트)가 포함됩니다. 부분 배치는 `ERR_BATCH_PARTIAL`이며, 원인 불명의 오류가 아닙니다.
- **열 페이싱**(설정 `thermal_throttle`, 기본 켜짐): 앱 사이에 기기가 뜨거우면 워커가 식히기 위해 일시정지하고 `cooling` 진행 단계를 내보내므로, 긴 실행이 기기를 과열시키지 않습니다.
- **실행 전 공간 추정**(설정 `space_preflight`, 기본 켜짐): 로컬 대상으로의 배치 전에 선택한 앱의 비압축 크기가 합산됩니다. 이미 대상의 여유 공간을 초과하면 배치는 디스크를 절반만 채우는 대신 `ERR_NO_SPACE`(그리고 `need` 필드)로 미리 멈춥니다. 스트리밍 원격 대상에서는 건너뜁니다.

### `remote-add` 인자

클라우드 대상은 `rclone` 원격을 지정하는 `type:"rclone"` 대상입니다. 먼저 `remote-add`로 그
원격을 생성하세요. `backend`는 **임의의 rclone backend**일 수 있으며 화이트리스트가 없습니다.
`remote-add`는 임의의 backend 이름(`dropbox`, `onedrive`, `box`, `pcloud`, `mega`, `b2`, `s3`,
`sftp`, `smb`, `webdav`, `ftp`, `drive` 및 rclone이 지원하는 그 밖의 약 70가지)을 받아들이며,
`params`는 `key=value` 쌍으로 `rclone` 설정에 그대로 전달됩니다. 비밀번호 필드는 평문이 아니라
난독화되어 저장됩니다. 일반적인 backend와 그 `params`:

```
sftp   : host, port, user, pass           smb  : host, port, user, pass
ftp    : host, port, user, pass           webdav: url, vendor, user, pass
s3     : provider, access_key_id, secret_access_key, endpoint, region
drive  : token, scope                     (token = output of `rclone authorize "drive"`)
```

**기기 내 OAuth(PC 불필요).** 브라우저 로그인이 필요한 backend(Google Drive, Dropbox, OneDrive,
Box, pCloud)는 데스크톱이나 수동으로 붙여넣는 token이 필요 없습니다. `remote-authorize`를
`{backend}`로 호출하세요: 엔진이 로컬 콜백 서버(`127.0.0.1:53682`)에 대해 `rclone authorize
<backend>`를 실행하고 Android VIEW 인텐트를 통해 제공자의 동의 페이지를 휴대폰 자체 브라우저에서
열며 `{ok:true,url}`(또는 `{ok:false,code:"ERR_AUTHORIZE"}`)을 반환합니다. `remote-authorize-poll`
(`{}`)을 폴링하면 대기 중에는 `{ok:true,done:false,url}`을, 사용자가 승인하면
`{ok:true,done:true,token}`을 반환합니다, 그 `token`을 `remote-add`에 전달하세요.
`remote-authorize-cancel`(`{}`)은 대기 중인 인가를 중지합니다(`{ok:true,cancelled:true}`). 아무
컴퓨터에서나 `rclone authorize "<backend>"`의 출력을 수동으로 붙여넣는 방법도 폴백으로 계속
지원됩니다.

Google Drive에는 두 가지 경로가 있습니다: 이 `drive` 원격(Google Cloud 프로젝트가 필요 없고
rclone 자체 OAuth를 사용, `remote-authorize`로 기기에서 인가하거나, 아무 컴퓨터에서
`rclone authorize "drive"`를 한 번 실행하고 토큰을 전달)이나, 옵트인 방식의 컴패니언 앱(당신
소유의 OAuth client id). 둘 다 결국 평범한 대상으로 귀결됩니다.

### 네트워크 정책

config 필드 `network_policy`는 클라우드 전송이 어떤 연결을 사용할 수 있는지 제어합니다:
`any`(기본), `wifi`, `mobile`. `config-set`으로 설정합니다. `wifi`나 `mobile`일 때, 모든
클라우드 전송(Full `rclone`/Drive 업로드, Mirror 동기화, 원격 `restic` 스냅샷 백업/복원,
Mirror 복원)은 먼저 활성 전송 수단을 확인하고, 일치하지 않으면 `ERR_NET_POLICY`로 중단합니다
- 수동 작업과 예약 작업 모두에 해당합니다. 로컬 대상은 절대 제한되지 않습니다.

### 클라우드 무결성과 쿼터

- **체크섬 봉인(클라우드)** 클라우드 복사가 성공한 후, 엔진은 원격 체크섬 검사(`rclone check`)를
  실행합니다. 불일치는 그 작업을 `ERR_VERIFY`로 실패시킵니다. 로컬 측과 공통 해시가 없는 백엔드는
  건너뜁니다(실패가 아닙니다).
- **쿼터 검사(클라우드, Full 모드)** `rclone` 원격으로의 Full 모드 업로드 전에, 엔진은 원격의
  여유 공간을 조회하고(`rclone about --json`), 백업이 들어가지 않으면 `ERR_QUOTA`로 거부합니다.
  쿼터 정보를 보고하지 않는 원격은 건너뜁니다. Mirror 모드는 델타 동기화이므로 예외입니다.

### 클라우드 바이너리 (`lite` 에디션)

`full` 에디션은 모든 바이너리를 번들하며 네트워크가 전혀 필요 없습니다. `lite` 에디션은 가장 큰 두
개, `rclone`과 `restic`을 생략하고, 클라우드 또는 snapshot 작업을 처음 실행할 때 온디맨드로
가져옵니다. `cloud-status`는 그것들이 이미 있는지, 이 에디션이 가져올 수 있는지, 그리고 다운로드
크기(바이트)를 보고합니다. `cloud-fetch`는 **detached**로 실행됩니다(그 `opid`로 `progress`를
폴링하세요). 아키텍처별 `rclone`+`restic` 애드온을 다운로드하고, 모듈에 구워진 SHA-256과 대조해
검증한 뒤, 런타임 캐시에 설치합니다. 진행 단계는 `downloading`, `verifying`, `installing`이며,
최종 코드는 성공 시 `ERR_NONE`, 실패 시 `ERR_FETCH`(다운로드 실패) / `ERR_FETCH_VERIFY`(체크섬
불일치, 폐기)입니다. `full` 에디션에서는 불필요합니다. `lite` 에디션에서 바이너리가 있기 전에
클라우드 또는 snapshot 대상으로 `backup`/`restore`를 하면 `ERR_CLOUD_FETCHABLE`로 실패합니다.
클라이언트는 `cloud-fetch` 실행을 제안한 뒤 다시 시도해야 합니다.

### 특수 백업 범주

`special-categories`는 기기에 어떤 시스템 전역 범주가 있는지 보고하고, `special-backup`은
`categories`로 전달한 것을 캡처하며, `special-restore`는 그것들을 다시 적용합니다. 범주는
다음과 같습니다:

| 범주 | 무엇인지 | 복원 동작 |
|------|-----------|-----------|
| `messages` | SMS/MMS | provider 교체 (지우기 + 추출) |
| `rcs` | RCS 채팅 (Google Messages, `bugle_db`), `rcs.json`으로도 이식 가능하게 내보냄 | 앱 데이터 교체 (삭제 + 추출), 같은 기기 |
| `contacts` | 연락처와 통화 기록 | provider 교체 (지우기 + 추출) |
| `wifi` | 저장된 Wi-Fi 네트워크 | provider 교체 (지우기 + 추출) |
| `bluetooth` | Bluetooth 페어링 | provider 교체 (지우기 + 추출) |
| `calendar` | 캘린더 provider (`com.android.providers.calendar`, 앱 + 데이터), `calendar.json`로 이식 가능하게 내보내기도 함 | provider 교체 (지우기 + 추출) |
| `wallpaper` | 홈 및 잠금 화면 배경화면과 `wallpaper_info.xml`, 원본(바이너리)으로 저장 | 파일 교체 |
| `dns` | settings에서 읽은 비공개 DNS 모드와 지정자 | 멱등적 `settings put` |
| `system_settings` | 전체 system/global/secure 설정 덤프 | **옵트인**, 멱등적 `settings put`, 기기 설정을 덮어씀 |

**`system_settings`는 엄격히 옵트인이며 복원 시 파괴적입니다.** `ssaid`처럼, 복원될 때
기기 전역 설정을 덮어쓰므로, 명시적인 사용자 동의 뒤에 막혀 있고 감사 추적에 기록됩니다.
절대 기본으로 선택하지 마세요. 직접적이고 신중한 사용자 요청이 있을 때만 선택하세요.

### 독립형 경로 백업

`path-backup` / `path-restore`는 per-app 모델 밖에서, 공유 저장소나 `/data` 아래의 **임의의
절대 경로**: 폴더나 단일 파일, 를 백업하고 복원합니다. 아카이브는 backups 디렉터리의
`.paths/` 아래에 Magnus Backup 고유 형식의 `tar.zst`와 `manifest.json`로 기록됩니다(SHA-256으로
봉인되며, 암호화된 경우 RECOVERY 키트 포함).

```json
// path-backup
{ "path": "/sdcard/DCIM/Camera", "compression": "zstd:10", "password": "..." }
// path-restore
{ "ref": "<.paths ref>", "confirm": true, "password": "..." }
```

- 원본 경로는 **절대 경로**여야 하며 허용된 루트 중 하나 아래에 있어야 합니다:
  `/storage/emulated`, `/data/media`, `/sdcard`, `/data`. 존재하지 않는 경로는 `ERR_NO_PATH`로
  실패하고, 허용된 루트 밖의 경로나 `..`를 포함하는 경로는 `ERR_BAD_PATH`로 실패합니다.
- `path-restore`는 원래 위치로 다시 기록하므로 파괴적이며 `"confirm": true`가 필요합니다 -
  `special-restore`처럼 강한 마찰 장치입니다. 유효한 경로 백업이 아닌 `ref`는 `ERR_BAD_REF`로
  실패합니다.
- 둘 다 **detached**로 실행됩니다. 반환된 `opid`로 `progress`를 폴링하세요.

### /data/adb 파일 시스템 백업

`adb-backup` / `adb-restore`는 /data/adb 아래의 root 환경(모듈, 그 데이터와 설정)을 백업하고
복원하며, 지연 트리 선택기로 구동됩니다(`adb-list`는 한 번에 한 레벨, `adb-du`는 폴더 크기를
요청 시).

- 양쪽 끝에서 전체 또는 선택적: 모든 것에는 `paths`를 생략하거나, 선택한 하위 경로를 전달합니다
  (/data/adb 기준 상대). 복원은 동일한 `paths`를 취합니다.
- **파일별 충실도:** 아카이브는 각 파일의 SELinux 컨텍스트, 소유자, xattrs를 보존하며, 복원은
  그것에 의존합니다, 전면적 `chcon`을 절대 적용하지 않습니다. 그것은 /data/adb의 이질적인
  컨텍스트를 평탄화하고 root를 망가뜨립니다. `adb-restore`는 살아 있는 트리 위에 추출합니다, 결코
  지우지 않습니다.
- **되돌릴 수 있음:** 무언가를 덮어쓰기 전에, `adb-restore`는 덮어쓸 경로만 정확히 (동일한 파일별
  충실도로) /data/adb 밖의 `.adb_rollback/`에 롤백 스냅샷으로 담아 두며, 이는 자동으로 제거되지
  않으므로 복원을 되돌릴 수 있습니다. 그 스냅샷을 담을 수 없으면 복구 불가능하게 덮어쓰는 대신
  중단합니다.
- 자기 참조: 백업 자신의 출력과 모듈의 staging은 제외되므로, 백업이 자기 자신을 포함하는 일은
  결코 없습니다.
- `adb-index`는 백업의 저장된 파일 목록을 반환하여 복원이 그 트리를 보여줄 수 있게 합니다, UI 선택은
  전적으로 `paths`로 표현됩니다(완전히 체크된 폴더는 하나의 경로, 부분적으로 체크된 폴더는 체크된
  자식으로 내려가므로 exclude 목록이 필요 없습니다).
- `adb-restore`는 `"confirm": true`가 필요합니다(강한 마찰 장치), 둘 다 detached로 실행되며, `progress`를 폴링하세요.

### `update-check`

`update-check`는 모듈의 더 새로운 버전이 게시되었는지 보고하여, 에이전트(또는 WebUI)가 이를
표시할 수 있게 합니다. 이것은 **즉시 반환하는 읽기 verb**이며, **detached가 아니므로** 폴링할
`opid`가 없습니다. 오직 사용자의 명시적 동작으로만 트리거되며, 번들된 `curl`로 root 측 HTTP
요청을 통해 모듈의 게시된 업데이트 매니페스트(`module.prop`의 `updateJson` URL)를 가져오고, 이는
WebView 밖에서 실행되므로 WebUI의 CSP에 영향받지 않습니다, 게시된 `versionCode`를 설치된 것과
비교합니다. **인자를 받지 않습니다**.

성공 시 다음을 반환합니다:

| 필드 | 타입 | 의미 |
|------|------|------|
| `ok` | bool | `true` |
| `current_version` | string | 설치된 versionName |
| `current_code` | int | 설치된 versionCode |
| `latest_version` | string | 게시된 versionName |
| `latest_code` | int | 게시된 versionCode |
| `update_available` | bool | `latest_code`가 `current_code`보다 클 때 `true` |
| `zipUrl` | string | 게시된 zip의 URL |
| `changelog` | string | 게시된 changelog의 URL |
| `notes` | string | 릴리스 노트 |

`updateJson` URL이 없거나, 네트워크 요청이 실패하거나, 매니페스트를 파싱할 수 없으면
`{"ok":false,"code":"ERR_UPDATE_CHECK"}`를 반환합니다.

`update-check`는 가용성과 릴리스 노트를 **보고만** 합니다. 업데이트 자체는 모듈의 `updateJson`을
통해 사용자의 root 매니저(KernelSU / APatch / Magisk)가 수행하며, 이 verb가 수행하지 않습니다.

## 에이전트가 반드시 지켜야 할 안전 장치

- **`ssaid`는 엄격히 옵트인입니다(기본 off).** 시스템 파일을 다시 써서 기기
  ANDROID_ID를 백업/복원하며, 복원은 재부팅 후에만 적용되고, 롤백을 위해 이전 파일이 항상
  먼저 저장됩니다. `"ssaid": true`는 직접적이고 신중한 사용자 요청이 있을 때만 보내세요 -
  기본으로 보내지 마세요.
- **변경 동작(restore, delete, import)은 파괴적이며** 로컬 감사 추적
  (`logs/audit.jsonl`)에 기록됩니다. 복원은 충실합니다(wipe-then-extract), 즉 앱을 백업의
  정확한 상태로 되돌립니다. 호출하기 전에 의도를 확인하세요.
- **`system_settings`는 `ssaid`와 꼭 마찬가지로 옵트인이며 파괴적입니다.** 복원하면 기기
  전역 설정을 덮어쓰므로, 직접적인 사용자 요청이 있을 때만 보내세요. 명시적 동의 뒤에 막혀
  있고 감사 추적에 기록됩니다.
- **복원은 멱등적입니다.** 원시 provider 복원(messages/contacts/wifi/bluetooth/calendar)은
  병합이 아니라 **교체**합니다, provider 데이터가 지워지고 그 위에 아카이브가 추출됩니다 -
  그래서 같은 백업을 다시 복원해도 행이 중복될 수 없습니다. `dns`와 `system_settings`는
  멱등적 `settings put`으로 다시 적용됩니다.
- **아카이브 추출은 경로 순회(path traversal)로부터 보호됩니다.** 복원은 root로 실행되므로,
  모든 아카이브(restore, import, special-restore, path-restore)는 어떤 기록보다 먼저
  검사됩니다: 멤버가 절대 경로를 쓰거나 `..`를 포함하는 아카이브는 단 한 번의 파괴적 기록이
  일어나기 전에 `ERR_UNSAFE_ARCHIVE`로 미리 거부됩니다(GNU tar도 `--no-absolute-names`로
  실행됩니다). 변조된 아카이브는 결코 대상 디렉터리를 벗어날 수 없습니다.
- 보존(SELinux/uid/gid/modes/xattr)이나 APK 규칙(APK는 항상 압축되며, `encrypt_apk`가
  설정되지 않는 한 절대 암호화되지 않음)을 **절대 약화시키지 마세요**.
- JSON 출력을 진실의 원천으로 다루세요. `ok`/`code`를 확인하고, `progress`를 폴링하며,
  추측하는 대신 `ERR_*` 코드를 드러내세요.

내부 구조는 [ARCHITECTURE.md](ARCHITECTURE.md)와
[FILE-STRUCTURE.md](FILE-STRUCTURE.md)를 참고하세요.

<!-- doc-footer -->

---

> _이 문서는 Claude (Anthropic)로 생성되었으며 VD171이 유지 관리합니다. 수정 및 개선을 환영합니다. [CONTRIBUTING.md](CONTRIBUTING.md)를 참조하세요._
