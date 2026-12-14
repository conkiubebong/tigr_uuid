# Module map

## Capabilities

Install `tigr-uuid` with `daomai install tigr-uuid` and import `uuid`. There are no external module dependencies; random UUIDs use the system libraries `bcrypt.dll` (Windows) and `libc.so.6` (Linux). The release declares Windows x64 and Linux x64.

| Task | Public API | Source |
| --- | --- | --- |
| Format caller-provided 16 bytes as canonical UUID v4 | `uuid4_from_bytes` | `__init__.tg` |
| Generate a random UUID on Windows | `uuid4`, `validate_many_uuid4` | `__init__.tg` |
| Generate a random UUID on Linux | `uuid4_linux` | `os_linux.tg` |
| Generate repeatable, predictable fixtures | `uuid4_from_seed` | `__init__.tg` |
| Check lowercase UUID v4 syntax, version and variant bits | `validate_uuid4_format` | `__init__.tg` |

`uuid4_from_seed` is not suitable for unique or secret identifiers; see [limitations](docs/limitations.md).

See the [usage page](docs/usage.md) for examples.

Generated from the current .tg source tree for **tigr-uuid**.

- Distribution/import identifiers: `uuid`, `uuid.os_linux`

## Source ownership

- `__init__.tg`
- `os_linux.tg`

## Public API

- `__init__.tg` — `uuid4_from_bytes(data: list[int])`
- `__init__.tg` — `uuid4_from_seed(seed: int)`
- `__init__.tg` — `uuid4()`
- `__init__.tg` — `validate_many_uuid4(n: int)`
- `__init__.tg` — `validate_uuid4_format(u: str)`
- `os_linux.tg` — `uuid4_linux()`

## Dependencies

- `os_linux.tg` imports `uuid`. No external modules.
