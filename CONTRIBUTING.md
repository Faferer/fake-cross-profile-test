# Contributing

Pull requests for translations, theme fixes, and documentation are welcome.

1. Keep `com.android.cts.crossprofilepermissioncontrol` package name and `test-key/` signature intact so updates install over upstream builds.
2. Verify `build-apk.ps1` produces a valid signed APK with `apksigner verify`.
3. Keep all UI strings free of hardcoded version numbers in docs.
