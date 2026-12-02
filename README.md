# FinWise

**A KBTU student learns money basics in five-minute lessons, sees today's exchange rates in tenge, and saves towards concrete goals that the app prices in their own currency.**

| Learn | Rates (offline) | Goals | Goal detail |
|---|---|---|---|
| ![Learn](docs/screenshot_learn.png) | ![Rates](docs/screenshot_rates_offline.png) | ![Goals](docs/screenshot_goals.png) | ![Detail](docs/screenshot_goal_detail.png) |

Screen recording of the main flow (2 min): `docs/demo.mp4` · About screen of the release build: [`docs/screenshot_about_release.png`](docs/screenshot_about_release.png)

## Run
```bash
flutter pub get
# offline demo, deterministic fakes (login: student / finwise123)
flutter run --dart-define=USE_FAKES=true
# real APIs (login: emilys / emilyspass)
flutter run --dart-define=GOALS_API=https://<project-id>.mockapi.io/api/v1
```

## Test and check
```bash
flutter test          # 48 tests, offline, < 15 s
flutter analyze       # 0 issues
dart format --output=none --set-exit-if-changed .
tool/check_layers.sh  # prints nothing when the layers are clean
```

## Build the release
```bash
tool/make_keystore.sh                                   # once: android/app/finwise-release.jks + android/key.properties
tool/build_release.sh https://<project-id>.mockapi.io/api/v1
# -> dist/finwise-<version>-arm64.apk and dist/finwise-<version>-symbols.zip (attach both to the GitHub Release)
```
`build_release.sh` runs `flutter build apk --release --target-platform android-arm64 --split-per-abi --obfuscate --split-debug-info=symbols/<version> --dart-define=ENV=prod`.

### First-time setup of the platform folder
The repository keeps only the Android files we changed (`android/app/build.gradle.kts`, `AndroidManifest.xml`, `MainActivity.kt`). Generate the rest once, then the icon and the splash:
```bash
flutter create --org kz.kbtu --project-name finwise --platforms android .
dart run flutter_launcher_icons
dart run flutter_native_splash:create
```
`flutter create` does not overwrite existing files.

## Architecture in five lines
1. `lib/features/<name>/{domain,data,presentation}` — model + repository interface / `Http…` + `Fake…` / `ChangeNotifier` + screens.
2. `lib/core/` — `ApiClient` (the only HTTP code), sealed `ApiException`, `ViewState` (loading · empty · failure · ready), storage wrappers, shared widgets.
3. `lib/app/dependencies.dart` — the composition root; `USE_FAKES` swaps every network repository there and nowhere else.
4. Notifiers are provided above `MaterialApp` with `provider`; screens use `select`/`watch`; a 401 anywhere → `SessionEvents` → sign-out → login.
5. `tool/check_layers.sh` enforces: domain has no Flutter/http/data, presentation never imports data, core never imports a feature.

## Features
| Feature | Screens | Owner |
|---|---|---|
| auth | Login (+ gate) | A |
| goals | Goals list (paged), Goal detail, Goal form, Add money | A |
| rates | Rates list/grid, Converter | B |
| lessons | Learn list, Lesson + quiz | B |
| settings | Onboarding, Settings, About | B |

## Team
| | Name | Owns |
|---|---|---|
| A | _Student A_ | auth, goals, core/api, app/, release |
| B | _Student B_ | rates, lessons, settings, core/storage, core/ui, tool/ |

Details and backends: [TEAM.md](TEAM.md) · Proposal: [PROPOSAL.md](PROPOSAL.md) · **[Decisions](docs/decisions.md)** · [Changelog](CHANGELOG.md)

## Release checklist (v1.1.0)
- [ ] 1. `version:` in `pubspec.yaml` bumped (1.0.0+1 → 1.1.0+2) and a `CHANGELOG.md` entry
- [ ] 2. `flutter analyze` — 0 issues
- [ ] 3. `dart format` — no changes
- [ ] 4. `tool/check_layers.sh` — empty
- [ ] 5. `flutter test` — all green, under 15 s, offline
- [ ] 6. Runs end to end with `--dart-define=USE_FAKES=true`
- [ ] 7. Runs against the real APIs (MockAPI + ExchangeRate-API + DummyJSON)
- [ ] 8. Own applicationId `kz.kbtu.finwise`, name, icon and splash
- [ ] 9. Signed with the release keystore (not debug keys)
- [ ] 10. Built with `--obfuscate --split-debug-info`; symbols zipped for this version
- [ ] 11. arm64 APK attached to the GitHub Release `v1.1.0`
- [ ] 12. Installed from the APK on a real phone over mobile data
- [ ] 13. About screen shows version, mode, environment and host — `docs/screenshot_about_release.png`
- [ ] 14. README screenshots + 2-minute recording in `docs/`, TEAM.md with shortlog
