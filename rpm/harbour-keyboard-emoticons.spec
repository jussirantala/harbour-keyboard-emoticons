Name:           harbour-keyboard-emoticons
Version:        1.1.0
Release:        1
Summary:        Color emoji keyboard layout for Sailfish OS
License:        BSD-3-Clause AND CC-BY-4.0
URL:            https://github.com/jussirantala/harbour-keyboard-emoticons
BuildArch:      noarch
Requires:       jolla-keyboard >= 0.10.4

# This is a data-only package. Avoid host-specific binary postprocessing; in
# particular, Sailfish build hosts may expose BusyBox implementations.
%global __os_install_post %{nil}
%global layoutdir /usr/share/maliit/plugins/com/jolla/layouts

%description
An additional selectable Sailfish/Jolla Maliit keyboard layout containing
1897 color emoji. Graphics are unmodified Twemoji v15.1.0 assets.

%prep
# The build script supplies the reviewed checkout as %%{_sourcedir}.

%build
# No compilation is required.

%install
install -d %{buildroot}%{layoutdir}/twemoji/72x72
install -d %{buildroot}/usr/share/licenses/%{name}
install -m 0644 %{_sourcedir}/LICENSE %{buildroot}/usr/share/licenses/%{name}/
install -m 0644 %{_sourcedir}/keyboard/emoticons.qml %{buildroot}%{layoutdir}/
install -m 0644 %{_sourcedir}/keyboard/EmojiPictureKey.qml %{buildroot}%{layoutdir}/
install -m 0644 %{_sourcedir}/keyboard/layouts_emoticons.conf %{buildroot}%{layoutdir}/
install -m 0644 %{_sourcedir}/keyboard/twemoji/LICENSE-GRAPHICS %{buildroot}%{layoutdir}/twemoji/
install -m 0644 %{_sourcedir}/keyboard/twemoji/NOTICE %{buildroot}%{layoutdir}/twemoji/
install -m 0644 %{_sourcedir}/keyboard/twemoji/72x72/*.png %{buildroot}%{layoutdir}/twemoji/72x72/

%files
%license /usr/share/licenses/%{name}/LICENSE
%{layoutdir}/emoticons.qml
%{layoutdir}/EmojiPictureKey.qml
%{layoutdir}/layouts_emoticons.conf
%dir %{layoutdir}/twemoji
%{layoutdir}/twemoji/LICENSE-GRAPHICS
%{layoutdir}/twemoji/NOTICE
%dir %{layoutdir}/twemoji/72x72
%{layoutdir}/twemoji/72x72/*.png

%changelog
* Fri Dec 25 2026 Jussi Rantala - 1.1.0-1
- Full Emoji 15.1 set (1897 emoji, no skin tones) with a category bar.

* Thu Jan 01 2026 Jussi Rantala - 1.0.0-1
- Package the reviewed 260-emoji Sailfish OS 5.2 baseline.
