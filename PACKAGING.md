# RPM packaging and releases

This packaging integrates the reviewed 260-entry baseline without changing its QML, configuration, art, or canonical manifest. The RPM contains only the runtime files listed by `keyboard/INSTALL_MANIFEST.txt`, plus the project license in the RPM license directory.

## Build reproducibly

Install `rpmbuild`, `rpm`, Python 3, and standard POSIX tools, then run as an unprivileged user:

```sh
./scripts/build-rpm.sh
./scripts/validate-rpm.sh dist/harbour-keyboard-emoticons-1.0.0-1.noarch.rpm
(cd dist && sha256sum -c SHA256SUMS)
```

The build uses a temporary RPM top directory, a fixed changelog epoch (or the current Git commit timestamp), timestamp clamping, and disables binary postprocessing because this is a data-only package. That also avoids relying on GNU-only postprocessing commands on Sailfish hosts where tools may be BusyBox implementations. The output is a noarch RPM and `SHA256SUMS`; nothing is installed.

The package requires `jolla-keyboard >= 0.10.4`. This is not a guessed Sailfish release mapping: `0.10.4-1.18.1.jolla` is the package owning `/usr/share/maliit/plugins/com/jolla/layouts` in the installed Sailfish OS 5.2 baseline used to review the QML APIs. No claim is made for older keyboard packages.

The package deliberately has no `%pre`, `%post`, `%preun`, or `%postun` scriptlets. It does not change dconf, enable the layout, restart Maliit, or own shared directories above its `twemoji` subtree.

## Migrating a manual installation

If these same paths were previously copied by hand, first back them up and compare them with `keyboard/INSTALL_MANIFEST.txt`. Installing the RPM over unowned files makes those files package-owned; a later RPM removal will remove them. Do not remove unrelated layouts or a shared `twemoji` directory unless you have verified its complete contents. After package installation, enable **Emoticons** using the normal Sailfish Settings UI and restart/reboot only by the device-supported method if needed. The package performs neither action.

## CI and release behavior

`build.yml` runs for main, pull requests, and manual dispatch with read-only repository permission. It validates the source, builds the RPM, checks the exact payload independently, verifies the checksum, and uploads a workflow artifact.

`release.yml` is separate because it needs `contents: write`. It runs only for version-like tags, rejects anything not exactly `vX.Y.Z`, and requires `X.Y.Z` to equal the spec `Version`. It rebuilds and validates rather than trusting another workflow's artifact, then creates the corresponding GitHub Release and attaches the RPM and checksum. Actions are pinned to full commit IDs. Creating or pushing a tag is intentionally outside these instructions.

Before an intentional release, update `Version`, `Release`, and `%changelog`, merge directly to `main` according to repository policy, confirm the main build, and only then create the matching annotated tag. Do not tag from an unreviewed commit.
