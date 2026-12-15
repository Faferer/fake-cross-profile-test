<p align="center">
  <a href="README.md"><img src="https://img.shields.io/badge/Русский-16a34a?style=flat-square" alt="Русский"></a>
  <a href="README.en.md"><img src="https://img.shields.io/badge/English-1b1b29?style=flat-square" alt="English"></a>
</p>

<p align="center">
  <img src="assets/readme-banner.png" alt="Fake Cross Profile Test: русский форк для ColorOS" width="100%">
</p>

<p align="center"><strong>Форк тестового приложения Cross Profile Test App для кастомных и OEM-прошивок Android.</strong></p>
<p align="center">Русский интерфейс, исправленная тёмная тема, адаптивная иконка и готовый APK с универсальным test-key.</p>

<p align="center">
  <a href="https://github.com/Faferer/fake-cross-profile-test/releases/latest"><img src="https://img.shields.io/github/v/release/Faferer/fake-cross-profile-test?style=for-the-badge&logo=github&label=Release&labelColor=14141f&color=16a34a" alt="Release"></a>
  <a href="https://github.com/Faferer/fake-cross-profile-test/releases/latest/download/FakeCrossProfileTest-ru.apk"><img src="https://img.shields.io/badge/APK-скачать-16a34a?style=for-the-badge&logo=android&logoColor=white&labelColor=14141f" alt="Download APK"></a>
  <a href="https://github.com/Faferer/fake-cross-profile-test/actions/workflows/ci.yml"><img src="https://img.shields.io/github/actions/workflow/status/Faferer/fake-cross-profile-test/ci.yml?branch=main&style=for-the-badge&logo=github&label=CI&labelColor=14141f&color=16a34a" alt="CI"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-Apache--2.0-1b1b29?style=for-the-badge&labelColor=14141f" alt="Apache-2.0"></a>
  <img src="https://img.shields.io/badge/Android-8%2B-1b1b29?style=for-the-badge&logo=android&logoColor=white&labelColor=14141f" alt="Android 8+">
  <a href="https://github.com/yezhiyi9670/fake-cross-profile-test"><img src="https://img.shields.io/badge/Upstream-GitHub-1b1b29?style=for-the-badge&logo=github&logoColor=white&labelColor=14141f" alt="Upstream"></a>
  <a href="https://boosty.to/faferer"><img src="https://img.shields.io/badge/Boosty-поддержать-1b1b29?style=for-the-badge&logo=boosty&logoColor=white&labelColor=14141f" alt="Boosty"></a>
</p>

> [!WARNING]
> **Приложение может нанести необратимый вред системе. Используйте на свой страх и риск.**
> Пока пакет установлен, некоторые OEM-модификации прошивки отключаются. Перед установкой сделайте резервную копию данных.

