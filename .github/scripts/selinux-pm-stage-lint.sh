#!/usr/bin/env sh
# ======================================================================
#  MAGNUS BACKUP  ::  root backup & restore, no grant prompt
#  Full app/data backup & restore as root: KernelSU/APatch/Magisk WebUI.
#
#  Copyright (C) 2026  VD171
#  SPDX-License-Identifier: AGPL-3.0-or-later
#
#  Free software under the GNU AGPL v3 or later. NETWORK COPYLEFT: run a
#  modified version, even as a service, and you MUST offer its source.
#
#  Site           : https://vd171.ru
#  Site           : https://vd.priv8.ru
#  Site           : https://vd171.github.io/VD-Modules/
#  Source         : https://github.com/VD171/VD-Backup
#  GitHub         : @VD171 https://github.com/VD171
#  XDA-Developers : @VD171 https://xdaforums.com/m/vd171.4699873/
#  XDA thread     : https://xdaforums.com/t/VD-Backup.4807267/
#  Telegram       : @VD_Priv8 https://t.me/VD_Priv8
#  Channel        : @Priv8_VD https://t.me/Priv8_VD
#  Discord        : @VD.Priv8 https://discord.com/users/1296831918989639721
#  E-mail         : vd.priv8@pm.me
# ======================================================================
set -u

if [ "${1:-}" = "--self-test" ]; then
	# A /data/adb APK read on the SAME line as an install must FAIL; staging in /data/local/tmp first
	# (two lines) must PASS. (SELinux: system_server cannot read /data/adb -> silent install failure.)
	st=$(mktemp -d); mkdir -p "$st/good/module" "$st/bad/module"
	printf '#!/system/bin/sh\ncp /data/adb/modules/x/app.apk /data/local/tmp/app.apk\npm install -r /data/local/tmp/app.apk\n' > "$st/good/module/install.sh"
	printf '#!/system/bin/sh\npm install -r /data/adb/modules/x/app.apk\n' > "$st/bad/module/install.sh"
	"$0" "$st/good" >/dev/null 2>&1 && _ok=0 || _ok=$?
	"$0" "$st/bad"  >/dev/null 2>&1 && _bad=0 || _bad=$?
	rm -rf "$st"
	if [ "${_ok:-9}" = 0 ] && [ "${_bad:-9}" = 1 ]; then
		echo "SELF-TEST OK: staged-in-tmp install passes, /data/adb direct install FAILs"; exit 0
	fi
	echo "SELF-TEST FAIL: good=$_ok (want 0), bad=$_bad (want 1)"; exit 1
fi

ROOT="${1:?usage: selinux-pm-stage-lint.sh <module-root>}"
[ -d "$ROOT" ] || { echo "not a directory: $ROOT" >&2; exit 2; }

hits=0
# Scripts that could run an install: shell + WebUI JS. Scan the module's RUNTIME scripts only
# (module/, webroot, root helpers); skip .git and CI tooling (.github/, tooling/), those are
# build-time, and this guard's own vendored copy lives there and would self-match its examples.
files="$(find "$ROOT" -type f \( -name '*.sh' -o -name '*.js' \) ! -path '*/.git/*' ! -path '*/.github/*' ! -path '*/tooling/*' 2>/dev/null)"

OIFS=$IFS; IFS='
'   # split the find list on newline only, so a space in the module-root path cannot break it
for f in $files; do
	[ -f "$f" ] || continue
	# A line that BOTH invokes an install AND names a /data/adb APK source:
	#   - pm install-write ... /data/adb/foo.apk
	#   - cat /data/adb/foo.apk | pm install -S ... -
	#   - pm install -r /data/adb/foo.apk
	# Require the /data/adb path to end in an APK-ish extension so plain state
	# paths under /data/adb (config, baseline) never false-positive.
	matches="$(grep -nE 'install' "$f" 2>/dev/null \
		| grep -E '(pm|cmd[[:space:]]+package)[[:space:]]+install' \
		| grep -E '/data/adb/[^"'"'"' ]*\.(apk|apks|xapk|apkm|apex)')" || true
	[ -z "$matches" ] && continue
	printf '%s\n' "$matches" | while IFS= read -r m; do
		ln="${m%%:*}"
		echo "::error::$f:$ln pm install reads an APK from /data/adb, system_server cannot read adb_data_file under SELinux strict and the install aborts SILENTLY; stage the APK in /data/local/tmp first"
	done
	n="$(printf '%s\n' "$matches" | grep -c .)"
	hits=$((hits + n))
done
IFS=$OIFS

if [ "$hits" -gt 0 ]; then
	echo "FAIL: $hits pm-install path(s) read an APK from /data/adb (silent avc-denied abort on device)"
	exit 1
fi
echo "OK: no pm install reads an APK from /data/adb (staging in /data/local/tmp respected)"
