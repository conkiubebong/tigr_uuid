# tigr-uuid

UUID version 4 formatting and validation for Tigr (RFC 4122). No module dependencies; random UUIDs come from the operating system (`bcrypt.dll` on Windows, `libc.so.6` on Linux). Declared targets: Windows x64 and Linux x64.

> **Releases up to v0.1.7 have an unsafe `uuid4()`:** it yields the same sequence in every process and repeats after 256 calls. This page describes the source on `main`, which fixes it and is not released yet. See [limitations](uuid/docs/limitations.md#releases-up-to-v017).

## Install

```
daomai install tigr-uuid
```

## Quick start

```tigr
from uuid import uuid4, validate_uuid4_format

def main() -> None:
    id = uuid4()                        # Windows; see below for Linux
    print(id)                           # different on every call
    print(validate_uuid4_format(id))    # True

main()
```

On Linux use `uuid4_linux` from `uuid.os_linux`; `uuid4()` raises `OSError` there.

## Imports

| Import | Gives | Page |
|---|---|---|
| `uuid` | build and validate UUID v4 strings; random ones on Windows | [Usage](uuid/docs/usage.md) |
| `uuid.os_linux` | random UUIDs on Linux; do not call it in a Windows program | [Usage](uuid/docs/usage.md#random-uuids-on-linux) |

Full index: [uuid/docs/README.md](uuid/docs/README.md). Licence: MIT or Apache-2.0.