> [!TIP]
> Готовый APK из последнего релиза: **[FakeCrossProfileTest-ru.apk](https://github.com/Faferer/fake-cross-profile-test/releases/latest/download/FakeCrossProfileTest-ru.apk)**.
> Он подписан тем же универсальным `test-key`, что и оригинал, поэтому ставится поверх исходной сборки обновлением.

## Содержание

- [Что это](#что-это)
- [Что изменено в форке](#что-изменено-в-форке)
- [Скриншоты](#скриншоты)
- [Установка и откат](#установка-и-откат)
- [Побочные эффекты на ColorOS](#побочные-эффекты-на-coloros)
- [Экран «Приложение установлено»](#экран-приложение-установлено)
- [Сборка из исходников](#сборка-из-исходников)
- [Как это работает](#как-это-работает)
- [Лицензия и благодарности](#лицензия-и-благодарности)

## Что это

Приложение-пустышка с именем пакета `com.android.cts.crossprofilepermissioncontrol`, подписанное универсальным тестовым ключом Android. При установке на некоторые OEM-прошивки (в частности ColorOS и OnePlus) оно отключает часть вендорских модификаций и возвращает стандартное поведение Android, например штатный установщик APK вместо фирменного с рекламой.

Обычно удаления приложения и перезагрузки достаточно для отката. Но пользователи сообщали, что **отдельные изменения могут сохраняться** и требовать сброса к заводским настройкам.

## Что изменено в форке

Форк сохраняет имя пакета и универсальную тестовую подпись, чтобы обновляться поверх оригинальной сборки без потери эффекта.

- **Русская локализация**: добавлены ресурсы `values-ru` для всего информационного экрана (язык выбирается автоматически по системе).
- **Исправленная тёмная тема**: раньше окно оставалось белым со светлым текстом в тёмной теме ColorOS. Явные темы `Theme.Material.Light` и `Theme.Material` (night) и атрибуты `colorBackground` / `textColorPrimary` делают текст читаемым в обоих режимах.
- **Иконка и системные бары**: добавлена адаптивная иконка с зелёным акцентом `#34d399` и PNG под все плотности экрана; цвет статус-бара совпадает с фоном темы.
- **Сборка и обновление**: код версии поднят выше оригинала для установки поверх него, а `build-apk.ps1` собирает подписанный APK без Gradle через `aapt2`, оригинальный `classes.dex` и `apksigner`.

## Скриншоты

| Тёмная тема | Светлая тема |
|---|---|
| ![Dark](docs/screenshot-dark-ru.png) | ![Light](docs/screenshot-light-ru.png) |

## Установка и откат

1. Скачайте [FakeCrossProfileTest-ru.apk](https://github.com/Faferer/fake-cross-profile-test/releases/latest/download/FakeCrossProfileTest-ru.apk).
2. Установите как обычное приложение (открывать его после установки обязательно только если хотите прочитать справку).
3. **Перезагрузите телефон**: эффект обычно проявляется после перезагрузки.

**Откат:** удалите приложение и перезагрузите систему. Если жестовая панель осталась с неверным цветом, переключите режим навигации (Жесты, затем 3 кнопки, снова Жесты), проверьте параметр `oplus_gesture_handle_cui_enable=1` и перезапустите System UI.

## Побочные эффекты на ColorOS

Пока пакет установлен, ColorOS отключает часть своих кастомизаций. В разных сборках встречались такие эффекты:

- жестовая панель навигации перестаёт подстраиваться под цвет фона (становится чисто чёрной или белой);
- пропадают отдельные пункты настроек (например, выбор частоты обновления экрана);
- могут перестать работать некоторые вендорские твики.

На OnePlus 16 / ColorOS 17 проблема с полосой и настройками не воспроизводилась, поэтому точный эффект зависит от конкретной сборки ROM и лаунчера.

## Экран «Приложение установлено»

Экран успеха с белым текстом на белом фоне после установки APK относится к системному интерфейсу ColorOS (`com.oplus.appdetail`, `InstallFinishActivity` и `com.android.packageinstaller`), который использует конфликтные ночные цвета COUI. Само приложение повлиять на этот экран не может.

Чтобы не видеть его, ставьте APK через `pm install`, `adb install` или через [Android-CN-To-Global-Toolkit](https://github.com/Faferer/Android-CN-To-Global-Toolkit). Собственный экран информации в форке оформлен в нормальной тёмной и светлой темах.

## Сборка из исходников

Нужны Android SDK (`build-tools 34.0.0`, `platforms/android-33/android.jar`) и JDK 21:

```powershell
powershell -ExecutionPolicy Bypass -File build-apk.ps1 -Sdk <путь-к-android-sdk>
```

Скрипт компилирует ресурсы через `aapt2`, извлекает оригинальный `classes.dex` из `app/release/FakeCrossProfileTest.apk`, выравнивает архив через `zipalign` и подписывает `apksigner` тестовым ключом из `test-key/`.

## Как это работает

Cross Profile Test App входит в набор [Google CTS](https://source.android.google.cn/docs/compatibility/cts/downloads#android-13). В 2023 году выяснилось, что его установка отключает фирменный рекламный установщик APK в ColorOS и возвращает системный инсталлятор Android.

Дальнейший разбор на OnePlus 9R показал:

- открывать приложение не требуется, достаточно установки и перезагрузки;
- внутри нет рабочего кода: даже пустой пакет с тем же именем `com.android.cts.crossprofilepermissioncontrol` и универсальной подписью из [`test-key/`](test-key/) даёт тот же эффект;
- точный механизм, по которому прошивка реагирует на этот пакет, остаётся неизвестным.

## Лицензия и благодарности

- Оригинал: [yezhiyi9670/fake-cross-profile-test](https://github.com/yezhiyi9670/fake-cross-profile-test), лицензия **Apache-2.0** (см. [LICENSE](LICENSE)).
- Русский форк, исправление тёмной темы и иконка: [Faferer](https://github.com/Faferer).
- Пакет `com.android.cts.crossprofilepermissioncontrol`, `classes.dex` и универсальный `test-key` взяты из оригинального репозитория.

Участие в проекте: [CONTRIBUTING.md](CONTRIBUTING.md), безопасность: [SECURITY.md](SECURITY.md), поддержка: [Boosty](https://boosty.to/faferer).
