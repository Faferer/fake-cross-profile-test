# Fake Cross Profile Test

> **This app may cause irreversible damage to your system. USE AT YOUR OWN RISK.**

## Fork changes (Faferer)

This fork keeps the original package name and the universal test signature, so it updates over the upstream build and keeps the same effect. Changes:

* **Russian localization** — `values-ru` for the whole info screen (the app follows the system language).
* **Dark theme fix** — the screen used to be white with light text on ColorOS dark mode. The activity now uses explicit `Theme.Material.Light` / `Theme.Material` (night) themes, `colorBackground` and `textColorPrimary`, so the text is readable in both modes.
* Version bumped to **1.1** (`versionCode 2`) so it installs as an update.
* Build without Gradle: `build-apk.ps1` (aapt2 + original `classes.dex` + apksigner with `test-key`).

Download: [**FakeCrossProfileTest-ru.apk**](https://github.com/Faferer/fake-cross-profile-test/releases/latest/download/FakeCrossProfileTest-ru.apk)

Build: `powershell -ExecutionPolicy Bypass -File build-apk.ps1 -Sdk <android-sdk>` (needs build-tools 34.0.0 and platform android-33).

Original project: [yezhiyi9670/fake-cross-profile-test](https://github.com/yezhiyi9670/fake-cross-profile-test), Apache-2.0.

## Screenshots

| Dark theme | Light theme |
|---|---|
| ![Dark](docs/screenshot-dark-ru.png) | ![Light](docs/screenshot-light-ru.png) |

## Known side effects (ColorOS)

This is an exploit, not a normal app: while the package is installed, ColorOS disables some of its OEM customizations. Reported side effects:

* the gesture navigation bar stops adapting to the background (black or white everywhere);
* some stock settings pages/options disappear (for example refresh-rate options);
* other vendor tweaks may break.

**Uninstall the app and reboot** — this restores the system for the users who reported it. If the gesture bar is still wrong after that, toggle navigation mode (Gestures → 3-button → Gestures), check `oplus_gesture_handle_cui_enable=1`, and restart System UI. We could not reproduce the bar issue on a OnePlus 16 / ColorOS 17: settings stayed the same and the bar behaved normally, so the exact trigger depends on the ROM/launcher build.

## Not this app: the "App installed / App updated" window

The white-on-white success screen after installing an APK is **ColorOS system UI**, not this app. It exists in both `com.oplus.appdetail` (`InstallFinishActivity`, `layout_process_success`) and the native `com.android.packageinstaller` — both use the same COUI night colors (`coui_color_label_primary` = `#e6ffffff` on `coui_color_background_with_card` = `#ffffffff`). The app cannot change that screen.

If you need to avoid it, install APKs silently with `pm install` / `adb install` (no finish UI), or use the toolkit's install button. The app's own info screen is a different window; its dark theme is fixed in this fork.

## tl;dr

It is essentially a useless app named `com.android.cts.crossprofilepermissioncontrol`, signed using the universal test key.

This app is made to replicate a certain effect of the Cross Profile Test App. When installed on some OEM-customized ROMs, it will accidentally break some of the OEM's mods, and can hopefully remove some OEM shitfuckery and reveal some hidden options.

Normally, uninstalling this app and rebooting will revert all changes. However, as reported by some users, **some changes may be permanent and cannot be easily reverted without a factory reset**. USE AT YOUR OWN RISK.

## About Cross Profile Test

Cross Profile Test App is a part of [Google's CTS kit](https://source.android.google.cn/docs/compatibility/cts/downloads#android-13). In 2023, a video-maker [found that](https://www.bilibili.com/video/BV1Ph4y157Vu/?p=1) installing this app will break the ad-filled and potentially jailed APK installer in ColorOS and force the system into using vanilla Android APK installer instead. Other users also reported that many aspects of the user experience had been reverted to vanilla, for example, the appearance of the virtual buttons.

"Surprisingly, it crashed! But don't worry. The magic has been injected." the author said in the video. So what is that magic exactly? I tried to figure out with my own OnePlus 9R phone.

- First I found that one do not need to open the app and click on the button to make it work. Just install and reboot, then it will work.
- I read the source code of the app, and there's nothing special. It just tries to test the Cross Profile functionality, which has already become a standard in Android 12.
- I tried to unpack the app with apktool, remove some components and repack. I found that the Cross Profile Test is completely irrelevant with the issue, and an empty app that requests no permission and has virtually no java code or resources still works.
- Finally I spotted the difference. For the app to work, it must have package name `com.android.cts.crossprofilepermissioncontrol` and must be signed using the universal test key used in Android test builds. See the [test-key](./test-key/) folder.

However, I cannot explain HOW it breaks OEM mods. Perhaps I will do this later, or someone else can set out to find out.
