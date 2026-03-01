# Smart Entrance (Flutter)

Кроссплатформенное приложение для видеодомофона.

## Локальная разработка
- Установите Flutter 3.24+ (`flutter --version`).
- `flutter pub get`
- Запуск: `flutter run` (эмулятор/устройство) или `flutter run -d chrome` для web.
- Линт: `flutter analyze`, тесты: `flutter test`.

## Web-сборка
- Релизная сборка:  
  `flutter build web --release --base-href "/<repo_name>/"`  
  (на GitHub Pages base-href должен совпадать с именем репозитория; для user.github.io используйте `/`).
- Артефакты появляются в `build/web/`.

## CI/CD на GitHub Pages
Workflow `.github/workflows/flutter-web.yml`:
1. Срабатывает на push в `main` или вручную.
2. Ставит Flutter stable, выполняет `flutter pub get` и `flutter build web --release --base-href "/<repo_name>/"`.
3. Загружает `flutter_app/build/web` и публикует в GitHub Pages.

Чтобы страница открылась:
- В настройках репозитория включите Pages: *Settings → Pages → Source: GitHub Actions*.
- После успешного workflow ссылка выводится в шаге `Deploy to GitHub Pages`.
