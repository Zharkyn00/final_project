# Changelog
All notable changes to FinWise. Format: [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), versions: [SemVer](https://semver.org/).

## [1.1.0] — exam session
### Added
- Lessons feature: 8 financial-literacy lessons with quizzes, progress saved across restarts, level filter chips.
- Converter screen with "copy result" to the clipboard.
- Goal detail: "add money", "copy as text", days left and monthly amount needed.
- Goals summary: what is left across all goals, priced in the base currency (join of goals × rates).
- Tablet layouts: navigation rail, goals master-detail, rates and lessons grids at ≥ 600 px.
- "Simulate offline" switch in Settings when running with `USE_FAKES=true`.
- Cache age in the rates stale banner ("saved 3 h ago").
- Onboarding on first launch.

### Changed
- Version 1.0.0+1 → 1.1.0+2.

## [1.0.0] — week 15 milestone
### Added
- Auth gate with DummyJSON login, token in secure storage, 401 → login.
- Rates catalogue with file cache and stale banner.
- Savings goals CRUD on MockAPI with infinite scroll.
- Settings: theme, base currency, sign out; About screen.
- `USE_FAKES=true` mode with deterministic fakes for every repository.
