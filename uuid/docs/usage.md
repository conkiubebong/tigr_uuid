# Usage

All functions come from the `uuid` import, except `uuid4_linux`. UUIDs are 36-character lowercase strings in the form `xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx`, where `4` is the version and `y` is `8`, `9`, `a` or `b` (the variant).

## Random UUIDs on Windows

`uuid4() -> str` returns a new UUID with 122 bits from `BCryptGenRandom`. It raises `OSError` if the generator fails or the program is not running on Windows.

```tigr
from uuid import uuid4

def main() -> None:
    print(uuid4())    # different on every call and in every run

main()
```

## Random UUIDs on Linux

`uuid4_linux() -> str`, imported from `uuid.os_linux`, does the same with `getrandom(2)` and raises `OSError` if the kernel does not return 16 bytes. Build with `daomai build --target linux-x64`. Never call it in a Windows program: the executable would not start, even if the call is in a branch that is never taken.

```tigr
from uuid.os_linux import uuid4_linux

def main() -> None:
    print(uuid4_linux())

main()
```

## Build from your own random bytes

`uuid4_from_bytes(data: list[int]) -> str` formats 16 bytes that you supply.

- `data` must hold exactly 16 items, otherwise `ValueError` is raised.
- Each value is reduced modulo 256.
- The version and variant bits are then set, so those 6 bits of your input are replaced.

```tigr
from uuid import uuid4_from_bytes

def main() -> None:
    zeros = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
    print(uuid4_from_bytes(zeros))    # 00000000-0000-4000-8000-000000000000

    try:
        uuid4_from_bytes([1, 2, 3])
    except ValueError:
        print("need exactly 16 bytes")

main()
```

## Repeatable values for tests

`uuid4_from_seed(seed: int) -> str` returns the same UUID for the same seed, on every system. Any `int` is a valid seed. The bytes are the start of SHA-256 over the seed, so the result is predictable from it: see [limitations](limitations.md#seeded-values-are-predictable).

```tigr
from uuid import uuid4_from_seed

def main() -> None:
    print(uuid4_from_seed(5) == uuid4_from_seed(5))      # True
    print(uuid4_from_seed(5) == uuid4_from_seed(261))    # False

main()
```

## Validate a string

`validate_uuid4_format(u: str) -> bool` checks the length, the dash positions, the hex digits, the version digit `4` and the variant digit. It accepts lowercase only, so uppercase UUIDs are rejected. It checks the format, not where the value came from.

```tigr
from uuid import validate_uuid4_format

def main() -> None:
    print(validate_uuid4_format("550e8400-e29b-4d31-b456-426614174000"))    # True
    print(validate_uuid4_format("550E8400-E29B-4D31-B456-426614174000"))    # False
    print(validate_uuid4_format("550e8400-e29b-1d31-b456-426614174000"))    # False, version 1

main()
```

## Self-check

`validate_many_uuid4(n: int) -> bool` calls `uuid4()` `n` times and returns `False` if any result is malformed, or if `n` is above 1 and all results are identical. It is a sanity check, not a test of randomness or uniqueness. Like `uuid4()`, it works on Windows only.

```tigr
from uuid import validate_many_uuid4

def main() -> None:
    print(validate_many_uuid4(100))    # True

main()
```
