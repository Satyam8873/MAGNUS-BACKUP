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

> **Languages:** [English](../AI-AGENTS.md) · [العربية](../ar/AI-AGENTS.md) · [Čeština](../cs/AI-AGENTS.md) · [Deutsch](../de/AI-AGENTS.md) · [Español](../es/AI-AGENTS.md) · [فارسی](../fa/AI-AGENTS.md) · [Français](../fr/AI-AGENTS.md) · [हिन्दी](../hi/AI-AGENTS.md) · [Bahasa Indonesia](../id/AI-AGENTS.md) · [Italiano](../it/AI-AGENTS.md) · [日本語](../ja/AI-AGENTS.md) · [한국어](../ko/AI-AGENTS.md) · [Nederlands](../nl/AI-AGENTS.md) · Polski · [Português](../pt/AI-AGENTS.md) · [Русский](../ru/AI-AGENTS.md) · [Svenska](../sv/AI-AGENTS.md) · [ไทย](../th/AI-AGENTS.md) · [Türkçe](../tr/AI-AGENTS.md) · [Українська](../uk/AI-AGENTS.md) · [Tiếng Việt](../vi/AI-AGENTS.md) · [中文](../zh/AI-AGENTS.md)

---

# Sterowanie Magnus Backup z agenta AI

Magnus Backup jest zbudowany tak, aby asystent lub agent AI mógł administrować **każdą** treścią i
akcją modułu bezgłowo, tak samo jak robi to człowiek przez WebUI. WebUI jest tylko jednym
klientem małego API JSON, twój agent jest kolejnym. Używaj API,
nie scrapuj WebUI.

## Kontrakt

Wszystko przechodzi przez jeden punkt wejścia, uruchamiany jako root na urządzeniu:

```
sh /data/adb/modules/vdbackup/scripts/helper.sh <verb> <base64(JSON-args)>
```

- Argumenty to pojedynczy obiekt JSON, **zakodowany w base64**, przekazany jako jeden token argv.
- Polecenie wypisuje **jeden obiekt JSON** na stdout: `{"ok":true,...}` lub
  `{"ok":false,"code":"ERR_...","message":"..."}`. Parsuj to, nigdy nie scrapuj tekstu.
- Długie operacje (`backup`, `restore`, `import`, `backup-batch`, `restore-batch`, `config-export`, `config-import`) zwracają `{"ok":true,"opid":"..."}`
  natychmiast i działają **odłączone** (przeżywają zamknięcie wywołującego/WebUI). Odpytuj
  ich postęp, nie są zakończone, gdy wywołanie powraca.
- `progress` i `cancel` biorą **base64 surowego łańcucha opid**, nie obiekt JSON.

Mały pomocnik dla twojego shella:

```sh
b64() { printf '%s' "$1" | base64 -w0; }
H=/data/adb/modules/vdbackup/scripts/helper.sh
sh "$H" backup "$(b64 '{"package":"com.example.app","mode":"full"}')"
```

Aby sterować tym z komputera roboczego, uruchom to przez swój zwykły kanał root do urządzenia
(adb shell jako root, lub konfiguracja SSH-to-root). Moduł dostarcza dołączone binaria, więc
po instalacji nie potrzebuje **żadnego internetu** dla lokalnej kopii/przywracania, tylko cele
chmurowe (`rclone`/`restic`/ssh) komunikują się z siecią.

## Czasowniki

