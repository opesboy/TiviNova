#!/bin/sh
# TiviNova Installer - Version 1.0.18 (Python 3 + Python 2.7)
VERSION='1.0.18'
BASE='https://raw.githubusercontent.com/opesboy/TiviNova/main'
FILE='enigma2-plugin-skins-tivinova_1.0.18_all.ipk'
DEB='enigma2-plugin-skins-tivinova_1.0.18_all.deb'
PKG_NAME='enigma2-plugin-skins-tivinova'
SHA256='d0cf0c6a56298ca3b34f3ff2dcf17170ba9609e977d7cdad12783a46ed1f1870'
NEED_KB=26000
ok() { echo "[ OK ] $*"; }
info() { echo "[ .. ] $*"; }
fail() { echo "[FAIL] $*" >&2; exit 1; }
[ "$(id -u)" = 0 ] || fail 'Run as root'
cat <<'BANNER'
----------------------------------------------------------------
                    TiviNova - online installer
                         Version 1.0.18
----------------------------------------------------------------
BANNER
IMAGE=''
if [ -f /etc/image-version ]; then
    D=$(grep -i '^distro=' /etc/image-version | head -n1 | cut -d= -f2)
    V=$(grep -iE '^(imageversion|version)=' /etc/image-version | head -n1 | cut -d= -f2)
    [ -n "$D" ] && IMAGE="$D $V"
fi
[ -z "$IMAGE" ] && [ -f /etc/vtiversion.info ] && IMAGE="VTi $(head -n1 /etc/vtiversion.info)"
[ -z "$IMAGE" ] && IMAGE='Enigma2'
PY=''
for p in python3 python2.7 python python2; do
    if command -v "$p" >/dev/null 2>&1 && "$p" -c 'import sys,hashlib; sys.exit(0 if sys.version_info[0]==3 or sys.version_info[:2]==(2,7) else 1)' 2>/dev/null; then
        PY=$p
        break
    fi
done
[ -n "$PY" ] || fail 'Python 2.7 or 3 required'
ok "Image: $IMAGE"
ok "Python: $($PY -c 'import sys; print("%d.%d" % sys.version_info[:2])')"
info "Latest version: $VERSION"
if command -v dpkg >/dev/null 2>&1; then
    MGR=dpkg
    FILE="$DEB"
    CUR=$(dpkg-query -W -f='${Version}' "$PKG_NAME" 2>/dev/null)
    STATUS=$(dpkg-query -W -f='${Status}' "$PKG_NAME" 2>/dev/null)
    [ "$STATUS" = 'install ok installed' ] || CUR=''
elif command -v opkg >/dev/null 2>&1; then
    MGR=opkg
    CUR=$(opkg status "$PKG_NAME" 2>/dev/null | awk '/^Version:/ {v=$2} /^Status: .* installed$/ {installed=1} END {if(installed) print v}')
else
    fail 'No supported package manager found'
fi
if [ -n "$CUR" ]; then
    info "Installed version: $CUR"
else
    info 'Installed version: none'
fi
free_kb() {
    df -k "$1" 2>/dev/null | awk 'NR>1 {v=$(NF-2)} END {print v+0}'
}
TMPDIR=''
for d in /tmp /var/volatile/tmp /media/hdd /media/usb; do
    [ -d "$d" ] && [ -w "$d" ] || continue
    if [ "$(free_kb "$d")" -ge 25000 ]; then
        TMPDIR="$d"
        break
    fi
done
[ -n "$TMPDIR" ] || fail 'Not enough free space to download the package'
FLASH=$(free_kb /usr)
info "Free space: download area $(free_kb "$TMPDIR") kB, receiver flash $FLASH kB"
[ "$FLASH" -ge "$NEED_KB" ] || fail "Receiver flash needs at least $NEED_KB kB free"
WORK=$(mktemp -d "$TMPDIR/tivinova.XXXXXX") || fail 'Cannot create temporary directory'
trap 'rm -rf "$WORK"' 0
trap 'exit 1' HUP INT TERM
P="$WORK/$FILE"
info 'Downloading the package ...'
wget -q -O "$P" "$BASE/$FILE" 2>/dev/null || curl -fLsS -o "$P" "$BASE/$FILE" || fail 'Download failed - check internet and TLS certificates'
[ -s "$P" ] || fail 'Downloaded file is empty'
ok "Downloaded $(( $(wc -c < "$P") / 1024 )) kB"
"$PY" - "$P" "$SHA256" <<'PY'
import sys, hashlib
h=hashlib.sha256()
with open(sys.argv[1], 'rb') as f:
    for block in iter(lambda: f.read(131072), b''):
        h.update(block)
sys.exit(0 if h.hexdigest()==sys.argv[2] else 1)
PY
[ "$?" = 0 ] || fail 'Checksum error - file is damaged, try again'
ok 'Checksum verified'
info "Installing TiviNova $VERSION ..."
if [ "$MGR" = dpkg ]; then
    dpkg -i --force-overwrite "$P" || fail 'Install failed'
    INSTALLED=$(dpkg-query -W -f='${Version}|${Status}' "$PKG_NAME" 2>/dev/null)
    [ "$INSTALLED" = "$VERSION|install ok installed" ] || fail 'Package configuration incomplete'
else
    opkg install --force-reinstall --force-downgrade --force-overwrite "$P" || fail 'Install failed'
    INSTALLED=$(opkg status "$PKG_NAME" 2>/dev/null | awk '/^Version:/ {v=$2} /^Status: .* installed$/ {installed=1} END {if(installed) print v}')
    [ "$INSTALLED" = "$VERSION" ] || fail 'Package configuration incomplete'
fi
[ -f /usr/share/enigma2/TiviNova/skin.xml ] || fail 'Skin files not found'
ok "TiviNova $VERSION installed"
info 'Choose TiviNova in the skin settings, then restart the Enigma2 GUI.'
exit 0
