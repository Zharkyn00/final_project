# FinWise — Proposal

> Status: **draft for approval** (week 12). Once approved this file is the contract; scope changes after week 13 are added at the bottom with a date and both signatures.

## The user and the sentence
A first- or second-year student who lives on a stipend or a part-time salary and has never been taught how money works.
**"A KBTU student learns money basics in five-minute lessons, sees today's exchange rates in tenge, and saves towards concrete goals that the app prices in their own currency."**

## Features (each a folder under `lib/features/`, one owner)
| Feature | What it does | Owner |
|---|---|---|
| `auth` | login, token in secure storage, gate, 401 → login | Student A |
| `goals` | savings goals CRUD, infinite scroll, "add money", copy as text | Student A |
| `rates` | exchange-rate catalogue, search, converter, offline cache | Student B |
| `lessons` | 8 financial-literacy lessons with quizzes and progress | Student B |
| `settings` | onboarding, theme, base currency, about, fake offline switch | Student B |

## Screens (13)
| # | Screen | States |
|---|---|---|
| 1 | Onboarding (first launch) | — |
| 2 | Login | idle · submitting · error · session expired |
| 3 | Learn — lessons list + progress + level chips | loading · empty · error · data · filtered-empty |
| 4 | Lesson + quiz | data · not found |
| 5 | Rates — catalogue + search (list / grid ≥600 px) | loading · empty · error · data · stale (cache) · no match |
| 6 | Converter (rate detail) | data · no rates |
| 7 | Goals — paged list + summary (list / master-detail ≥600 px) | loading · empty · error · data · loading more · load-more error · end |
| 8 | Goal detail | loading · data · gone (404) · refresh failed |
| 9 | Goal form (create / edit) | idle · saving · field errors |
| 10 | Add money dialog | idle · field error |
| 11 | Settings | — |
| 12 | About | version · mode · env · hosts |
| 13 | Home shell (bottom bar / navigation rail ≥600 px) | — |

## Data
- **Catalogue (public API):** ExchangeRate-API open access — `GET https://open.er-api.com/v6/latest/{BASE}`. No key.
- **Collection (CRUD backend):** MockAPI.io resource `goals` — `https://<project-id>.mockapi.io/api/v1/goals`, paged with `?page=&limit=`.
- **Auth:** DummyJSON — `POST https://dummyjson.com/auth/login`, `GET /auth/me` (test user `emilys / emilyspass`).
- **Models**
  - `SavingsGoal(id, title, targetAmount, savedAmount, currency, deadline?, note?)` — `deadline` and `note` nullable.
  - `RatesSnapshot(base, updatedAt, rates: Map<code, double>)` — `rates` is a nested object.
  - Join: `GoalInBase.compose(goal, rates, base)` — what is left of each goal, priced in the user's base currency; `GoalsSummary` sums it.

## Storage and device
| What | Where | Why |
|---|---|---|
| auth token | `flutter_secure_storage` (EncryptedSharedPreferences) | a secret |
| theme, base currency, onboarding flag, completed lessons | `shared_preferences` | small, not secret |
| last rates response + saved-at time | file in app support dir | whole JSON document, works offline |
| **device feature** | clipboard ("copy as text", converter result) + haptic feedback on quiz | no permission needed, works on every phone |

## Split
| Person | Owns | Demos |
|---|---|---|
| Student A | `auth`, `goals`, `core/api`, release & signing | login → goals → create → add money → delete; 401 path |
| Student B | `rates`, `lessons`, `settings`, `core/storage`, tests infra | lessons + quiz → rates offline (stale banner) → converter → settings |

## Risks
1. **MockAPI free tier limits / downtime** → the whole app runs with `--dart-define=USE_FAKES=true`; a local Mockoon file with the same `/goals` route is the second fallback.
2. **ExchangeRate-API rate-limits or changes format** → the file cache keeps the last good answer with a stale banner; `RATES_API` is a dart-define so the base URL can be swapped without code changes.

## Scope changes
_None yet._
