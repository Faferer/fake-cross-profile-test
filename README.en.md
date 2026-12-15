<p align="center">
  <a href="README.md"><img src="https://img.shields.io/badge/Русский-1b1b29?style=flat-square" alt="Русский"></a>
  <a href="README.en.md"><img src="https://img.shields.io/badge/English-16a34a?style=flat-square" alt="English"></a>
</p>

<p align="center">
  <img src="assets/readme-banner.png" alt="Fake Cross Profile Test: fork for ColorOS" width="100%">
</p>

<p align="center"><strong>Fork of Cross Profile Test App for custom and OEM Android ROMs.</strong></p>
<p align="center">Russian localization, dark theme fix, adaptive icon, and ready-to-install APK signed with the universal test-key.</p>

<p align="center">
  <a href="https://github.com/Faferer/fake-cross-profile-test/releases/latest"><img src="https://img.shields.io/github/v/release/Faferer/fake-cross-profile-test?style=for-the-badge&logo=github&label=Release&labelColor=14141f&color=16a34a" alt="Release"></a>
  <a href="https://github.com/Faferer/fake-cross-profile-test/releases/latest/download/FakeCrossProfileTest-ru.apk"><img src="https://img.shields.io/badge/APK-download-16a34a?style=for-the-badge&logo=android&logoColor=white&labelColor=14141f" alt="Download APK"></a>
  <a href="https://github.com/Faferer/fake-cross-profile-test/actions/workflows/ci.yml"><img src="https://img.shields.io/github/actions/workflow/status/Faferer/fake-cross-profile-test/ci.yml?branch=main&style=for-the-badge&logo=github&label=CI&labelColor=14141f&color=16a34a" alt="CI"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-Apache--2.0-1b1b29?style=for-the-badge&labelColor=14141f" alt="Apache-2.0"></a>
  <img src="https://img.shields.io/badge/Android-8%2B-1b1b29?style=for-the-badge&logo=android&logoColor=white&labelColor=14141f" alt="Android 8+">
  <a href="https://github.com/yezhiyi9670/fake-cross-profile-test"><img src="https://img.shields.io/badge/Upstream-GitHub-1b1b29?style=for-the-badge&logo=github&logoColor=white&labelColor=14141f" alt="Upstream"></a>
  <a href="https://boosty.to/faferer"><img src="https://img.shields.io/badge/Boosty-support-1b1b29?style=for-the-badge&logo=boosty&logoColor=white&labelColor=14141f" alt="Boosty"></a>
</p>

> [!WARNING]
> **This app may cause persistent system side effects. Use at your own risk.**
> While installed, some OEM firmware customizations are disabled. Back up your data before installing.

> [!TIP]
> Latest release APK: **[FakeCrossProfileTest-ru.apk](https://github.com/Faferer/fake-cross-profile-test/releases/latest/download/FakeCrossProfileTest-ru.apk)**.
> Signed with the same universal `test-key` as upstream, so it installs cleanly as an update over the original build.

## Contents

- [What it is](#what-it-is)
- [Fork changes](#fork-changes)
- [Screenshots](#screenshots)
- [Install and revert](#install-and-revert)
- [ColorOS side effects](#coloros-side-effects)
- [System "App installed" screen](#system-app-installed-screen)
- [Build from source](#build-from-source)
- [How it works](#how-it-works)
- [License and credits](#license-and-credits)

## What it is

An empty stub app using the package name `com.android.cts.crossprofilepermissioncontrol` and signed with Android's universal test key. On certain OEM ROMs (notably ColorOS and OnePlus), installing it disables several vendor modifications and restores stock Android behavior, such as the AOSP package installer instead of the ad-supported vendor installer.

Uninstalling and rebooting normally reverts everything, though some users have reported changes persisting until a factory reset.

## Fork changes

- **Russian localization**: added `values-ru` strings for the info screen (follows system language).
- **Dark theme fix**: replaced invisible light-on-light text with explicit `Theme.Material.Light` / `Theme.Material` (night) styles and `colorBackground` / `textColorPrimary` attributes.
- **App icon and system bars**: added an adaptive icon with `#34d399` green accent and density PNGs, plus matching status bar colors for light and dark modes.
- **Version bump and Gradle-free build**: version bumped above upstream for in-place updates, with `build-apk.ps1` packaging via `aapt2`, the original `classes.dex`, `zipalign`, and `apksigner`.

## Screenshots

| Dark theme | Light theme |
|---|---|
| ![Dark](docs/screenshot-dark-ru.png) | ![Light](docs/screenshot-light-ru.png) |

## Install and revert

1. Download [FakeCrossProfileTest-ru.apk](https://github.com/Faferer/fake-cross-profile-test/releases/latest/download/FakeCrossProfileTest-ru.apk).
2. Install it as a regular APK (you do not need to open it for the effect to apply).
3. **Reboot your phone**.

To revert: uninstall the app and reboot. If the gesture pill still renders with the wrong color, toggle navigation mode (Gestures to 3-button and back), check `oplus_gesture_handle_cui_enable=1`, and restart System UI.

## ColorOS side effects

Depending on the ROM build and launcher, users have reported:

- the gesture navigation bar stops adapting its background color;
- some settings pages (such as refresh rate controls) disappear;
- other vendor tweaks may stop working.

On OnePlus 16 / ColorOS 17, the gesture bar and refresh-rate settings remained intact during testing.

## System "App installed" screen

White-on-white text on the system post-install confirmation screen comes from ColorOS (`com.oplus.appdetail` / `com.android.packageinstaller`), not this app. Use `pm install`, `adb install`, or [Android-CN-To-Global-Toolkit](https://github.com/Faferer/Android-CN-To-Global-Toolkit) to bypass that system dialog.

## Build from source

Requires Android SDK (`build-tools 34.0.0`, `platforms/android-33/android.jar`) and JDK 21:

```powershell
powershell -ExecutionPolicy Bypass -File build-apk.ps1 -Sdk <path-to-android-sdk>
```

## How it works

Cross Profile Test App comes from [Google CTS](https://source.android.google.cn/docs/compatibility/cts/downloads#android-13). Even an empty APK with package name `com.android.cts.crossprofilepermissioncontrol` and the universal key in [`test-key/`](test-key/) triggers the OEM mod disable behavior; the exact firmware check behind it is undocumented.

## License and credits

- Upstream: [yezhiyi9670/fake-cross-profile-test](https://github.com/yezhiyi9670/fake-cross-profile-test), **Apache-2.0** ([LICENSE](LICENSE)).
- Russian fork, dark theme fix, and icon: [Faferer](https://github.com/Faferer).

See [CONTRIBUTING.md](CONTRIBUTING.md) and [SECURITY.md](SECURITY.md). Optional support: [Boosty](https://boosty.to/faferer).