| Czasownik | Args (JSON) | Zwraca |
|------|-------------|---------|
| `ping` | `{}` | `{ok,version,abi}` |
| `overview` | `{user?}` | `{ok:true,apps,instances,path_backups,jobs,backups_size,free,total}` liczby (rozmiary w bajtach): aplikacje z kopiami, łączna liczba instancji kopii, samodzielne kopie ścieżek, zaplanowane zadania, łączny rozmiar kopii oraz wolne/całkowite systemu plików kopii. Nieodłączona, zwraca natychmiast, używana przez przegląd startowy WebUI. |
| `config-get` | `{}` | `{ok,config}` |
| `config-set` | obiekt konfiguracji (lub `{key,value}`) | `{ok}` |
| `keygen` | `{}` | generuje parę kluczy `age` do szyfrowania |
| `list-apps` | `{user?}` | `{ok,apps:[{package,label,system,versionCode}]}` (dex, shell fallback) |
| `label` | `{package,user?}` | `{ok,label}` (prawdziwa zlokalizowana nazwa aplikacji, bez kontekstu) |
| `icon` | `{package,user?,vc?}` | `{ok,package,icon}` (base64 PNG, cachowane per package+`vc`) |
| `backup` | zobacz poniżej | `{ok,opid}` (odłączone) |
| `restore` | zobacz niżej | `{ok,opid}` (odłączone) |
| `import` | `{from,ref,password,ssaid,user}` | `{ok,opid}` (odłączone) |
| `import-scan` | `{from,path}` | `{ok,backups:[...]}` |
| `progress` | base64(opid) | żywy `progress-<opid>.json` |
| `cancel` | base64(opid) | `{ok,cancelled}` |
| `list-ops` | `{}` | `{ok,ops:[...]}` (ponowne podłączenie po przywróceniu połączenia) |
| `list-apps`/`icons` | `{user?}` / `{user?,items:[{package,vc}]}` | lista aplikacji / wsadowe ikony base64 |
| `list-backups` | `{package?}` | `{ok,backups:[{ref,package,label,versionName,versionCode,created_at,mode,note,tags,encrypted,locked,items}]}` (`encrypted` = metadane są zapieczętowane; `locked` = zaszyfrowana i to urządzenie nie może odczytać nawet skrawka listowania, np. kopia z innego urządzenia, nadal przywraca się z hasłem) |
| `note-set` | `{ref,note?,tags?}` | `{ok}` ustawia lub kasuje własną nazwę kopii zapasowej (`note`) i swobodne `tags`, przechowywane w pliku towarzyszącym, który podróżuje z kopią, przeszukiwalne z `list-backups`. |
| `list-users` | `{}` | `{ok,users:[{id,name}]}` użytkownicy Androida na urządzeniu (wielu użytkowników). |
| `list-dirs` | `{path, files?}` | `{ok,path,parent,dirs:[...],files?:[...]}` podkatalogi ścieżki (wybór pliku/folderu); przekaż `files:true`, aby wylistować także pliki, dla wejść wybierających plik. |
| `make-dir` | `{path, name}` | `{ok,path}` tworzy podfolder w ścieżce magazynu (akcja Nowy folder w wyborze); ograniczony do magazynu, odrzuca nazwę zawierającą ukośnik. |
| `path-list` | `{user?}` | `{ok,backups:[...]}` samodzielne kopie folderu/pliku. |
| `provenance` | `{}` | manifest audytu dołączonych plików binarnych (`PROVENANCE.json`). |
| `backup-info` | `{ref}` | `{ok,...}` pełne szczegóły jednej kopii (wersja, źródło instalacji, stan, data, tryb, rozmiar, elementy, liczby uprawnień, urządzenie); dla zaszyfrowanej kopii zwraca `encrypted:true` tylko z polami na poziomie skrawka (pełne szczegóły są zapieczętowane i widoczne przy przywracaniu, z hasłem) |
| `backup-icon` | `{ref}` | `{ok,icon}` PNG base64 z manifestu (działa, gdy aplikacja jest odinstalowana) |
| `delete-backup` | `{ref}` | `{ok,deleted}` (ref musi być pod katalogiem kopii) |
| `prune` | `{package,user?,keep}` | `{ok,pruned:[...]}` zachowuje N najnowszych kopii pakietu |
| `log-read` | `{limit?}` | `{ok,entries:[...]}` dziennik audytu, od najnowszych |
| `log-export` | `{user?}` | `{ok:true,path}` (bezwzględna ścieżka zapisanego pliku `.txt` w katalogu kopii zapasowych) lub `{ok:false,code:"ERR_LOG_EXPORT"}`. Zapisuje dziennik aktywności (`audit.jsonl`) oraz krótki nagłówek kompilacji/urządzenia do pojedynczego widocznego dla użytkownika pliku tekstowego, aby można go było dołączyć do zgłoszenia błędu. Nieodłączona, zwraca natychmiast. |
| `special-categories` | `{}` | `{ok,categories:[{id,available}]}` (messages/contacts/wifi/bluetooth/calendar/wallpaper/dns/system_settings) |
| `special-backup` | `{categories,compression?,password?,portable?}` | `{ok,opid}` kopia ogólnosystemowa (odłączone) |
| `special-restore` | `{ref,confirm:true,categories?,password?}` | `{ok,opid}` (wymaga restartu, `confirm` to zabezpiecza) |
| `special-list` | `{}` | `{ok,backups:[{ref,created_at,categories}]}` |
| `path-backup` | `{path,compression?,password?}` | `{ok,opid}` tworzy kopię dowolnej ścieżki bezwzględnej jako `tar.zst`+`manifest.json` pod `.paths/` (odłączone) |
| `path-restore` | `{ref,confirm:true,password?}` | `{ok,opid}` przywraca kopię ścieżki do jej oryginalnej lokalizacji (`confirm` to zabezpiecza, odłączone) |
| `adb-list` | `{path?}` | `{ok,entries:[{name,type,size,has_children}]}` jeden leniwy poziom drzewa /data/adb (domyślnie `/data/adb`), dla selektora. |
| `adb-du` | `{path}` | `{ok,size}` rekurencyjny rozmiar w bajtach jednego poddrzewa /data/adb, na żądanie. |
| `adb-backup` | `{paths?,exclude?,compression?,encrypt_data?,password?}` | `{ok,opid}` tworzy kopię /data/adb, całość (pomiń `paths`) lub wybrane pod-ścieżki, z wiernością SELinux/właściciela per-plik, pod `.adb/` (odłączone) |
| `adb-restore` | `{ref,paths?,confirm:true,password?}` | `{ok,opid}` przywraca kopię /data/adb NA żywe drzewo, całość lub wybrane pod-ścieżki, zachowując kontekst każdego pliku (nigdy zbiorczy chcon), `confirm` to zabezpiecza (odłączone) |
| `adb-backups` | `{}` | `{ok,backups:[{ref,created_at,mode,paths,encryption}]}` kopie systemu plików /data/adb. |
| `adb-index` | `{ref}` | `{ok,lines:[...]}` zapisany szczegółowy wykaz plików kopii, dla selektora drzewa przywracania. |
| `sysmount-status` | `{}` | `{ok,nomount,nm,ksu,live_capable}` |
| `sysmount-add` / `sysmount-del` / `sysmount-list` | `{package,priv?,force?}` | montuje zainstalowaną aplikację jako systemową (bezsystemowy podmoduł, na żywo przez NoMount, inaczej przy następnym rozruchu); `priv:true` serwuje ją z `/system/priv-app` i automatycznie zapisuje jej listę dozwolonych privapp-permissions. Zwraca `ERR_ALREADY_MOUNTED` (z `by` i `sub`), gdy pakiet jest już zamontowany; przekaż `force:true`, aby go zastąpić. |
| `sysmount-verify` | `{package?}` | `{ok,verifies:[{package,sub,ctx_ok,mounted_system,reboot_pending,healthy}]}` kondycja każdego montażu (wszystkich lub jednego): `ctx_ok` to etykieta SELinux `system_file`, której potrzebuje PMS, `mounted_system` to czy PMS już serwuje go z `/system`, `reboot_pending` to oczekiwanie na restart. Źródło instalacji (sygnał zdradzający) sprawdza `install-source-status` |
| `sysmount-gc` | `{}` | `{ok,container_removed}` samonaprawa: usuwa kontener montażu, jeśli nie pozostał żaden montaż (np. użytkownik ręcznie usunął zamontowane aplikacje). Uruchamia się przy rozruchu i można go wywołać z UI |
| `hma-status` | `{packages:[...]}` | `{ok,hma_installed,config,results:[{package,hidden}]}` tylko do odczytu: czy podane pakiety są skonfigurowane tak, aby były ukryte w HMA-OSS? Pakiet jest `hidden`, jeśli znajduje się w `appList` szablonu czarnej listy lub w dowolnym `extraAppList` per-cel bieżącej konfiguracji. Nigdy nie zmienia HMA-OSS (ukrywanie pozostaje zadaniem użytkownika); służy do weryfikowania i przypominania, nie do działania |
| `sysmount-migrate` | `{}` | `{ok,migrated}` jednorazowo, idempotentnie: przenosi montaże ze starego modułu per-narzędzie do współdzielonego modułu floty `vdsysmount` (oba moduły VD montują tutaj). Przejścia NoMount dzieją się na żywo; nakładkowy metamoduł przejmuje przy następnym restarcie (stary moduł jest oznaczany do usunięcia). Uruchamia się przy rozruchu |

