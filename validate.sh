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
grep -q 'positionViewAtIndex(firstIndex' "$qml"
grep -q 'asynchronous: true' "$key"
grep -q 'sourceSize.width' "$key"
grep -q '^BackgroundItem {' "$key"
grep -q 'onClicked: MInputMethodQuick.sendCommit(text)' "$key"
! grep -q 'KeyBase' "$key"
! grep -q 'keyType' "$key"
[ "$(grep -c 'unicodeText:' "$qml")" -eq 1897 ]
[ "$(find "$assets" -maxdepth 1 -type f -name '*.png' | wc -l)" -eq 1897 ]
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
assert len(entries)==len(rows)==1897
assert len({r['unicodeText'] for r in rows})==1897 and len({r['assetFile'] for r in rows})==1897
categories=['Smileys & Emotion','People & Body','Animals & Nature','Food & Drink','Travel & Places','Activities','Objects','Symbols','Flags']
assert list(dict.fromkeys(r['category'] for r in rows))==categories
assert [sum(r['category']==c for r in rows) for c in categories]==[167,385,153,135,218,85,262,223,269]
bar=re.findall(r'ListElement \{ name: "([^"]+)"; firstIndex: (\d+); iconFile: "([^"]+)" \}',qml)
assert [b[0] for b in bar]==categories
for name,idx,icon in bar:
 assert rows[int(idx)]['category']==name and (int(idx)==0 or rows[int(idx)-1]['category']!=name), f'bad firstIndex for {name}'
 assert icon in {r['assetFile'] for r in rows}
assert not any(0x1F3FB<=ord(ch)<=0x1F3FF for r in rows for ch in r['unicodeText']), 'skin-tone variant present'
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
for text in ('emoticons.qml','EmojiPictureKey.qml','layouts_emoticons.conf','twemoji/LICENSE-GRAPHICS','twemoji/NOTICE','twemoji/72x72/*.png','1897 PNG'):
 assert text in install, f'INSTALL_MANIFEST missing {text}'
upgrade=Path('keyboard/UPGRADE_MANIFEST.txt').read_text(encoding='utf-8')
for text in ('1897 PNG','emoji-manifest.tsv','emoticons.qml','EmojiPictureKey.qml','layouts_emoticons.conf','LICENSE-GRAPHICS','NOTICE'):
 assert text in upgrade, f'UPGRADE_MANIFEST missing {text}'
print('1897 exact mappings, original 80 retained, 9 categories, category bar, PNGs, selectors, manifests, and licensing verified')
PY
qmltest_bin=
for candidate in /usr/lib64/qt5/bin/qmltestrunner /usr/lib/qt5/bin/qmltestrunner "$(command -v qmltestrunner || true)"; do
  # Probe the runner: on Sailfish /usr/bin/qmltestrunner is a wrapper around a missing binary.
  if test -n "$candidate" && test -x "$candidate" && QT_QPA_PLATFORM=offscreen "$candidate" -help >/dev/null 2>&1; then qmltest_bin=$candidate; break; fi
done
if test -n "$qmltest_bin"; then
  QT_QPA_PLATFORM=offscreen QT_QUICK_BACKEND=software "$qmltest_bin" -input tests
  echo 'Registration, lazy scrolling, direct commit, fixed controls, asset checks and touch test passed'
else
  echo 'Qt 5 qmltestrunner unavailable; isolated touch test SKIPPED' >&2
  if test -n "${REQUIRE_QMLTEST:-}"; then exit 1; fi
  echo 'Registration, lazy scrolling, direct commit, fixed controls, and asset checks passed (touch test skipped)'
fi
