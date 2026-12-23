#!/bin/sh
set -eu

rpm_file=${1:?usage: validate-rpm.sh PACKAGE.rpm}
root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
actual=$(mktemp)
expected=$(mktemp)
trap 'rm -f "$actual" "$expected"' EXIT HUP INT TERM

rpm -qpl "$rpm_file" | LC_ALL=C sort > "$actual"
{
  printf '%s\n' \
    /usr/share/licenses/harbour-keyboard-emoticons/LICENSE \
    /usr/share/maliit/plugins/com/jolla/layouts/EmojiPictureKey.qml \
    /usr/share/maliit/plugins/com/jolla/layouts/emoticons.qml \
    /usr/share/maliit/plugins/com/jolla/layouts/layouts_emoticons.conf \
    /usr/share/maliit/plugins/com/jolla/layouts/twemoji \
    /usr/share/maliit/plugins/com/jolla/layouts/twemoji/72x72 \
    /usr/share/maliit/plugins/com/jolla/layouts/twemoji/LICENSE-GRAPHICS \
    /usr/share/maliit/plugins/com/jolla/layouts/twemoji/NOTICE
  awk -F '\t' 'NR > 1 { print "/usr/share/maliit/plugins/com/jolla/layouts/twemoji/72x72/" $3 }' "$root/keyboard/emoji-manifest.tsv"
} | LC_ALL=C sort > "$expected"

diff -u "$expected" "$actual"
test "$(rpm -qp --qf '%{ARCH}\n' "$rpm_file")" = noarch
test "$(rpm -qp --qf '%{VERSION}\n' "$rpm_file")" = "$(awk '/^Version:/ {print $2}' "$root/rpm/harbour-keyboard-emoticons.spec")"
rpm -qp --requires "$rpm_file" | grep -Fx 'jolla-keyboard >= 0.10.4'
! rpm -qp --scripts "$rpm_file" | grep -q .
test "$(grep -c "\.png$" "$actual")" -eq "$(awk 'NR > 1' "$root/keyboard/emoji-manifest.tsv" | wc -l)"
! grep -E '^/usr/share($|/maliit$|/maliit/plugins$|/maliit/plugins/com$|/maliit/plugins/com/jolla$|/maliit/plugins/com/jolla/layouts$)' "$actual"
printf 'Validated exact RPM payload, noarch metadata, dependency, and absence of scriptlets\n'
