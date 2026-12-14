# Limitations

## One random function per system

- `uuid4()` works on Windows only and raises `OSError` elsewhere.
- Linux programs use `uuid4_linux()` from `uuid.os_linux`. A Windows executable that calls it, even in a branch that is never taken, does not start.
- There is no single call that works on both, so a program built for both systems needs its own entry file per system, or gets the 16 bytes itself and calls `uuid4_from_bytes`.
- Targets other than Windows x64 and Linux x64 have no random source here.

## Seeded values are predictable

Anyone who knows or guesses the seed of `uuid4_from_seed` can compute the UUID. Use it for tests and fixtures only.

## Releases up to v0.1.7

In the released versions up to v0.1.7:

- `uuid4()` is not random: every process produces the same sequence, and it repeats after 256 calls. Identifiers stored from it can collide and can be guessed.
- `uuid4_from_seed` has only 256 different results, and a seed of very large magnitude stops the program with `integer overflow`.

With those versions, pass 16 bytes from a secure random source to `uuid4_from_bytes`.

The fixed source changes what `uuid4_from_seed` returns: stored values produced by an older version for the same seed will not match.

## Not provided

- UUID versions other than 4, including the name-based version 5.
- Parsing a UUID string back into bytes.
- Validation of uppercase input. Convert it to lowercase first.
