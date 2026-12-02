# Team

| | Name | GitHub | Owns |
individual work
|---|---|---|---| 
| A | _Student A — Kenzhebay Zharkyn_ | `@...` | `features/auth`, `features/goals`, `core/api`, `app/`, release (signing, CHANGELOG, GitHub Releases) |


## Backends
| Purpose | Service | Base URL |
|---|---|---|
| Catalogue (public) | ExchangeRate-API open access | `https://open.er-api.com/v6` |
| Collection (CRUD) | MockAPI.io | `https://6b1070aac997849d0c51ca16.mockapi.io/api/v1` (resource `goals`) |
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