> Montaże aplikacji systemowych znajdują się we współdzielonym module floty `/data/adb/modules/vdsysmount` (neutralny moduł ładunku zasiany bajt-w-bajt identycznie przez ten moduł VD, który montuje pierwszy). Pochodzenie każdego montażu jest przechowywane pod `vdsysmount/.vdmeta/<sub>/<pkg>` (poza nałożonym drzewem `system/`), a moduł sam się niszczy, gdy nie pozostaje żaden montaż, z dowolnego z narzędzi.
| `sysmount-apk` | `{apk,splits?,priv?,package?,force?}` | montuje sideloadowany plik APK bezpośrednio jako aplikację systemową bez wcześniejszego instalowania go (`splits` to tablica ścieżek split-APK montowanych obok bazowego; `force:true` zastępuje istniejący montaż, w przeciwnym razie zwraca `ERR_ALREADY_MOUNTED` z `by` i `sub`) (bez pm-install, bez wpisu w /data); świeży montaż nie zapisuje żadnego źródła instalacji, więc wygląda jak wbudowany; `priv:true` serwuje go z `/system/priv-app`, ale NIE generuje automatycznie listy dozwolonych privapp-permissions (pakiet nie jest najpierw instalowany); folder montażu jest nazywany według `package`, jeśli podano, w przeciwnym razie według basename APK. Zwraca `{ok,folder,location,live,reboot_needed,hide_hint}`; `hide_hint` prosi UI, aby zasugerować ukrycie nowej aplikacji systemowej za pomocą HMA-OSS, a jej ścieżki montażu za pomocą SUSFS |
| `install-source-status` | `{package}` | `{ok,installer,initiating,originating,package_source,system,system_mounted,is_tell}` bieżące źródło instalacji aplikacji oraz czy jest sygnałem zdradzającym (aplikacja systemowa wciąż nosząca instalatora ze sklepu); tylko do odczytu, takie samo dla każdego użytkownika |
| `install-source` | `{package,mode:"clear"\|"store",installer?}` | `{ok,opid}` ustawia lub czyści zapisane źródło instalacji zainstalowanej aplikacji (detached). `clear` sprawia, że wygląda jak aplikacja systemowa, `store` ustawia instalatora i pakiet inicjujący na Sklep Play. Baza pakietów jest najpierw archiwizowana; stosuje się po restarcie |
| `companion-status` / `companion-install` | `{}` | status komponentu Dysku Google / instalacja na żądanie |
| `telegram-check` | `{}` | stan sesji Telegrama (`user` null = niezalogowany) |
| `telegram-send-code` / `telegram-sign-in` | `{phone}` / `{phone,code,password?}` | logowanie do Telegrama, `sign-in` zwraca `2FA_REQUIRED`, gdy konto ma 2FA i brakuje `password` |
| `telegram-logout` | `{}` | kończy sesję Telegrama |
| `telegram-list` | `{}` | kopie w kanale Telegram (nazwy `<pkg>__<ts>_<vc>.vdb.tar`) |
| `telegram-pull` | `{message_id,name}` | `{ok,opid}` pobiera kopię z Telegrama do pamięci lokalnej (detached), potem przywraca ją normalnym przepływem `restore` |
| `telegram-delete` | `{message_id}` | `{ok,deleted:[...]}` usuwa kopię z kanału Telegram wg `message_id` (wsadowo: po przecinku) |
| `rclone-list` | `{dest}` | `{ok,dest,backups:[{dest,rref,package,tsvc}]}` kopie Full przechowywane tylko zdalnie w celu rclone (`dest` to id celu, `rref` to `<pkg>/<ts_vc>`) |
| `rclone-pull` | `{dest,rref}` | `{ok,opid}` pobiera kopię rclone przechowywaną tylko zdalnie do pamięci lokalnej (detached), potem przywraca ją normalnym przepływem `restore` |
| `rclone-delete` | `{dest,rref}` | `{ok,deleted}` usuwa jedną kopię ze zdalnego rclone, `rref` musi być dokładnie `<pkg>/<ts_vc>` |
| `dests-list` / `dest-add` / `dest-test` / `dest-del` | `{id,type,...}` | zarządzanie celami |
| `remote-add` / `remote-list` / `remote-del` | `{name,backend,params:{...}}` | zarządzanie zdalnymi rclone (tworzy wpis `rclone.conf`, na który wskazuje cel `type:"rclone"`), `backend` może być dowolnym backendem rclone, bez listy dozwolonych |
| `remote-authorize` | `{backend}` | `{ok:true,url}` (silnik już otworzył przeglądarkę telefonu na tym URL zgody przez intencję VIEW systemu Android) lub `{ok:false,code:"ERR_AUTHORIZE"}`. Uruchamia `rclone authorize <backend>` na lokalnym serwerze zwrotnym (`127.0.0.1:53682`) dla OAuth na urządzeniu. |
| `remote-authorize-poll` | `{}` | `{ok:true,done:false,url}` podczas oczekiwania, `{ok:true,done:true,token}` gdy użytkownik wyrazi zgodę (`token` do przekazania do `remote-add`), lub `{ok:false,code:"ERR_AUTHORIZE"}`. |
| `remote-authorize-cancel` | `{}` | `{ok:true,cancelled:true}`, zatrzymuje oczekującą autoryzację. |
| `cloud-status` | `{}` | `{ok,rclone,restic,fetchable,size}` (czy binaria `rclone`/`restic` są obecne, czy ta edycja `lite` może je pobrać, rozmiar pobierania w bajtach) |
| `cloud-fetch` | `{}` | `{ok,opid}` (odłączone) pobiera+weryfikuje+instaluje dodatek `rclone`/`restic` w edycji `lite` |
| `schedule-set` / `schedule-list` / `schedule-delete` | zobacz poniżej | zaplanowane zadania (kopia lub przywracanie, cel to jedna aplikacja, zestaw lub wszystkie aplikacje) |
| `scheduler-tick` | `{}` | uruchamia należne zadania + stosuje retencję + obserwator automatycznej kopii (wywołuje to heartbeat rozruchowy) |
| `update-check` | `{}` | `{ok,current_version,current_code,latest_version,latest_code,update_available,zipUrl,changelog,notes}` (nieodłączone, zwraca natychmiast, `ERR_UPDATE_CHECK` przy niepowodzeniu, patrz poniżej) |
| `backup-batch` | `{packages:[...], ...backup args}` | `{ok,opid}` (detached) tworzy kopię wielu aplikacji w jednej odłączonej operacji, postęp niesie `n`/`of`. Błąd jednej aplikacji nie zatrzymuje partii. |
| `restore-batch` | `{refs:[...], ...restore args}` | `{ok,opid}` (detached) przywraca wiele kopii w jednej odłączonej operacji, postęp niesie `n`/`of`. Błąd jednej aplikacji nie zatrzymuje partii. |
| `list-volumes` | `{}` | `{ok,volumes:[{path,removable,id?}]}` woluminy pamięci dla selektora folderów: wewnętrzna plus wymienna karta SD / USB. |
| `config-export` | `{password}` | `{ok,opid}` (detached) eksportuje konfigurację, zadania, miejsca docelowe, dane logowania i klucze do jednego pliku zaszyfrowanego hasłem, w folderze kopii. |
| `config-import` | `{ref,password}` | `{ok,opid}` (detached) scala wyeksportowany plik konfiguracji z powrotem na to urządzenie (nigdy nie nadpisuje na ślepo). |
| `config-exports` | `{}` | `{ok,exports:[{ref,name,size}]}` wypisuje zaszyfrowane pliki konfiguracji dostępne do importu. |
| `wipe-credentials` | `{}` | `{ok,wiped}` usuwa zapisane hasła zdalne i klucz szyfrowania urządzenia, miejsca docelowe, zadania i kopie pozostają. |
| `log-prune` | `{}` | `{ok}` przycina dawno zakończone logi operacji, ogranicza dziennik audytu i usuwa nieaktualne ikony (wywołuje to usługa rozruchu). |
| `sanitize` | `{}` | `{ok}` ponownie wymusza widoczność (0755) folderów kopii zapasowych dla każdego użytkownika Androida, aby menedżer plików mógł otworzyć foldery, które surowa kopia root lub kopia zapasowa sprzed v1.03.2 pozostawiły dostępne tylko dla właściciela. |
| `boot-sweep` | `{}` | `{ok,reaped}` sprząta pozostałości po kopii zapasowej, która została przerwana lub wymuszenie zakończona (wywołuje to usługa rozruchu), kopia zapasowa, która zawiedzie lub zostanie anulowana, jest już sprzątana przez własny worker. |

