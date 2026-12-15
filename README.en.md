<p align="center">
  <img src="assets/readme-banner.png" alt="Fake Cross Profile Test: fork for ColorOS" width="100%">
</p>

<p align="center">
  <a href="README.md">Русский</a> · <strong>English</strong> · <a href="https://github.com/Faferer/fake-cross-profile-test/releases/latest/download/FakeCrossProfileTest-ru.apk">Download APK</a> · <a href="https://github.com/yezhiyi9670/fake-cross-profile-test">Upstream</a> · <a href="https://github.com/Faferer/fake-cross-profile-test/issues">Issues</a> · <a href="https://boosty.to/faferer">Boosty</a>
</p>

<p align="center">
  <a href="https://github.com/Faferer/fake-cross-profile-test/releases/latest"><img src="https://img.shields.io/github/v/release/Faferer/fake-cross-profile-test?style=flat-square&label=release&labelColor=080d0b&color=16a34a" alt="Release"></a>
  <a href="https://github.com/Faferer/fake-cross-profile-test/actions/workflows/ci.yml"><img src="https://img.shields.io/github/actions/workflow/status/Faferer/fake-cross-profile-test/ci.yml?branch=main&style=flat-square&label=ci&labelColor=080d0b&color=16a34a" alt="CI"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-Apache--2.0-0d1612?style=flat-square&labelColor=080d0b" alt="Apache-2.0"></a>
</p>

Fork of Cross Profile Test App (`com.android.cts.crossprofilepermissioncontrol`) with Russian localization, dark theme fix, adaptive icon, and the same universal `test-key` signature. On certain OEM ROMs (notably ColorOS and OnePlus), installing it disables vendor tweaks and restores the stock AOSP package installer.

> [!WARNING]
> While installed, OEM customizations are partially disabled. Some users have reported changes persisting until a factory reset. Back up your data first.

## Install and revert

1. Download **[FakeCrossProfileTest-ru.apk](https://github.com/Faferer/fake-cross-profile-test/releases/latest/download/FakeCrossProfileTest-ru.apk)**.
2. Install it normally (updates directly over the upstream build thanks to the shared `test-key`). No need to open the app.
3. **Reboot your phone**.

To revert, uninstall the app and reboot. If the gesture pill still looks broken, toggle navigation mode (Gestures → 3-button → Gestures), check `oplus_gesture_handle_cui_enable=1`, and restart System UI.

<p align="center">
  <img src="docs/screenshot-dark-ru.png" alt="Dark theme" width="240">&nbsp;&nbsp;&nbsp;&nbsp;
  <img src="docs/screenshot-light-ru.png" alt="Light theme" width="240">
</p>

## Fork changes

- **Russian localization**: added `values-ru` strings for the info screen.
- **Dark theme and status bar**: explicit `Theme.Material.Light` / `Theme.Material` (night) styles and `colorBackground` / `textColorPrimary` attributes fix unreadable white-on-white text in ColorOS dark mode.
- **Icon and Gradle-free build**: added an adaptive `#34d399` green icon with all density PNGs, bumped version above upstream for clean updates, and added `build-apk.ps1` (`aapt2` + original `classes.dex` + `apksigner`).

## Side effects and "App installed" dialog

Depending on the ColorOS build, some settings pages (such as refresh rate) may disappear or the gesture bar background may stop adapting (neither reproduced on OnePlus 16 / ColorOS 17). White-on-white text on the system post-install confirmation belongs to ColorOS itself (`com.oplus.appdetail` / `com.android.packageinstaller`); use `pm install`, `adb install`, or [Android-CN-To-Global-Toolkit](https://github.com/Faferer/Android-CN-To-Global-Toolkit) to bypass it.

<details>
<summary>Build from source and technical background</summary>

Requires Android SDK (`build-tools 34.0.0`, `platforms/android-33/android.jar`) and JDK 21:

```powershell
powershell -ExecutionPolicy Bypass -File build-apk.ps1 -Sdk <path-to-android-sdk>
```

Derived from [Google CTS](https://source.android.google.cn/docs/compatibility/cts/downloads#android-13). Testing on OnePlus 9R showed that code inside the APK does not matter: the trigger is the `com.android.cts.crossprofilepermissioncontrol` package name signed with the key in [`test-key/`](test-key/).

</details>

Based on [yezhiyi9670/fake-cross-profile-test](https://github.com/yezhiyi9670/fake-cross-profile-test), **Apache-2.0** ([LICENSE](LICENSE)). See [CONTRIBUTING.md](CONTRIBUTING.md) and [SECURITY.md](SECURITY.md).
