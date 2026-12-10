# Sailfish OS 5.2 color emoji keyboard layout

This project stages an additional selectable Jolla/Maliit keyboard layout. It does not modify the active keyboard or any system file.

## Current safe state

The custom layout is not installed or active. Installing into the root-owned layout directory requires separate user approval and privileged action. No installation or publishing is performed by this repository's validation.

## Layout

`keyboard/emoticons.qml` provides a vertically flickable, clipped grid containing **80** picture keys (8 columns in portrait, 12 in landscape). The set includes common faces, gestures, hearts, and animals. The fixed bottom row retains ABC/previous-layout, space, enter, and backspace controls. Split mode is disabled because a scrolling grid cannot preserve the stock split-row geometry safely.

Each grid delegate handles its own click, following the installed `HwrLayout.qml` precedent for clickable delegates inside a `SilicaFlickable`. A click calls the installed `MInputMethodQuick.sendCommit(text)` API directly. The `GridView` steals a gesture after it becomes a drag, so a tap commits one emoji while a vertical drag scrolls without selecting keys along its path. The delegate deliberately is not a `KeyBase` and has no `keyType`, avoiding keyboard-wide drag-selection behavior.

`allowSwipeGesture` remains disabled, but the effect of this property on horizontal layout switching is not established by the installed QML and must be tested on-device.

![Emoticons keyboard showing a teal grid of colorful animal emoji keys](docs/emoticons-keyboard.png)

*The initial 80-emoji Emoticons layout running on Sailfish OS 5.2.*

## Licensing and third-party material

Project-authored QML, scripts, tests, and documentation are Copyright 2026 Jussi Rantala and licensed under the BSD 3-Clause License in `LICENSE`.

The 80 bundled PNG files are separate third-party material: unmodified Twemoji graphics from [`jdecked/twemoji` v15.1.0](https://github.com/jdecked/twemoji/tree/v15.1.0/assets/72x72), licensed under **CC BY 4.0**, not BSD-3-Clause. Upstream identifies copyrights for the project as Copyright (c) 2022-present Jason Sofonia & Justine De Caires and Copyright (c) 2014-2021 Twitter. Attribution and source details are in `keyboard/twemoji/NOTICE`; the complete graphics license is in `keyboard/twemoji/LICENSE-GRAPHICS`.

No other copied project material is known. The layout structure was informed by installed Jolla QML APIs and precedent, but no Jolla source block is copied into this repository.

## Proposed privileged installation (not performed)

The complete source-to-destination list is in `keyboard/INSTALL_MANIFEST.txt`. Installation must add the listed files under `/usr/share/maliit/plugins/com/jolla/layouts/` without replacing stock files. Files should be root-owned and mode 0644; directories should be mode 0755.

After an approved installation, restart the keyboard/session, enable **Emoticons** in Settings > Text input > Keyboards, and add `emoticons.qml` to the device's existing enabled-layout list. Generic example only:

```
['first-existing-layout.qml', 'second-existing-layout.qml', 'emoticons.qml']
```

Record the exact original enabled-layout value before changing it. Do not enable both emoji-type layouts simultaneously; Sailfish settings treats `type=emojis` specially.

## Exact safe rollback

Before testing, save the original enabled-layout setting and note its dconf key using the same settings tooling used to change it. Rollback must:

1. Restore that exact original value before removing files.
2. Disable **Emoticons** in Settings if it remains listed.
3. Remove only these added paths:
   - `/usr/share/maliit/plugins/com/jolla/layouts/emoticons.qml`
   - `/usr/share/maliit/plugins/com/jolla/layouts/EmojiPictureKey.qml`
   - `/usr/share/maliit/plugins/com/jolla/layouts/layouts_emoticons.conf`
   - `/usr/share/maliit/plugins/com/jolla/layouts/twemoji/` (only after verifying it contains only this manifest's `NOTICE`, `LICENSE-GRAPHICS`, and 80 PNGs)
4. Restart the keyboard/session using the same device-supported method used after installation, or reboot.
5. Confirm the original layouts switch and type normally and that Emoticons no longer appears.

Do not use a guessed dconf key or overwrite an unrecorded current list. The precise key is device/version dependent and must be captured during the separately approved installation procedure.

## Validation

From the project directory run:

```sh
./validate.sh
```

It checks registration, the self-click/direct-commit path, absence of `KeyBase`/`keyType` in the grid delegate, 80 unique mappings, PNG signatures and dimensions, attribution/license files, and manifest coverage. Where available, it also runs an isolated Qt Quick Test that verifies a tap fires exactly one delegate click and a vertical drag is stolen by a `Flickable` without clicking.

The files were compared with installed Sailfish OS 5.2 `HwrLayout.qml` (`SilicaFlickable` plus clickable `BackgroundItem` delegates) and `InputHandler.qml`/other installed users of `MInputMethodQuick.sendCommit`. The isolated test checks Qt 5.6 pointer delivery, not the complete Maliit environment.

## On-device test plan (requires separate approval)

After recording rollback state and installing only the manifest:

1. Tap several emojis at the top and after scrolling; each tap must insert exactly one mapped Unicode string.
2. Slowly drag and flick vertically starting on delegates; scrolling must insert nothing.
3. Verify swipe-down-to-close from an appropriate area outside the grid.
4. Test portrait and landscape sizing, clipping, and scrolling.
5. Test ABC/previous-layout, space, enter, and press/hold backspace.
6. Switch repeatedly among existing layouts and Emoticons.
7. Test insertion in multiple applications, including `❤` and `✌`, which intentionally follow stock mappings without U+FE0F and may render text-style in some apps.
8. Perform the rollback above and verify restoration.

Actual rendering, Maliit integration, orientation behavior, and application insertion remain manual on-device tests. No system files, settings, active layouts, phone UI, or application data were changed in this pass.