### Pola `progress`

Odpytywanie `progress` zwraca na żywo `progress-<opid>.json` operacji. Te pola są **zawsze
obecne**:

| Pole | Typ | Znaczenie |
|------|-----|-----------|
| `opid` | string | identyfikator operacji |
| `percent` | int | ukończenie 0-100 |
| `phase` | string | etykieta bieżącej fazy |
| `item` | string | typ elementu aktualnie przetwarzanego |
| `done` | bool | true przy zapisie końcowym (finish / dry-run / restore-test) |

Trwająca operacja może też nieść te **opcjonalne** pola na żywo. Są nieobecne lub puste, gdy
nieznane, i są **pomijane przy zapisach końcowych** (finish / dry-run / restore-test):

| Pole | Typ | Znaczenie |
|------|-----|-----------|
| `rate` | string | prędkość transferu, np. `"4.2 MiB/s"` (puste = nieznane) |
| `eta` | string | szacowany pozostały czas, np. `"1m12s"` (puste = nieznane) |
| `n` | int | indeks bieżącego elementu (0 = nieznany) |
| `of` | int | łączna liczba elementów (0 = nieznana) |
| `cur` | string | nazwa bieżącego elementu (puste = brak) |

Transfery chmurowe wypełniają `rate`/`eta` (wartość percent pochodzi z rclone), lokalne kopie Full
wypełniają `n`/`of`/`cur`. Etykiety faz obejmują fazę pieczętowania sumą kontrolną **`verified`**
oraz, dla transferów chmurowych, **`transfer`** i **`mirror <item>`**.

