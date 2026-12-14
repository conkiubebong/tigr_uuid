# Module map

## Capabilities

Install `tigr-uuid` with `daomai install tigr-uuid` and import `uuid`. There are no external module dependencies. The release declares Windows x64 and Linux x64.

| Task | Public API | Source |
| --- | --- | --- |
| Format caller-provided 16 bytes as canonical UUID v4 | `uuid4_from_bytes` | `__init__.tg` |
| Generate repeatable fixtures or a process-local sequence (256 distinct values) | `uuid4_from_seed`, `uuid4`, `validate_many_uuid4` | `__init__.tg` |
| Check lowercase UUID v4 syntax, version and variant bits | `validate_uuid4_format` | `__init__.tg` |

`uuid4` and `uuid4_from_seed` are not suitable for unique or secret identifiers; see [limitations](docs/limitations.md). Use `uuid4_from_bytes` with caller-provided entropy when randomness is required.

See the [usage page](docs/usage.md) for examples.

Generated from the current .tg source tree for **tigr-uuid**.

- Distribution/import identifiers: `uuid`

## Source ownership

- `__init__.tg`

## Public API

- `__init__.tg` — `uuid4_from_bytes(data: list[int])`
- `__init__.tg` — `uuid4_from_seed(seed: int)`
- `__init__.tg` — `uuid4()`
- `__init__.tg` — `validate_many_uuid4(n: int)`
- `__init__.tg` — `validate_uuid4_format(u: str)`

## Dependencies

- No import edges found.
