<p align="center">
  <img src="assets/readme-banner.png" alt="Fake Cross Profile Test — русский форк для ColorOS" width="100%">
</p>

<p align="center"><strong>Форк тестового приложения Cross Profile Test App — ломает часть OEM-модификаций в кастомных Android ROM.</strong></p>
<p align="center">Русский интерфейс · исправленная тёмная тема · готовый APK · та же подпись универсальным test-key.</p>

<p align="center">
  <a href="https://github.com/Faferer/fake-cross-profile-test/releases/latest"><img src="https://img.shields.io/github/v/release/Faferer/fake-cross-profile-test?style=for-the-badge&logo=github&label=Release&color=16a34a" alt="Release"></a>
  <a href="https://github.com/Faferer/fake-cross-profile-test/releases/latest/download/FakeCrossProfileTest-ru.apk"><img src="https://img.shields.io/badge/%E2%AC%87%EF%B8%8F_APK-16a34a?style=for-the-badge&logo=android&logoColor=white" alt="Download APK"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-Apache--2.0-3b82f6?style=for-the-badge" alt="Apache-2.0"></a>
  <img src="https://img.shields.io/badge/Android-8%2B-3ddc84?style=for-the-badge&logo=android&logoColor=white" alt="Android 8+">
  <img src="https://img.shields.io/badge/ColorOS-OnePlus-eb1c24?style=for-the-badge" alt="ColorOS / OnePlus">
</p>

<p align="center">
  <a href="https://github.com/yezhiyi9670/fake-cross-profile-test"><img src="https://img.shields.io/badge/%D0%9E%D1%80%D0%B8%D0%B3%D0%B8%D0%BD%D0%B0%D0%BB-334155?style=for-the-badge&logo=github&logoColor=white" alt="Upstream"></a>
  <a href="https://boosty.to/faferer"><img src="https://img.shields.io/badge/Boosty-%D0%9F%D0%BE%D0%B4%D0%B4%D0%B5%D1%80%D0%B6%D0%B0%D1%82%D1%8C-F15F2C?style=for-the-badge&logo=boosty&logoColor=white" alt="Boosty"></a>
</p>

> [!WARNING]
> **Приложение может нанести необратимый вред системе. Используйте на свой страх и риск.**
> Это эксплойт, а не обычная программа: пока пакет установлен, некоторые OEM-модификации
> прошивки отключаются. Перед установкой сделайте резервную копию данных.