### Argumenty `backup`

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

`restore`/`import` biorą `{ref}` (katalog kopii / scan ref). `restore` przyjmuje również:
`"items"` (podzbiór typów elementów kopii do przywrócenia, pomiń, by przywrócić wszystkie), `"test": true`
(rozpakowuje do katalogu tymczasowego i weryfikuje, bez dotykania żywej aplikacji), `"mode"` dla
snapshot/mirror, `"password"` dla zaszyfrowanej kopii, `"ssaid"` (opt-in) oraz opcje źródła
instalacji `"spoof_installer"` (domyślnie z config, ustawia instalatora na Sklep Play w czasie
instalacji) i `"deep_spoof": true` (zaawansowany opt-in, fałszuje też pakiet inicjujący i źródło
pakietu, edytując bazę pakietów, stosuje się po restarcie), `"as_system": true` (montuje zarchiwizowany APK (lub APK-i) jako aplikację systemową zamiast je instalować, więc aplikacja staje się systemową przy następnym restarcie, gdy hak rozruchowy stosuje zarchiwizowane dane jako przywracanie tylko-danych, przy czym zaszyfrowane dane nie są odraczane, lecz przywracane ręcznie po restarcie) oraz `"data_only": true` (przywraca tylko dane do już obecnej aplikacji, używane przez ten hak rozruchowy). `sysrestore-sweep` to właśnie ten hak rozruchowy (uruchamiany z service.sh przy rozruchu, stosując każde oczekujące przywracanie-jako-system, gdy aplikacja uzyska uid). `import` bierze `"from": "neo" | "databackup"`
oraz, dla zaszyfrowanej kopii Neo, `"password"`.

### Argumenty `schedule-set`

Zadanie harmonogramu wybiera **jeden** cel i **akcję**:

```json
{
  "id": "nightly-games",
  "action": "backup",             // "backup" (domyślnie) | "restore"
  "package": "com.example.app",   // jedna aplikacja   (LUB)
  "packages": ["com.a","com.b"],  // zestaw aplikacji   (LUB)
  "all": true,                    // wszystkie aplikacje, minus lista wykluczonych aplikacji
  "user": 0,                      // jeden użytkownik Androida do kopii (domyślnie 0, właściciel)
  "users": "all",                 // LUB kilku użytkowników: "all" (każdy obecny w czasie uruchomienia) | [0, 10]
  "cron": "daily",                // hourly | daily | weekly
  "at": "02:30",                  // HH:MM
  "mode": "full",
  "dest": "local",
  "keep": 5,
  "items": ["apk","data"],
  "require_wifi": false,          // gate: uruchamiaj tylko przez Wi-Fi
  "require_charging": false,      // gate: uruchamiaj tylko podczas ładowania
  "min_battery": 0,               // gate: uruchamiaj tylko przy/powyżej tego poziomu baterii % (0-100)
  "days": [1,2,3,4,5]             // gate: tylko w te dni tygodnia (0=niedziela)
}
```

Podaj dokładnie **jeden** z `package`, `packages` lub `all` jako cel. Zadanie `backup` zachowuje zwykłe
`mode`/`dest`/`keep`/`items`. Zadanie `restore` (`action: "restore"`) przywraca **najnowszą** kopię
każdej aplikacji docelowej (lub jawny `ref`) i **nadpisuje bieżące dane aplikacji przy każdym
uruchomieniu**: jest to zamierzone i opcjonalne (opt-in), więc ustawiaj je tylko na bezpośrednie
żądanie użytkownika.

Użytkowników wskazujesz albo przez `user` (pojedynczy identyfikator użytkownika Androida, domyślnie 0,
właściciel), albo przez `users`: tablicę identyfikatorów lub ciąg `"all"`, aby objąć każdego użytkownika
obecnego w czasie uruchomienia, dzięki czemu profil służbowy dodany później również jest objęty kopią.
Zadanie wykonuje jedną kopię na użytkownika. Nie podaj żadnego z tych pól, a użyje właściciela (użytkownik 0).

### Bramkowanie harmonogramu

Zaplanowane zadanie może nieść **opcjonalne warunki bramkowe**. Gdy bramka należnego zadania nie
jest spełniona, zadanie jest **pomijane i ponawiane przy następnym ticku, bez przesuwania jego
harmonogramu** (jego `last_run` nie jest stemplowane, więc wyzwala się, gdy tylko warunek zostanie
spełniony):

| Pole | Typ | Bramka |
|------|-----|--------|
| `require_wifi` | bool | uruchamiaj tylko przez Wi-Fi |
| `require_charging` | bool | uruchamiaj tylko podczas ładowania |
| `min_battery` | int (0-100) | uruchamiaj tylko przy tym poziomie baterii lub wyższym |
| `days` | array of int (0-6, 0=niedziela) | tylko w te dni tygodnia |

Oprócz tego zawsze stosowane jest minimalne **zabezpieczenie termiczne**: zaplanowana operacja jest
pomijana, gdy urządzenie jest krytycznie gorące. Każde pominięcie bramkowe jest zapisywane w śladzie
audytu jako `op:"scheduler-gated"` z `reason` o wartości `wifi` / `charging` / `battery` / `days` /
`thermal`.

### Niezawodność partii

Partia (`backup` z `packages`, `restore` z `refs`) uruchamia każdą aplikację we własnej podpowłoce, aby jedna aplikacja nie mogła zepsuć pozostałych:

