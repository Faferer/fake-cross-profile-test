<p align="center">
  <img src="assets/readme-banner.png" alt="Fake Cross Profile Test: русский форк для ColorOS" width="100%">
</p>

<p align="center">
  <strong>Русский</strong> · <a href="README.en.md">English</a> · <a href="https://github.com/Faferer/fake-cross-profile-test/releases/latest/download/FakeCrossProfileTest-ru.apk">Скачать APK</a> · <a href="https://github.com/yezhiyi9670/fake-cross-profile-test">Оригинал</a> · <a href="https://github.com/Faferer/fake-cross-profile-test/issues">Issues</a> · <a href="https://boosty.to/faferer">Boosty</a>
</p>

<p align="center">
  <a href="https://github.com/Faferer/fake-cross-profile-test/releases/latest"><img src="https://img.shields.io/github/v/release/Faferer/fake-cross-profile-test?style=flat-square&label=release&labelColor=080d0b&color=16a34a" alt="Release"></a>
  <a href="https://github.com/Faferer/fake-cross-profile-test/actions/workflows/ci.yml"><img src="https://img.shields.io/github/actions/workflow/status/Faferer/fake-cross-profile-test/ci.yml?branch=main&style=flat-square&label=ci&labelColor=080d0b&color=16a34a" alt="CI"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-Apache--2.0-0d1612?style=flat-square&labelColor=080d0b" alt="Apache-2.0"></a>
</p>

Форк тестового приложения Cross Profile Test App (`com.android.cts.crossprofilepermissioncontrol`) с русским интерфейсом, исправленной тёмной темой, адаптивной иконкой и той же подписью универсальным `test-key`. При установке на ряд OEM-прошивок (включая ColorOS и OnePlus) оно отключает часть фирменных модификаций и возвращает стандартный установщик APK Android вместо рекламного.

> [!WARNING]
> Пока пакет установлен, прошивка отключает часть своих OEM-механизмов. Пользователи также сообщали о случаях, когда изменения сохранялись до сброса настроек. Сделайте резервную копию перед установкой.

## Установка и откат

1. Скачайте **[FakeCrossProfileTest-ru.apk](https://github.com/Faferer/fake-cross-profile-test/releases/latest/download/FakeCrossProfileTest-ru.apk)**.
2. Установите APK как обычное приложение (ставится обновлением поверх оригинала за счёт общего `test-key`). Открывать не нужно.
3. **Перезагрузите телефон**.

Для отката удалите приложение и перезагрузитесь. Если жестовая панель осталась с неправильным цветом фона, переключите навигацию (Жесты → 3 кнопки → Жесты), проверьте `oplus_gesture_handle_cui_enable=1` и перезапустите System UI.

<p align="center">
  <img src="docs/screenshot-dark-ru.png" alt="Тёмная тема" width="240">&nbsp;&nbsp;&nbsp;&nbsp;
  <img src="docs/screenshot-light-ru.png" alt="Светлая тема" width="240">
</p>

## Что изменено в форке

- **Русский язык**: добавлена локализация `values-ru` для информационного экрана.
- **Тёмная тема и системные бары**: явные темы `Theme.Material.Light` / `Theme.Material` (night) и атрибуты `colorBackground` / `textColorPrimary` убрали невидимый светлый текст в тёмной теме ColorOS; статус-бар подстраивается под тему.
- **Иконка и сборка**: добавлена адаптивная иконка с зелёным акцентом `#34d399` и PNG под все плотности, код версии поднят выше оригинала, а `build-apk.ps1` собирает APK без Gradle через `aapt2`, оригинальный `classes.dex` и `apksigner`.

## Побочные эффекты и окно «Приложение установлено»

В зависимости от сборки ColorOS могут пропадать отдельные страницы настроек (например, выбор герцовки экрана) или ломаться адаптивный фон жестовой панели (на OnePlus 16 / ColorOS 17 эти проблемы не воспроизводились).

Белый текст на белом фоне в системном экране после установки APK относится к самой прошивке ColorOS (`com.oplus.appdetail` / `com.android.packageinstaller`), это приложение на него не влияет. Ставьте APK через `pm install`, `adb install` или [Android-CN-To-Global-Toolkit](https://github.com/Faferer/Android-CN-To-Global-Toolkit), чтобы не видеть этот системный диалог.

<details>
<summary>Сборка из исходников и принцип работы</summary>

Нужны Android SDK (`build-tools 34.0.0`, `platforms/android-33/android.jar`) и JDK 21:

```powershell
powershell -ExecutionPolicy Bypass -File build-apk.ps1 -Sdk <путь-к-android-sdk>
```

Cross Profile Test App взят из [Google CTS](https://source.android.google.cn/docs/compatibility/cts/downloads#android-13). Разбор на OnePlus 9R показал, что код внутри не играет роли: срабатывает сам факт наличия пакета `com.android.cts.crossprofilepermissioncontrol`, подписанного тестовым ключом из [`test-key/`](test-key/).

</details>

Основано на [yezhiyi9670/fake-cross-profile-test](https://github.com/yezhiyi9670/fake-cross-profile-test), лицензия **Apache-2.0** ([LICENSE](LICENSE)). См. [CONTRIBUTING.md](CONTRIBUTING.md) и [SECURITY.md](SECURITY.md).
