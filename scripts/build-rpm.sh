#!/bin/sh
set -eu

root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
out=${1:-"$root/dist"}
top=$(mktemp -d "${TMPDIR:-/tmp}/emoticons-rpmbuild.XXXXXX")
trap 'rm -rf "$top"' EXIT HUP INT TERM

"$root/validate.sh"
mkdir -p "$out" "$top/BUILD" "$top/BUILDROOT" "$top/RPMS" "$top/SOURCES" "$top/SPECS" "$top/SRPMS"
cp "$root/rpm/harbour-keyboard-emoticons.spec" "$top/SPECS/"

SOURCE_DATE_EPOCH=${SOURCE_DATE_EPOCH:-$(git -C "$root" log -1 --format=%ct 2>/dev/null || printf '1767225600')}
export SOURCE_DATE_EPOCH
rpmbuild -bb "$top/SPECS/harbour-keyboard-emoticons.spec" \
  --define "_topdir $top" \
  --define "_sourcedir $root" \
  --define "_source_date_epoch $SOURCE_DATE_EPOCH" \
  --define "_source_date_epoch_from_changelog 1" \
  --define "clamp_mtime_to_source_date_epoch 1"

rm -f "$out"/*.rpm "$out/SHA256SUMS"
find "$top/RPMS" -type f -name '*.rpm' -exec cp '{}' "$out/" ';'
(
  cd "$out"
  sha256sum ./*.rpm > SHA256SUMS
)
printf 'RPM and checksum written to %s\n' "$out"