- **`batch_app_timeout`** (konfiguracja, sekundy, domyślnie `1800`, `0` wyłącza): jeśli aplikacja trwa dłużej, jej drzewo procesów zostaje zakończone, jest zapisywana jako `ERR_TIMEOUT`, a partia jest kontynuowana, aby jedna zawieszona aplikacja nigdy nie zamroziła całego przebiegu.
- **Wynik częściowy**: zapis końcowy zawiera `ok`, `n` z `of`, zestawienie `fails` `{code:count}` (np. `{"ERR_NO_SPACE":24}`) oraz `free` (wolne bajty w systemie plików kopii). Częściowa partia to `ERR_BATCH_PARTIAL`, nigdy ślepy błąd.
- **Regulacja termiczna** (konfiguracja `thermal_throttle`, domyślnie włączona): między aplikacjami worker wstrzymuje się, aby ostygnąć, gdy urządzenie jest gorące, emitując fazę postępu `cooling`, aby długi przebieg nie przegrzał urządzenia.
- **Szacowanie miejsca przed uruchomieniem** (konfiguracja `space_preflight`, domyślnie włączona): przed partią do celu lokalnego sumowany jest nieskompresowany rozmiar wybranych aplikacji, jeśli już przekracza wolne miejsce w celu, partia zatrzymuje się z góry z `ERR_NO_SPACE` (oraz polem `need`) zamiast zapełniać dysk do połowy. Pomijane dla strumieniowych celów zdalnych.

### Argumenty `remote-add`

Cel chmurowy to cel `type:"rclone"`, który nazywa zdalny `rclone`, utwórz
najpierw ten zdalny za pomocą `remote-add`. `backend` może być **dowolnym backendem rclone** -
nie ma listy dozwolonych. `remote-add` akceptuje dowolną nazwę backendu (`dropbox`, `onedrive`,
`box`, `pcloud`, `mega`, `b2`, `s3`, `sftp`, `smb`, `webdav`, `ftp`, `drive` i ~70 innych
obsługiwanych przez rclone), a `params` są przekazywane bezpośrednio do konfiguracji `rclone`
jako pary `key=value`. Pola haseł są przechowywane zaciemnione, nigdy w postaci jawnej.
Popularne backendy i ich `params`:

```
sftp   : host, port, user, pass           smb  : host, port, user, pass
ftp    : host, port, user, pass           webdav: url, vendor, user, pass
s3     : provider, access_key_id, secret_access_key, endpoint, region
drive  : token, scope                     (token = output of `rclone authorize "drive"`)
```

**OAuth na urządzeniu (bez PC).** Backendy wymagające logowania w przeglądarce (Google Drive,
Dropbox, OneDrive, Box, pCloud) nie wymagają komputera ani ręcznie wklejanego tokena. Wywołaj
`remote-authorize` z `{backend}`: silnik uruchamia `rclone authorize <backend>` wobec lokalnego
serwera zwrotnego (`127.0.0.1:53682`) i otwiera własną przeglądarkę telefonu na stronie zgody
dostawcy przez intencję VIEW systemu Android, zwracając `{ok:true,url}` (lub
`{ok:false,code:"ERR_AUTHORIZE"}`). Odpytuj `remote-authorize-poll` (`{}`): zwraca
`{ok:true,done:false,url}` podczas oczekiwania i `{ok:true,done:true,token}` gdy użytkownik
zatwierdzi, przekaż ten `token` do `remote-add`. `remote-authorize-cancel` (`{}`) zatrzymuje
oczekującą autoryzację (`{ok:true,cancelled:true}`). Ręczne wklejenie wyniku
`rclone authorize "<backend>"` z dowolnego komputera jest nadal obsługiwane jako rozwiązanie
zapasowe.

Google Drive ma dwie ścieżki: ten zdalny `drive` (nie wymaga projektu Google Cloud, używa
własnego OAuth rclone, autoryzuj na urządzeniu za pomocą `remote-authorize`, lub uruchom
`rclone authorize "drive"` raz na dowolnym komputerze i przekaż token) lub opcjonalną aplikację
towarzyszącą (własne OAuth client id). Oba kończą jako zwykłe cele.

### Polityka sieciowa

Pole konfiguracji `network_policy` kontroluje, które połączenie mogą wykorzystać przesyły chmurowe:
`any` (domyślnie), `wifi`, lub `mobile`. Ustaw je za pomocą `config-set`. Gdy jest `wifi` lub
`mobile`, każdy przesył chmurowy (Full `rclone`/Drive upload, Mirror sync, zdalna
`restic` kopia/przywracanie snapshota, Mirror przywracanie) najpierw sprawdza aktywny transport i
przerywa z `ERR_NET_POLICY`, jeśli nie pasuje, zarówno dla zadań ręcznych, jak i zaplanowanych.
Cele lokalne nigdy nie są ograniczane.

### Integralność i limit miejsca w chmurze

- **Pieczęć sumy kontrolnej (chmura).** Po udanym skopiowaniu do chmury silnik uruchamia zdalną
  kontrolę sumy kontrolnej (`rclone check`), niezgodność kończy operację błędem `ERR_VERIFY`.
  Backendy, które nie dzielą wspólnego skrótu ze stroną lokalną, są pomijane (nie jest to błąd).
- **Kontrola limitu (chmura, tryb Full).** Przed wysyłką w trybie Full do zdalnego `rclone` silnik
  odpytuje wolne miejsce zdalnego celu (`rclone about --json`) i odmawia z `ERR_QUOTA`, jeśli kopia
  by się nie zmieściła. Zdalne cele, które nie zgłaszają informacji o limicie, są pomijane. Tryb
  Mirror jest synchronizacją delta i jest z tego wyłączony.

### Binaria chmurowe (edycja `lite`)

