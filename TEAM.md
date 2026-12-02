# Team

| | Name | GitHub | Owns |
|---|---|---|---|
| A | _Student A — fill in_ | `@...` | `features/auth`, `features/goals`, `core/api`, `app/`, release (signing, CHANGELOG, GitHub Releases) |
| B | _Student B — fill in_ | `@...` | `features/rates`, `features/lessons`, `features/settings`, `core/storage`, `core/ui`, `tool/` |

Every pull request is reviewed and approved by the other person before merge.

## Backends
| Purpose | Service | Base URL |
|---|---|---|
| Catalogue (public) | ExchangeRate-API open access | `https://open.er-api.com/v6` |
| Collection (CRUD) | MockAPI.io | `https://<project-id>.mockapi.io/api/v1` (resource `goals`) |
| Auth | DummyJSON | `https://dummyjson.com` |

### MockAPI resource `goals`
| field | type | note |
|---|---|---|
| `id` | Object ID | generated |
| `createdAt` | Date | used for `sortBy` |
| `title` | String | |
| `targetAmount` | Number | |
| `savedAmount` | Number | |
| `currency` | String | `KZT` / `USD` / `EUR` / `RUB` |
| `deadline` | String (ISO date) | nullable |
| `note` | String | nullable |

## Contribution (fill in before the defence)
```
git shortlog -sn --no-merges
```
_paste the output here — neither name may be below 35 %_
