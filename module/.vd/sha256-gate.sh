#!/system/bin/sh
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
command -v ui_print >/dev/null 2>&1 || ui_print() { echo "$1"; }
command -v abort    >/dev/null 2>&1 || abort()    { echo "$1" >&2; exit 1; }

vd_sha256_gate() {
	_d="${1:-$MODPATH}"
	[ -n "$_d" ] && [ -d "$_d" ] || { ui_print "  ! sha256 gate: no payload dir, skipping"; return 0; }
	# capability probe: does this environment's sha256sum support -c ?
	_p="$_d/.vdprobe"; rm -rf "$_p"; mkdir -p "$_p" 2>/dev/null; echo vd >"$_p/f" 2>/dev/null
	if ! ( cd "$_p" && sha256sum f >f.sha256 2>/dev/null && sha256sum -c f.sha256 >/dev/null 2>&1 ); then
		rm -rf "$_p"; ui_print "  ! sha256sum -c unavailable; skipping .sha256 integrity gate"; return 0
	fi
	rm -rf "$_p"
	# verify every companion; a flag file lets the pipe-subshell signal the parent
	_bad="$_d/.vdbad"; rm -f "$_bad"
	find "$_d" -type f -name '*.sha256' | while IFS= read -r _s; do
		( cd "${_s%/*}" && sha256sum -c "${_s##*/}" >/dev/null 2>&1 ) || { ui_print "  ! sha256 mismatch: ${_s#$_d/}"; : >"$_bad"; }
	done
	if [ -f "$_bad" ]; then rm -f "$_bad"; abort "! Integrity check failed (.sha256 mismatch). Flash aborted, re-download the zip."; fi
	rm -f "$_bad"
	ui_print "  - integrity verified (.sha256)"
}

# --self-test: prove the gate verifies a matching .sha256 AND aborts a mismatch. A gate that
# cannot fail proves nothing. Runs each case in a subshell so the abort's exit stays contained.
if [ "${1:-}" = "--self-test" ]; then
	command -v sha256sum >/dev/null 2>&1 || { echo "SELF-TEST SKIP: sha256sum unavailable"; exit 0; }
	_st=$(mktemp -d)
	printf 'payload\n' > "$_st/f"; ( cd "$_st" && sha256sum f > f.sha256 )
	( vd_sha256_gate "$_st" ) >/dev/null 2>&1; _ok=$?
	printf 'tampered\n' > "$_st/f"   # file now mismatches its .sha256 companion
	( vd_sha256_gate "$_st" ) >/dev/null 2>&1; _bad=$?
	rm -rf "$_st"
	if [ "$_ok" = 0 ] && [ "$_bad" != 0 ]; then
		echo "SELF-TEST OK: matching .sha256 verifies (rc 0), a mismatch aborts (rc $_bad)"; exit 0
	fi
	echo "SELF-TEST FAIL: match rc=$_ok (want 0), mismatch rc=$_bad (want non-zero)"; exit 1
fi

vd_sha256_gate "$MODPATH"
