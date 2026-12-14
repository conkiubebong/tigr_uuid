# Limitations

## `uuid4()` is neither random nor unique

`uuid4()` derives its bytes from a counter that starts at zero in each process.

- Every process produces the same sequence of UUIDs.
- Within one process the sequence repeats after 256 calls: call 257 returns the same value as call 1.

Do not use it for database keys, session IDs, tokens or anything that must be unique or hard to guess. Call [`uuid4_from_bytes`](usage.md#build-from-your-own-random-bytes) with bytes from a secure random source instead.

## Seed range

`uuid4_from_seed` uses only the low 8 bits of its generator state for each byte, so there are 256 distinct results in total and `seed` and `seed + 256` give the same UUID.

A seed with a very large magnitude stops the program with `integer overflow`. Seeds from -8,000,000,000 to 8,000,000,000 are safe.

## Not provided

- UUID versions other than 4, including the name-based version 5.
- Parsing a UUID string back into bytes.
- Validation of uppercase input. Convert it to lowercase first.
