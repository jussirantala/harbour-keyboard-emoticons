# Emoticons keyboard for Sailfish OS

A color emoji keyboard layout for Sailfish OS 5.2 that adds 1,897 Twemoji emoji to
the Jolla (Maliit) keyboard. The layout presents a vertically scrolling grid;
tapping a key inserts one emoji, dragging scrolls without inserting. Released as
a noarch RPM on [GitHub Releases](https://github.com/jussirantala/harbour-keyboard-emoticons/releases).

![Emoticons keyboard layout with a grid of colorful animal emoji](docs/emoticons-keyboard.png)

## Features

- 1,897 color emoji: every fully-qualified emoji of Unicode Emoji 15.1 except
  skin-tone variants, in Unicode order, in the nine official groups: Smileys &
  Emotion (167), People & Body (385), Animals & Nature (153), Food & Drink (135),
  Travel & Places (218), Activities (85), Objects (262), Symbols (223),
  Flags (269).
- Category bar above the grid: tap a group icon to jump to its first emoji.
- Vertically scrolling grid: 8 columns in portrait, 12 in landscape.
- Tap inserts one emoji; dragging scrolls the view without inserting.
- Bottom row: ABC (return to previous layout), space, enter, backspace.
- Ambiguous symbols (❤️ ✌️ ✈️ ⚠️) are sent with U+FE0F to force emoji
  presentation.
- **Known limitations:** skin-tone modifier variants (U+1F3FB..U+1F3FF) are
  left out to keep the grid usable, so people/hand emoji are only available in
  the default yellow tone. 👁️‍🗨️ (eye in speech bubble) is left out because the
  asset name does not match the naming rule.
- Split mode is not supported (the scrolling grid cannot preserve split-row geometry).

## Installation

Download the RPM from [GitHub Releases](https://github.com/jussirantala/harbour-keyboard-emoticons/releases)
(v1.1.0) and install it:

```sh
devel-su pkcon install-local harbour-keyboard-emoticons-1.1.0-1.noarch.rpm
```

Alternatively, tap the `.rpm` file in the file manager to trigger installation.

Then enable **Emoticons** in **Settings > Text input > Keyboards** and switch
to it with the keyboard's normal layout switching.

**Note:** Do not enable this layout together with the stock emoji layout; both
are registered as `type=emojis` and conflict. If the layout does not appear after
installation, restart the keyboard:

```sh
systemctl --user restart maliit-server
```

or reboot.

## Uninstall

Disable the layout in Settings first, then:

```sh
devel-su pkcon remove harbour-keyboard-emoticons
```

## Building

From the repository root:

```sh
./validate.sh
./scripts/build-rpm.sh
./scripts/validate-rpm.sh dist/harbour-keyboard-emoticons-1.1.0-1.noarch.rpm
```

`keyboard/emoji-manifest.tsv` is the canonical emoji list, generated with
`scripts/generate-emoji.py emoji-test.txt <twemoji v15.1.0>/assets/72x72`; the QML model must
match it exactly and `validate.sh` enforces this. Packaging and release details
are in [PACKAGING.md](PACKAGING.md).

The RPM requires `jolla-keyboard >= 0.10.4` and contains no scriptlets.

## How it works

`keyboard/emoticons.qml` is a category bar above a clipped `GridView` of `EmojiPictureKey`
(`BackgroundItem`) delegates. Each delegate calls
`MInputMethodQuick.sendCommit(text)` directly on click rather than being a
`KeyBase`, so the keyboard's drag-selection behavior does not apply: once a
gesture becomes a drag, the `GridView` takes it and scrolls. This follows the
stock `HwrLayout.qml` pattern for clickable delegates inside a flickable.

## License

Project-authored QML, scripts, tests, and documentation are Copyright 2026
Jussi Rantala, licensed under the BSD 3-Clause License in `LICENSE`.

The 1,897 bundled PNG files are separate third-party material: unmodified
Twemoji graphics from [jdecked/twemoji v15.1.0](https://github.com/jdecked/twemoji/tree/v15.1.0/assets/72x72),
licensed under **CC BY 4.0**. Upstream identifies copyrights as Copyright (c)
2022-present Jason Sofonia & Justine De Caires and Copyright (c) 2014-2021
Twitter. Attribution details are in `keyboard/twemoji/NOTICE`; the full graphics
license is in `keyboard/twemoji/LICENSE-GRAPHICS`.
