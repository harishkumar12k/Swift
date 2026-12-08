import Foundation

/// A collection of common bit-manipulation algorithms.
/// - SeeAlso: [BitManipulationAlgorithms.md](Docs/BitManipulationAlgorithms.md) for complexity and usage details.
final class BitManipulation {
    private init() {}

    /// Returns whether `value` is a positive power of two.
    static func isPowerOfTwo(_ value: UInt64) -> Bool {
        value > 0 && (value & (value &- 1)) == 0
    }

    /// Counts the set bits using Brian Kernighan's algorithm.
    static func countSetBits(_ value: UInt64) -> Int {
        var remaining = value
        var count = 0
        while remaining != 0 {
            remaining &= remaining &- 1
            count += 1
        }
        return count
    }

    /// Returns the bit at the zero-based `index`, or `nil` if the index is outside the 64-bit value.
    static func bit(at index: Int, in value: UInt64) -> Bool? {
        guard (0..<UInt64.bitWidth).contains(index) else { return nil }
        return value & (UInt64(1) << index) != 0
    }

    /// Sets the bit at the zero-based `index`, or `nil` if the index is outside the 64-bit value.
    static func settingBit(at index: Int, in value: UInt64) -> UInt64? {
        guard (0..<UInt64.bitWidth).contains(index) else { return nil }
        return value | (UInt64(1) << index)
    }

    /// Clears the bit at the zero-based `index`, or `nil` if the index is outside the 64-bit value.
    static func clearingBit(at index: Int, in value: UInt64) -> UInt64? {
        guard (0..<UInt64.bitWidth).contains(index) else { return nil }
        return value & ~(UInt64(1) << index)
    }

    /// Toggles the bit at the zero-based `index`, or `nil` if the index is outside the 64-bit value.
    static func togglingBit(at index: Int, in value: UInt64) -> UInt64? {
        guard (0..<UInt64.bitWidth).contains(index) else { return nil }
        return value ^ (UInt64(1) << index)
    }

    /// Clears the least-significant set bit.
    static func clearingLowestSetBit(_ value: UInt64) -> UInt64 {
        value & (value &- 1)
    }

    /// Returns only the least-significant set bit, or zero when `value` is zero.
    static func lowestSetBit(_ value: UInt64) -> UInt64 {
        value & (~value &+ 1)
    }

    /// Returns the zero-based index of the least-significant set bit, or `nil` for zero.
    static func lowestSetBitIndex(_ value: UInt64) -> Int? {
        value == 0 ? nil : value.trailingZeroBitCount
    }

    /// Finds the value that occurs once when every other value occurs exactly twice.
    static func singleNumber(in values: [Int]) -> Int {
        values.reduce(0, ^)
    }

    /// Reverses the order of all 64 bits in `value`.
    static func reverseBits(_ value: UInt64) -> UInt64 {
        var source = value
        var reversed: UInt64 = 0
        for _ in 0..<UInt64.bitWidth {
            reversed = (reversed << 1) | (source & 1)
            source >>= 1
        }
        return reversed
    }
}
