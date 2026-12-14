# tigr-uuid

UUID version 4 formatting and validation for Tigr (RFC 4122). Pure Tigr, no dependencies. Declared targets: Windows x64 and Linux x64.

> **`uuid4()` is not random.** It yields the same sequence in every process and repeats after 256 calls. For unique or unpredictable IDs, pass 16 bytes from a secure random source to `uuid4_from_bytes`. See [limitations](uuid/docs/limitations.md).

## Install

```
daomai install tigr-uuid
```

## Quick start

```tigr
from uuid import uuid4_from_bytes, validate_uuid4_format

def main() -> None:
    # Fixed bytes for the example; supply secure random bytes in real use.
    id = uuid4_from_bytes([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15])
    print(id)                           # 00010203-0405-4607-8809-0a0b0c0d0e0f
    print(validate_uuid4_format(id))    # True

main()
```

## Imports

| Import | Gives | Page |
|---|---|---|
| `uuid` | build, generate and validate UUID v4 strings | [Usage](uuid/docs/usage.md) |

Full index: [uuid/docs/README.md](uuid/docs/README.md). Licence: MIT or Apache-2.0.