Edycja `full` dołącza wszystkie binaria i nigdy nie potrzebuje sieci. Edycja `lite` pomija dwa
największe, `rclone` i `restic`, i pobiera je na żądanie przy pierwszym uruchomieniu akcji
chmurowej lub snapshot. `cloud-status` zgłasza, czy są już obecne, czy ta edycja może je pobrać,
oraz rozmiar pobierania w bajtach. `cloud-fetch` działa **odłączone** (odpytuj `progress` z jego
`opid`): pobiera dodatek `rclone`+`restic` dla danej architektury, weryfikuje go względem SHA-256
wypalonego w module, i instaluje go w pamięci podręcznej środowiska uruchomieniowego. Jego fazy
postępu to `downloading`, `verifying` i `installing`, kod końcowy to `ERR_NONE` przy powodzeniu
lub `ERR_FETCH` (pobieranie nie powiodło się) / `ERR_FETCH_VERIFY` (niezgodność sumy kontrolnej,
odrzucono) przy niepowodzeniu. W edycji `full` jest zbędne. `backup`/`restore` do celu chmurowego
lub snapshot w edycji `lite`, zanim binaria będą obecne, kończy się błędem `ERR_CLOUD_FETCHABLE`;
klient powinien zaproponować uruchomienie `cloud-fetch`, a następnie ponowić próbę.

### Kategorie kopii specjalnej

`special-categories` zgłasza, które kategorie ogólnosystemowe ma urządzenie, `special-backup`
przechwytuje te, które przekażesz w `categories`, a `special-restore` je ponownie stosuje.
Kategorie to:

| Kategoria | Czym jest | Semantyka przywracania |
|-----------|-----------|------------------------|
| `messages` | SMS/MMS | zastąpienie w providerze (wyczyszczenie + rozpakowanie) |
| `rcs` | czat RCS (Google Messages, `bugle_db`), także eksportowany przenośnie do `rcs.json` | zastąpienie danych aplikacji (kasuje + wypakowuje), to samo urządzenie |
| `contacts` | kontakty i rejestr połączeń | zastąpienie w providerze (wyczyszczenie + rozpakowanie) |
| `wifi` | zapisane sieci Wi-Fi | zastąpienie w providerze (wyczyszczenie + rozpakowanie) |
| `bluetooth` | sparowania Bluetooth | zastąpienie w providerze (wyczyszczenie + rozpakowanie) |
| `calendar` | provider kalendarza (`com.android.providers.calendar`, aplikacja + dane), eksportowany też przenośnie do `calendar.json` | zastąpienie w providerze (wyczyszczenie + rozpakowanie) |
| `wallpaper` | tapeta ekranu głównego i blokady oraz `wallpaper_info.xml`, przechowywana surowo (binarnie) | pliki zastąpione |
| `dns` | tryb i specyfikator prywatnego DNS, odczytane z settings | idempotentne `settings put` |
| `system_settings` | pełny zrzut ustawień system/global/secure | **opt-in**, idempotentne `settings put`, nadpisuje ustawienia urządzenia |

**`system_settings` jest ściśle opt-in i destrukcyjne przy przywracaniu.** Jak `ssaid`,
nadpisuje ono ustawienia całego urządzenia, gdy jest przywracane, więc jest zabezpieczone
jawną zgodą użytkownika i zapisywane w ścieżce audytu. Nigdy nie wybieraj go domyślnie, tylko
na bezpośrednie, zamierzone żądanie użytkownika.

### Samodzielna kopia ścieżki

`path-backup` / `path-restore` tworzą kopię i przywracają **dowolną ścieżkę bezwzględną** -
folder lub pojedynczy plik, w pamięci współdzielonej lub pod `/data`, poza modelem per-aplikacja.
Archiwum jest zapisywane jako `tar.zst` plus `manifest.json` we własnym formacie Magnus Backup
(zapieczętowane SHA-256, z zestawem RECOVERY przy szyfrowaniu) pod `.paths/` w katalogu kopii.

```json
// path-backup
{ "path": "/sdcard/DCIM/Camera", "compression": "zstd:10", "password": "..." }
// path-restore
{ "ref": "<.paths ref>", "confirm": true, "password": "..." }
```

- Ścieżka źródłowa musi być **bezwzględna** i znajdować się pod jedną z dozwolonych roots:
  `/storage/emulated`, `/data/media`, `/sdcard`, `/data`. Ścieżka, która nie istnieje, kończy
  się błędem `ERR_NO_PATH`, ścieżka poza dozwolonymi roots lub zawierająca `..` kończy się
  błędem `ERR_BAD_PATH`.
- `path-restore` zapisuje z powrotem do oryginalnej lokalizacji, więc jest destrukcyjne i
  wymaga `"confirm": true`, bramki o dużym tarciu, jak `special-restore`. `ref`, który nie jest
  prawidłową kopią ścieżki, kończy się błędem `ERR_BAD_REF`.
- Oba działają **odłączone**, odpytuj `progress` zwróconym `opid`.

### Kopia systemu plików /data/adb

`adb-backup` / `adb-restore` tworzą kopię i przywracają środowisko root pod /data/adb (moduły,
ich dane i konfiguracje), sterowane leniwym selektorem drzewa (`adb-list` po jednym poziomie, `adb-du`
dla rozmiaru folderu na żądanie).

- Całość lub wybiórczo na obu końcach: pomiń `paths` dla wszystkiego, albo przekaż wybrane pod-ścieżki
  (względne do /data/adb), przywracanie bierze te same `paths`.
- **Wierność per-plik:** archiwum zachowuje kontekst SELinux, właściciela i xattrs każdego pliku, a
  przywracanie na tym polega, NIGDY nie stosuje zbiorczego `chcon`, który spłaszczyłby heterogeniczne
  konteksty /data/adb i zepsuł root. `adb-restore` wypakowuje NA żywe drzewo, nigdy go nie kasuje.
- **Odwracalne:** zanim cokolwiek nadpisze, `adb-restore` robi migawkę rollbacku dokładnie tych
  ścieżek, które nadpisze (z tą samą wiernością per-plik), do `.adb_rollback/` poza /data/adb, nigdy
  nie usuwaną automatycznie, więc przywracanie można cofnąć, a jeśli tej migawki nie da się zrobić,
  przerywa, zamiast nadpisać w sposób nieodwracalny.
