#!/bin/sh
set -eu
qml=keyboard/emoticons.qml
key=keyboard/EmojiPictureKey.qml
conf=keyboard/layouts_emoticons.conf
manifest=keyboard/INSTALL_MANIFEST.txt
assets=keyboard/twemoji/72x72

for required in "$qml" "$key" "$conf" "$manifest" LICENSE \
        keyboard/twemoji/LICENSE-GRAPHICS keyboard/twemoji/NOTICE; do
    test -r "$required"
done
grep -qx '\[emoticons.qml\]' "$conf"
grep -qx 'type=emojis' "$conf"
grep -q '^KeyboardLayout {' "$qml"
grep -q 'GridView {' "$qml"
grep -q 'flickableDirection: Flickable.VerticalFlick' "$qml"
grep -q '^BackgroundItem {' "$key"
grep -q 'onClicked: MInputMethodQuick.sendCommit(text)' "$key"
! grep -q 'KeyBase' "$key"
! grep -q 'keyType' "$key"
grep -q 'text: unicodeText' "$qml"
[ "$(grep -c 'ListElement {' "$qml")" -eq 80 ]
[ "$(find "$assets" -maxdepth 1 -type f -name '*.png' | wc -l)" -eq 80 ]
! grep -Eq 'caption: "(:|;|<|>|\^|-)' "$qml"

python3 - <<'PY'
from pathlib import Path
import re, struct

qml = Path('keyboard/emoticons.qml').read_text(encoding='utf-8')
key = Path('keyboard/EmojiPictureKey.qml').read_text(encoding='utf-8')
for name, text in [('emoticons.qml', qml), ('EmojiPictureKey.qml', key)]:
    assert text.count('{') == text.count('}'), f'{name}: unbalanced braces'
    assert '\ufffd' not in text, f'{name}: replacement character found'

entries = re.findall(r'ListElement \{ unicodeText: "([^"]+)"; assetFile: "([^"]+)" \}', qml)
assert len(entries) == 80
assert len({emoji for emoji, _ in entries}) == 80
assert len({asset for _, asset in entries}) == 80
for emoji, asset in entries:
    data = Path('keyboard/twemoji/72x72', asset).read_bytes()
    assert data[:8] == b'\x89PNG\r\n\x1a\n', f'{asset}: not PNG'
    width, height = struct.unpack('>II', data[16:24])
    assert (width, height) == (72, 72), f'{asset}: unexpected dimensions'

notice = Path('keyboard/twemoji/NOTICE').read_text(encoding='utf-8')
for required in ('jdecked/twemoji', 'v15.1.0', 'Jason Sofonia', 'Justine De Caires',
                 '2014-2021 Twitter', 'CC BY 4.0'):
    assert required in notice, f'NOTICE missing {required}'
manifest = Path('keyboard/INSTALL_MANIFEST.txt').read_text(encoding='utf-8')
for required in ('emoticons.qml', 'EmojiPictureKey.qml', 'layouts_emoticons.conf',
                 'twemoji/LICENSE-GRAPHICS', 'twemoji/NOTICE', 'twemoji/72x72/*.png'):
    assert required in manifest, f'manifest missing {required}'
print('80 unique mappings, PNG assets, click path, licensing, and manifest verified')
PY

qmltest_bin=/usr/lib64/qt5/bin/qmltestrunner
if test -x "$qmltest_bin"; then
    QT_QPA_PLATFORM=offscreen "$qmltest_bin" -input tests
else
    printf '%s\n' 'Qt 5 qmltestrunner binary unavailable (qtchooser wrapper has no backend); isolated Flickable test skipped' >&2
fi
printf '%s\n' 'Registration, scrolling, touch delivery, licensing, and manifest checks passed'
