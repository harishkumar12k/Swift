# Hashing Algorithms Reference

A quick reference for the deterministic hash functions and table techniques implemented in `Hashing.swift`.

| Algorithm | Time Complexity | Space | Notes |
| :--- | :--- | :--- | :--- |
| **Division Method** | O(1) | O(1) | Maps an integer with a normalized remainder; requires a positive table size. |
| **Multiplication Method** | O(1) | O(1) | Multiplies by the golden-ratio fraction and selects the fractional bucket. |
| **Mid-Square Method** | O(1) | O(1) | Squares the integer bit pattern and extracts a fixed middle-bit window. |
| **Folding Method** | O(d) | O(d) | Adds groups of four decimal digits, where `d` is the number of digits. |
| **DJB2** | O(n) | O(1) | Simple 64-bit string hash with a multiplier of 33. |
| **SDBM** | O(n) | O(1) | 64-bit string hash using shift-and-add updates. |
| **FNV-1a** | O(n) | O(1) | 64-bit non-cryptographic hash using xor then multiply. |
| **Jenkins One-at-a-Time** | O(n) | O(1) | 32-bit hash with per-byte mixing and a final avalanche. |
| **MurmurHash3 x86 32-bit** | O(n) | O(n) | Seedable non-cryptographic hash; temporary storage is the UTF-8 byte array. |
| **Polynomial Rolling Hash** | O(n) | O(1) | 64-bit wrapping polynomial hash with a configurable base. |
| **Adler-32** | O(n) | O(1) | Lightweight 32-bit checksum. |
| **CRC-32/ISO-HDLC** | O(n) | O(1) | 32-bit error-detection checksum, not a cryptographic hash. |
| **Linear Probing** | O(1) per probe | O(1) | Checks consecutive buckets after a collision. |
| **Quadratic Probing** | O(1) per probe | O(1) | Uses squared attempt offsets after a collision. |
| **Double Hashing** | O(1) per probe | O(1) | Uses a second hash-derived step to probe after a collision. |

`n` is the number of UTF-8 bytes and `d` is the number of decimal digits in the integer.
All string hashes operate on UTF-8 bytes, so they are deterministic for the same encoded input.

These algorithms are intended for educational use, hash tables, and checksums. They are
**not cryptographic** and must not be used for password storage, digital signatures, or
security-sensitive integrity checks. Use a standard cryptographic library for those cases.
