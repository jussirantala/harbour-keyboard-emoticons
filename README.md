# Sailfish OS 5.2 color emoji keyboard layout

This project stages an additional selectable Jolla/Maliit keyboard layout. It does not modify the active keyboard or any system file.

## Repository scope

This repository only stages and validates files. It does not inspect or assume the state of any particular device, and it performs no installation, settings change, publishing, or other system modification. Installation into the root-owned layout directory is a separate, explicitly approved operation.

## Layout

`keyboard/emoticons.qml` provides a vertically flickable, clipped grid containing **260** picture keys (8 columns in portrait, 12 in landscape). It retains all 80 entries from the original keyboard and expands them in nine groups: faces/emotions (59), gestures/people (31), hearts (15), animals/nature (40), food (30), activities (20), travel (25), objects (25), and symbols (15). `keyboard/emoji-manifest.tsv` is the canonical mapping and asset inventory; the QML model is generated from it and validation requires an exact match. The fixed bottom row retains ABC/previous-layout, space, enter, and backspace controls. Split mode is disabled because a scrolling grid cannot preserve the stock split-row geometry safely.

Each grid delegate handles its own click, following the installed `HwrLayout.qml` precedent for clickable delegates inside a `SilicaFlickable`. A click calls the installed `MInputMethodQuick.sendCommit(text)` API directly. The `GridView` steals a gesture after it becomes a drag, so a tap commits one emoji while a vertical drag scrolls without selecting keys along its path. The delegate deliberately is not a `KeyBase` and has no `keyType`, avoiding keyboard-wide drag-selection behavior.

`allowSwipeGesture` remains disabled, but the effect of this property on horizontal layout switching is not established by the installed QML and must be tested on-device.

![Emoticons keyboard showing a teal grid of colorful animal emoji keys](docs/emoticons-keyboard.png)

*Screenshot of the initial 80-emoji Emoticons layout running on Sailfish OS 5.2; the current layout contains 260 emoji.*

## Licensing and third-party material

Project-authored QML, scripts, tests, and documentation are Copyright 2026 Jussi Rantala and licensed under the BSD 3-Clause License in `LICENSE`.

The 260 bundled PNG files are separate third-party material: unmodified Twemoji graphics from [`jdecked/twemoji` v15.1.0](https://github.com/jdecked/twemoji/tree/v15.1.0/assets/72x72), licensed under **CC BY 4.0**, not BSD-3-Clause. Upstream identifies copyrights for the project as Copyright (c) 2022-present Jason Sofonia & Justine De Caires and Copyright (c) 2014-2021 Twitter. Attribution and source details are in `keyboard/twemoji/NOTICE`; the complete graphics license is in `keyboard/twemoji/LICENSE-GRAPHICS`.

No other copied project material is known. The layout structure was informed by installed Jolla QML APIs and precedent, but no Jolla source block is copied into this repository.

## Baseline upgrade considerations

`keyboard/UPGRADE_MANIFEST.txt` describes the staged upgrade from 80 to 260 entries. The expansion retains every original key while keeping the same registration, direct-commit delegate, geometry, controls, local Twemoji origin, and notices. The intentional U+FE0F upgrades for ambiguous symbols such as `❤️` and `✌️` are retained.

A future installer must first back up the existing layout to the explicitly named destination in that manifest and verify its inventory. Copy new pictures first, then supporting files, and atomically replace `emoticons.qml` last. Restore is likewise inventory-driven; do not use blanket removal. This repository does not perform the privileged operation.

## Proposed privileged installation (not performed)

The complete source-to-destination list is in `keyboard/INSTALL_MANIFEST.txt`. Installation must add the listed files under `/usr/share/maliit/plugins/com/jolla/layouts/` without replacing stock files. Files should be root-owned and mode 0644; directories should be mode 0755.

After an approved installation, restart the keyboard/session, enable **Emoticons** in Settings > Text input > Keyboards, and add `emoticons.qml` to the device's existing enabled-layout list. Generic example only:

```
['first-existing-layout.qml', 'second-existing-layout.qml', 'emoticons.qml']
```

Record the exact original enabled-layout value before changing it. Do not enable both emoji-type layouts simultaneously; Sailfish settings treats `type=emojis` specially.

## Exact safe rollback

Before upgrading an existing 80-entry installation, save the original enabled-layout value and its device-specific settings key. Back up the installed layout to `/var/lib/sailfish-emoticons-layout/backups/80-emoji-before-260/`, including the three named QML/conf files, both notice/license files, and the complete `twemoji/72x72/` directory. Record and verify a sorted path/checksum inventory there.

Rollback must restore the exact original settings value, atomically restore `emoticons.qml`, restore `EmojiPictureKey.qml` and `layouts_emoticons.conf`, then restore the exact backed-up notice/license and PNG paths. Verify every restored path and checksum against the backup inventory before restarting the keyboard/session. Remove only expansion paths identified by a verified pre/post inventory; never remove the whole `twemoji/` directory or use a blanket wildcard removal.

For a fresh installation with no prior layout, remove only the exact paths recorded as newly created during that installation. Settings keys and restart commands vary by Sailfish OS/device version; capture and reuse the supported tooling for that device rather than guessing.

## RPM packaging and CI

Reproducible, unprivileged RPM build instructions, manual-install migration notes, and GitHub Actions release behavior are documented in [PACKAGING.md](PACKAGING.md). Packaging and CI do not install files, alter settings, restart Maliit, or publish unless an intentional matching version tag is pushed.

## Validation

From the project directory run:

```sh
./validate.sh
```

It checks registration, the self-click/direct-commit path, absence of `KeyBase`/`keyType` in the grid delegate, 260 unique mappings in nine ordered categories, PNG signatures and dimensions, attribution/license files, and manifest coverage. Where available, it also runs an isolated Qt Quick Test that verifies a tap fires exactly one delegate click and a vertical drag is stolen by a `Flickable` without clicking.

The files were compared with installed Sailfish OS 5.2 `HwrLayout.qml` (`SilicaFlickable` plus clickable `BackgroundItem` delegates) and `InputHandler.qml`/other installed users of `MInputMethodQuick.sendCommit`. The isolated test checks Qt 5.6 pointer delivery, not the complete Maliit environment.

## On-device test plan (requires separate approval)

After recording rollback state and installing only the manifest:

1. Tap several emojis at the top and after scrolling; each tap must insert exactly one mapped Unicode string.
2. Slowly drag and flick vertically starting on delegates; scrolling must insert nothing.
3. Verify swipe-down-to-close from an appropriate area outside the grid.
4. Test portrait and landscape sizing, clipping, and scrolling.
5. Test ABC/previous-layout, space, enter, and press/hold backspace.
6. Switch repeatedly among existing layouts and Emoticons.
7. Test insertion in multiple applications, including ambiguous symbols such as `❤️`, `✌️`, `✈️`, and `⚠️`, which now include U+FE0F to request emoji presentation.
8. Perform the rollback above and verify restoration.

The expanded grid uses `GridView` delegates, so only visible and cached keys are instantiated. Actual rendering, Maliit integration, orientation behavior, and application insertion remain manual on-device tests. No system files, settings, active layouts, phone UI, or application data were changed in this pass.
