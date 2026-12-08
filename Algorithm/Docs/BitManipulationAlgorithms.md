# Bit Manipulation Algorithms Reference

A quick reference for the bit-manipulation algorithms implemented in `BitManipulation.swift`.

| Algorithm | Time Complexity | Space | Notes |
| :--- | :--- | :--- | :--- |
| **Power-of-Two Check** | O(1) | O(1) | Checks for a positive value with exactly one set bit. |
| **Count Set Bits** | O(k) | O(1) | Brian Kernighan's algorithm removes one set bit per iteration; `k` is the number of set bits. |
| **Get, Set, Clear, and Toggle Bit** | O(1) | O(1) | Uses a zero-based bit index from the least-significant bit; returns `nil` for an invalid index. |
| **Clear Lowest Set Bit** | O(1) | O(1) | Clears the rightmost set bit with `value & (value - 1)`. |
| **Isolate Lowest Set Bit** | O(1) | O(1) | Retains only the rightmost set bit; returns zero for zero. |
| **Find Lowest Set-Bit Index** | O(1) | O(1) | Returns the zero-based index, or `nil` for zero. |
| **Find Single Number** | O(n) | O(1) | XORs values when exactly one value is unpaired and all others occur twice. |
| **Reverse Bits** | O(1) | O(1) | Reverses all 64 bits in a `UInt64`. |

Bit-index operations use `UInt64` and number bits from the least-significant bit, starting at index zero.
