# Как запустить и собрать APK (кратко)

1. Установи Flutter (https://docs.flutter.dev/get-started/install/macos) и Android Studio (вместе с Android SDK). Проверь: `flutter doctor`.
2. В папке проекта один раз сгенерируй недостающие файлы Android, иконку и сплэш:
   ```bash
   flutter create --org kz.kbtu --project-name finwise --platforms android .
   flutter pub get
   dart run flutter_launcher_icons
   dart run flutter_native_splash:create
   ```
3. Проверка: `flutter analyze`, `dart format .`, `flutter test`, `tool/check_layers.sh`.
4. Запуск без интернета (фейки): `flutter run --dart-define=USE_FAKES=true` — логин `student` / `finwise123`.
5. Реальный бэкенд: зарегистрируйся на mockapi.io, создай проект и ресурс `goals` с полями из TEAM.md, потом
   `flutter run --dart-define=GOALS_API=https://<id>.mockapi.io/api/v1` — логин `emilys` / `emilyspass` (DummyJSON).
6. Подписанный APK: `tool/make_keystore.sh` (один раз, придумай пароль), затем
   `tool/build_release.sh https://<id>.mockapi.io/api/v1` → файл `dist/finwise-1.1.0-arm64.apk`.
7. Перед защитой: впиши имена в TEAM.md и README.md, сделай скриншоты в `docs/`, два релиза на GitHub (v1.0.0 и v1.1.0).
