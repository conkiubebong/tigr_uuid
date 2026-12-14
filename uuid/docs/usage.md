# Usage

All functions come from the `uuid` import. UUIDs are 36-character lowercase strings in the form `xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx`, where `4` is the version and `y` is `8`, `9`, `a` or `b` (the variant).

## Build from your own random bytes

`uuid4_from_bytes(data: list[int]) -> str` is the function to use for real identifiers. The module does not collect entropy itself: you supply 16 bytes from a secure random source.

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

`uuid4_from_seed(seed: int) -> str` returns the same UUID for the same seed. There are only 256 different results, and seeds that differ by a multiple of 256 give the same one. See [limitations](limitations.md#seed-range).

```tigr
from uuid import uuid4_from_seed

def main() -> None:
    print(uuid4_from_seed(5) == uuid4_from_seed(5))      # True
    print(uuid4_from_seed(5) == uuid4_from_seed(6))      # False
    print(uuid4_from_seed(5) == uuid4_from_seed(261))    # True

main()
```

## Process-local sequence

`uuid4() -> str` advances a counter held in the process and derives a UUID from it. The sequence starts over in every process and repeats after 256 calls, so read [limitations](limitations.md) before using it.

```tigr
import uuid

def main() -> None:
    print(uuid.uuid4())    # a6e7943d-3283-4039-bedf-2cf58afb1871, in every run
    print(uuid.uuid4())    # a different value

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

`validate_many_uuid4(n: int) -> bool` calls `uuid4()` `n` times and returns `False` if any result is malformed, or if `n` is above 1 and all results are identical. It is a sanity check, not a test of randomness or uniqueness. It advances the `uuid4()` sequence.

```tigr
from uuid import validate_many_uuid4

def main() -> None:
    print(validate_many_uuid4(100))    # True

main()
```