- Samoodniesienie: własne wyjście kopii i staging modułu są wykluczone, więc kopia nigdy nie zawiera
  samej siebie.
- `adb-index` zwraca zapisany wykaz plików kopii, aby przywracanie mogło pokazać jej drzewo, wybór w UI
  jest wyrażony w całości przez `paths` (w pełni zaznaczony folder to jedna ścieżka, częściowo
  zaznaczony schodzi do swoich zaznaczonych dzieci, więc lista wykluczeń nie jest potrzebna).
- `adb-restore` wymaga `"confirm": true` (bramka o dużym tarciu), oba działają odłączone, odpytuj `progress`.

### `update-check`

`update-check` zgłasza, czy opublikowano nowszą wersję modułu, aby agent (lub WebUI) mógł ją
pokazać. To **czasownik odczytu, który zwraca natychmiast**: **nie** jest odłączony, więc nie ma
`opid` do odpytywania. Uruchamiany wyłącznie przez wyraźne działanie użytkownika, pobiera
opublikowany manifest aktualizacji modułu (adres URL `updateJson` z `module.prop`) za pomocą
dołączonego `curl` przez żądanie HTTP po stronie roota, działa to poza WebView, więc nie podlega
CSP WebUI, i porównuje opublikowany `versionCode` z zainstalowanym. Nie przyjmuje **żadnych
argumentów**.

W razie powodzenia zwraca:

| Pole | Typ | Znaczenie |
|------|-----|-----------|
| `ok` | bool | `true` |
| `current_version` | string | zainstalowany versionName |
| `current_code` | int | zainstalowany versionCode |
| `latest_version` | string | opublikowany versionName |
| `latest_code` | int | opublikowany versionCode |
| `update_available` | bool | `true`, gdy `latest_code` jest większy niż `current_code` |
| `zipUrl` | string | adres URL opublikowanego zipa |
| `changelog` | string | adres URL opublikowanego changeloga |
| `notes` | string | informacje o wydaniu |

Jeśli nie ma adresu URL `updateJson`, żądanie sieciowe się nie powiedzie, lub manifestu nie da się
sparsować, zwraca `{"ok":false,"code":"ERR_UPDATE_CHECK"}`.

`update-check` tylko **zgłasza** dostępność i informacje o wydaniu, samą aktualizację wykonuje twój
menedżer roota (KernelSU / APatch / Magisk) poprzez `updateJson` modułu, nigdy ten czasownik.

## Bariery bezpieczeństwa, których twój agent musi przestrzegać

- **`ssaid` jest ściśle opt-in (domyślnie wyłączone).** Tworzy kopię / przywraca
  ANDROID_ID urządzenia przez przepisanie pliku systemowego, przywracanie stosuje się dopiero po restarcie, a
  poprzedni plik jest zawsze najpierw zapisywany dla rollbacku. Wysyłaj `"ssaid": true`
  tylko na bezpośrednie, zamierzone żądanie użytkownika, nigdy domyślnie.
- **Akcje modyfikujące (restore, delete, import) są destrukcyjne** i są logowane do
  lokalnej ścieżki audytu (`logs/audit.jsonl`). Przywracanie jest wierne (wipe-then-extract), więc
  przywraca aplikację do dokładnego stanu kopii. Potwierdź zamiar, zanim je wywołasz.
- **`system_settings` jest opt-in i destrukcyjne, dokładnie jak `ssaid`.** Jego przywrócenie
  nadpisuje ustawienia całego urządzenia, więc wysyłaj je tylko na bezpośrednie żądanie
  użytkownika, jest zabezpieczone jawną zgodą i zapisywane w ścieżce audytu.
- **Przywracanie jest idempotentne.** Surowe przywracania providera (messages/contacts/wifi/
  bluetooth/calendar) **zastępują** zamiast scalać, dane providera są czyszczone, a archiwum
  jest rozpakowywane na wierzch, więc ponowne przywrócenie tej samej kopii nie może zduplikować
  wierszy. `dns` i `system_settings` są ponownie stosowane idempotentnym `settings put`.
- **Rozpakowywanie archiwów jest zabezpieczone przed path traversal.** Przywracanie działa jako
  root, więc każde archiwum (restore, import, special-restore, path-restore) jest sprawdzane
  przed jakimkolwiek zapisem: takie, którego elementy używają ścieżek bezwzględnych lub zawierają
  `..`, jest z góry odrzucane z `ERR_UNSAFE_ARCHIVE`, zanim nastąpi choćby jeden destrukcyjny
  zapis (GNU tar działa też z `--no-absolute-names`). Zmanipulowane archiwum nigdy nie może
  wyjść poza swój katalog docelowy.
- **Nigdy nie osłabiaj** zachowania (SELinux/uid/gid/tryby/xattr) ani reguły APK (APK
  są zawsze skompresowane, nigdy zaszyfrowane, chyba że ustawiono `encrypt_apk`).
- Traktuj wyjście JSON jako źródło prawdy, sprawdzaj `ok`/`code`, odpytuj `progress`,
  i uwidaczniaj kody `ERR_*` zamiast zgadywać.

Zobacz [ARCHITECTURE.md](ARCHITECTURE.md) i
[FILE-STRUCTURE.md](FILE-STRUCTURE.md) dla wewnętrznych szczegółów.

<!-- doc-footer -->

---

> _Ta dokumentacja została wygenerowana za pomocą Claude (Anthropic) i jest utrzymywana przez VD171. Poprawki i ulepszenia są mile widziane, zobacz [CONTRIBUTING.md](CONTRIBUTING.md)._
