#!/bin/sh
set -eu
qml=keyboard/emoticons.qml
key=keyboard/EmojiPictureKey.qml
conf=keyboard/layouts_emoticons.conf
emoji_manifest=keyboard/emoji-manifest.tsv
install_manifest=keyboard/INSTALL_MANIFEST.txt
upgrade_manifest=keyboard/UPGRADE_MANIFEST.txt
assets=keyboard/twemoji/72x72
for required in "$qml" "$key" "$conf" "$emoji_manifest" "$install_manifest" "$upgrade_manifest" LICENSE keyboard/twemoji/LICENSE-GRAPHICS keyboard/twemoji/NOTICE; do test -r "$required"; done
grep -qx '\[emoticons.qml\]' "$conf"
grep -qx 'type=emojis' "$conf"
grep -q '^KeyboardLayout {' "$qml"
grep -q 'GridView {' "$qml"
grep -q 'flickableDirection: Flickable.VerticalFlick' "$qml"
grep -q 'text: unicodeText' "$qml"
grep -q '^BackgroundItem {' "$key"
grep -q 'onClicked: MInputMethodQuick.sendCommit(text)' "$key"
! grep -q 'KeyBase' "$key"
! grep -q 'keyType' "$key"
[ "$(grep -c 'ListElement {' "$qml")" -eq 260 ]
[ "$(find "$assets" -maxdepth 1 -type f -name '*.png' | wc -l)" -eq 260 ]
python3 - <<'PY'
from pathlib import Path
import csv, re, struct
qml=Path('keyboard/emoticons.qml').read_text(encoding='utf-8')
key=Path('keyboard/EmojiPictureKey.qml').read_text(encoding='utf-8')
for name,text in [('emoticons.qml',qml),('EmojiPictureKey.qml',key)]:
 assert text.count('{')==text.count('}'), f'{name}: unbalanced braces'
 assert '\ufffd' not in text, f'{name}: replacement character found'
rows=list(csv.DictReader(Path('keyboard/emoji-manifest.tsv').open(encoding='utf-8'),delimiter='\t'))
entries=re.findall(r'ListElement \{ category: "([^"]+)"; unicodeText: "([^"]+)"; assetFile: "([^"]+)" \}',qml)
expected=[(r['category'],r['unicodeText'],r['assetFile']) for r in rows]
assert entries == expected, 'QML mappings/order differ from emoji-manifest.tsv'
assert len(entries)==len(rows)==260
assert len({r['unicodeText'] for r in rows})==260 and len({r['assetFile'] for r in rows})==260
categories=['faces/emotions','gestures/people','hearts','animals/nature','food','activities','travel','objects','symbols']
assert list(dict.fromkeys(r['category'] for r in rows))==categories
assert [sum(r['category']==c for r in rows) for c in categories]==[59,31,15,40,30,20,25,25,15]
files={p.name for p in Path('keyboard/twemoji/72x72').glob('*.png')}
assert files=={r['assetFile'] for r in rows}, 'asset directory must exactly match manifest'
for r in rows:
 data=Path('keyboard/twemoji/72x72',r['assetFile']).read_bytes()
 assert data[:8]==b'\x89PNG\r\n\x1a\n', f"{r['assetFile']}: not PNG"
 assert struct.unpack('>II',data[16:24])==(72,72), f"{r['assetFile']}: unexpected dimensions"
# Every entry in the original 80-key keyboard remains; only the intended heart/victory selectors differ.
baseline='😀 😃 😄 😁 😆 😅 😂 🤣 😊 😇 🙂 😉 😍 🥰 😘 😋 😜 🤪 🤔 🤐 🤨 😎 🥳 🤗 😢 😭 😡 😱 😴 🤮 💩 👻 👍 👎 👏 🙌 👋 🤝 🙏 💪 🤞 ✌️ 👌 👉 👈 👆 👇 👀 ❤️ 🧡 💛 💚 💙 💜 🖤 💔 🐶 🐱 🐭 🐹 🐰 🦊 🐻 🐼 🐨 🐯 🦁 🐮 🐷 🐸 🐵 🐔 🐧 🐦 🦄 🐝 🦋 🐞 🐢 🐙'.split()
values={r['unicodeText'] for r in rows}
assert len(baseline)==80 and set(baseline)<=values, 'an original 80-key entry was lost'
for emoji in ('☹️','🖐️','✌️','☝️','❤️','❣️','🕷️','🌶️','🏎️','🏍️','✈️','⌨️','🖥️','🖨️','🖱️','☎️','🎙️','⚠️','♻️'):
 assert emoji in values, f'missing intended emoji-presentation sequence: {emoji}'
notice=Path('keyboard/twemoji/NOTICE').read_text(encoding='utf-8')
for text in ('jdecked/twemoji','v15.1.0','Jason Sofonia','Justine De Caires','2014-2021 Twitter','CC BY 4.0'): assert text in notice, f'NOTICE missing {text}'
install=Path('keyboard/INSTALL_MANIFEST.txt').read_text(encoding='utf-8')
for text in ('emoticons.qml','EmojiPictureKey.qml','layouts_emoticons.conf','twemoji/LICENSE-GRAPHICS','twemoji/NOTICE','twemoji/72x72/*.png','260 PNG'):
 assert text in install, f'INSTALL_MANIFEST missing {text}'
upgrade=Path('keyboard/UPGRADE_MANIFEST.txt').read_text(encoding='utf-8')
for text in ('260 PNG','emoji-manifest.tsv','emoticons.qml','EmojiPictureKey.qml','layouts_emoticons.conf','LICENSE-GRAPHICS','NOTICE'):
 assert text in upgrade, f'UPGRADE_MANIFEST missing {text}'
print('260 exact mappings, original 80 retained, 9 categories, PNGs, selectors, manifests, and licensing verified')
PY
qmltest_bin=/usr/lib64/qt5/bin/qmltestrunner
if test -x "$qmltest_bin"; then QT_QPA_PLATFORM=offscreen "$qmltest_bin" -input tests; else echo 'Qt 5 qmltestrunner unavailable; isolated touch test skipped' >&2; fi
echo 'Registration, lazy scrolling, direct commit, fixed controls, and asset checks passed'