> [!TIP]
> Скачать готовый APK: **[FakeCrossProfileTest-ru.apk](https://github.com/Faferer/fake-cross-profile-test/releases/latest/download/FakeCrossProfileTest-ru.apk)**.
> Он подписан тем же универсальным `test-key`, что и оригинал, поэтому ставится поверх
> оригинальной сборки и сохраняет эффект.

## Содержание

- [Что это](#что-это)
- [Что изменено в форке](#что-изменено-в-форке)
- [Скриншоты](#скриншоты)
- [Установка и откат](#установка-и-откат)
- [Побочные эффекты на ColorOS](#побочные-эффекты-на-coloros)
- [Окно «Приложение установлено» — это не форк](#окно-приложение-установлено--это-не-форк)
- [Сборка из исходников](#сборка-из-исходников)
- [Как это работает](#как-это-работает)
- [Лицензия и благодарности](#лицензия-и-благодарности)

## Что это

Приложение с именем пакета `com.android.cts.crossprofilepermissioncontrol`, подписанное
универсальным тестовым ключом Android. При установке на некоторые OEM-прошивки (в частности
ColorOS / OnePlus) оно ломает часть OEM-модификаций и возвращает ванильное поведение Android —
например, штатный установщик APK вместо брендового с рекламой.

Обычно удаления приложения и перезагрузки достаточно, чтобы вернуть всё как было. Но, как
сообщали пользователи, **некоторые изменения могут остаться навсегда** и потребовать сброса
к заводским настройкам. **USE AT YOUR OWN RISK.**

## Что изменено в форке

Форк сохраняет имя пакета и универсальную тестовую подпись, чтобы ставиться обновлением
поверх оригинальной сборки и давать тот же эффект.

* **Русская локализация** — `values-ru` для всего информационного экрана (язык берётся из системы).
* **Исправленная тёмная тема** — раньше окно было белым со светлым текстом в тёмной теме ColorOS.
  Теперь используются явные темы `Theme.Material.Light` / `Theme.Material` (night) и цвета
  `colorBackground` / `textColorPrimary`, текст читается в обеих темах.
* **Иконка приложения** — тёмный квадрат с зелёным акцентом `#34d399` в общем стиле проектов; adaptive-иконка и PNG под все плотности.
* **Системные бары** — цвет статус-бара совпадает с фоном темы, иконки статус-бара читаются в светлой и тёмной теме.
* Версия поднята до **1.3** (`versionCode 4`), чтобы ставиться обновлением.
* Сборка без Gradle: `build-apk.ps1` (`aapt2` + оригинальный `classes.dex` + `apksigner` с `test-key/`).

## Скриншоты

| Тёмная тема | Светлая тема |
|---|---|
| ![Dark](docs/screenshot-dark-ru.png) | ![Light](docs/screenshot-light-ru.png) |

## Установка и откат

1. Скачайте [FakeCrossProfileTest-ru.apk](https://github.com/Faferer/fake-cross-profile-test/releases/latest/download/FakeCrossProfileTest-ru.apk).
2. Установите как обычное приложение (нужен только этот APK, открывать его не обязательно).
3. **Перезагрузите телефон** — эффект обычно проявляется после перезагрузки.

**Откат:** удалите приложение и перезагрузите систему. Если жестовая панель всё ещё
выглядит неправильно, переключите режим навигации (Жесты → 3 кнопки → Жесты), проверьте
`oplus_gesture_handle_cui_enable=1` и перезапустите System UI.

## Побочные эффекты на ColorOS

Это эксплойт, а не обычное приложение. Пока пакет установлен, ColorOS отключает часть своих
OEM-кастомизаций. Сообщённые эффекты:

* жестовая навигационная панель перестаёт подстраиваться под фон (чёрная или белая везде);
* пропадают некоторые страницы и опции настроек (например, частота обновления экрана);
* другие вендорские твики могут сломаться.

**Удалите приложение и перезагрузитесь** — у пользователей, сообщивших о проблеме, это
возвращает систему. На OnePlus 16 / ColorOS 17 воспроизвести проблему с полосой не удалось:
настройки оставались прежними, полоса работала нормально, поэтому точный триггер зависит
от сборки ROM или лаунчера.

## Окно «Приложение установлено» — это не форк

Белый на белом экран успеха после установки APK — это **системный интерфейс ColorOS**, а не
это приложение. Он есть и в `com.oplus.appdetail` (`InstallFinishActivity`,
`layout_process_success`), и в нативном `com.android.packageinstaller` — оба используют одни
и те же ночные цвета COUI (`coui_color_label_primary` = `#e6ffffff` на
`coui_color_background_with_card` = `#ffffffff`). Приложение не может изменить этот экран.

Если он мешает, устанавливайте APK без финального экрана: `pm install` / `adb install` или
кнопкой установки в Android-CN-To-Global-Toolkit. Собственный информационный экран
приложения — другое окно; его тёмная тема исправлена в этом форке.

## Сборка из исходников

Нужны Android SDK с `build-tools 34.0.0`, `platforms/android-33/android.jar` и JDK 21
(скрипт по умолчанию ищет SDK в `E:\Android\android-sdk`):

```powershell
powershell -ExecutionPolicy Bypass -File build-apk.ps1 -Sdk <путь-к-android-sdk>
```

Скрипт собирает ресурсы через `aapt2`, берёт оригинальный `classes.dex` из
`app/release/FakeCrossProfileTest.apk`, выравнивает `zipalign` и подписывает `apksigner`
ключом из `test-key/`.

## Как это работает

Cross Profile Test App — часть [Google CTS](https://source.android.google.cn/docs/compatibility/cts/downloads#android-13).
В 2023 году автор видео [обнаружил](https://www.bilibili.com/video/BV1Ph4y157Vu/?p=1), что
установка этого приложения ломает рекламный установщик APK в ColorOS и заставляет систему
использовать ванильный Android-установщик. Другие пользователи также сообщали откат к
ванильному поведению, например виду виртуальных кнопок.

> «Surprisingly, it crashed! But don't worry. The magic has been injected.» — автор видео.

Что именно даёт эффект (исследование на OnePlus 9R):

* открывать приложение и нажимать кнопку не нужно — достаточно установить и перезагрузиться;
* в исходном коде нет ничего особенного: оно просто проверяет Cross Profile, который стал
  стандартом ещё в Android 12;
* после распаковки через `apktool` и удаления компонентов выяснилось, что Cross Profile тут
  ни при чём: пустое приложение без разрешений и кода всё равно работает;
* главное — имя пакета `com.android.cts.crossprofilepermissioncontrol` и подпись универсальным
  тестовым ключом Android (см. [`test-key/`](test-key/));
* точный механизм влияния на OEM-модификации до сих пор не выяснен.

## Лицензия и благодарности

* Оригинал: [yezhiyi9670/fake-cross-profile-test](https://github.com/yezhiyi9670/fake-cross-profile-test), лицензия **Apache-2.0** (см. [LICENSE](LICENSE)).
* Русский форк и исправление тёмной темы: [Faferer](https://github.com/Faferer).
* `com.android.cts.crossprofilepermissioncontrol`, `classes.dex` и универсальный `test-key` взяты из оригинального проекта.
