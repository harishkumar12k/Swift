import Foundation

/// A collection of deterministic non-cryptographic hash functions and hash-table techniques.
/// - SeeAlso: [HashingAlgorithms.md](Docs/HashingAlgorithms.md) for complexity and usage details.
final class Hashing {
    private init() {}

    // MARK: - Integer-to-Bucket Hashing

    /// Maps an integer to a bucket using the division method.
    static func divisionHash(_ key: Int, tableSize: Int) -> Int? {
        guard tableSize > 0 else { return nil }
        let remainder = key % tableSize
        return remainder >= 0 ? remainder : remainder + tableSize
    }

    /// Maps an integer to a bucket using the multiplication method.
    static func multiplicationHash(_ key: Int, tableSize: Int) -> Int? {
        guard tableSize > 0 else { return nil }
        let fractionalPart = Double(key) * 0.6180339887498949
        let normalizedFraction = fractionalPart - floor(fractionalPart)
        let bucket = Double(tableSize) * normalizedFraction
        guard bucket < Double(Int.max) else { return tableSize - 1 }
        return min(tableSize - 1, Int(bucket))
    }

    /// Maps an integer to a bucket by extracting middle bits from its squared bit pattern.
    static func midSquareHash(_ key: Int, tableSize: Int) -> Int? {
        guard tableSize > 0 else { return nil }
        let bits = UInt64(truncatingIfNeeded: key)
        let middle = (bits &* bits) >> 24 & 0xFFFF
        return Int(middle % UInt64(tableSize))
    }

    /// Maps an integer to a bucket by summing groups of four decimal digits.
    static func foldingHash(_ key: Int, tableSize: Int) -> Int? {
        guard tableSize > 0 else { return nil }
        let digits = Array(String(key.magnitude).utf8)
        var sum = 0
        var offset = 0
        while offset < digits.count {
            var group = 0
            for index in offset..<min(offset + 4, digits.count) {
                group = group * 10 + Int(digits[index] - 48)
            }
            sum = addModulo(sum, group % tableSize, modulus: tableSize)
            offset += 4
        }
        return sum
    }

    // MARK: - String Hash Functions

    /// Computes the DJB2 hash using wrapping 64-bit arithmetic.
    static func djb2(_ text: String) -> UInt64 {
        text.utf8.reduce(UInt64(5381)) { ($0 &* 33) &+ UInt64($1) }
    }

    /// Computes the SDBM hash using wrapping 64-bit arithmetic.
    static func sdbm(_ text: String) -> UInt64 {
        text.utf8.reduce(UInt64(0)) { byteHash, byte in
            UInt64(byte) &+ (byteHash &<< 6) &+ (byteHash &<< 16) &- byteHash
        }
    }

    /// Computes the 64-bit FNV-1a hash.
    static func fnv1a(_ text: String) -> UInt64 {
        text.utf8.reduce(UInt64(14_695_981_039_346_656_037)) { hash, byte in
            (hash ^ UInt64(byte)) &* 1_099_511_628_211
        }
    }

    /// Computes the Jenkins one-at-a-time 32-bit hash.
    static func jenkinsOneAtATime(_ text: String) -> UInt32 {
        var hash: UInt32 = 0
        for byte in text.utf8 {
            hash &+= UInt32(byte)
            hash &+= hash << 10
            hash ^= hash >> 6
        }
        hash &+= hash << 3
        hash ^= hash >> 11
        hash &+= hash << 15
        return hash
    }

    /// Computes the MurmurHash3 x86 32-bit hash with a caller-provided seed.
    static func murmurHash3(_ text: String, seed: UInt32 = 0) -> UInt32 {
        let bytes = Array(text.utf8)
        let c1: UInt32 = 0xcc9e2d51
        let c2: UInt32 = 0x1b873593
        var hash = seed
        let blockCount = bytes.count / 4

        for block in 0..<blockCount {
            let offset = block * 4
            var value = UInt32(bytes[offset])
                | (UInt32(bytes[offset + 1]) << 8)
                | (UInt32(bytes[offset + 2]) << 16)
                | (UInt32(bytes[offset + 3]) << 24)
            value = value &* c1
            value = (value << 15) | (value >> 17)
            value = value &* c2
            hash ^= value
            hash = (hash << 13) | (hash >> 19)
            hash = hash &* 5 &+ 0xe6546b64
        }

        let tailOffset = blockCount * 4
        let remaining = bytes.count - tailOffset
        if remaining > 0 {
            var tail: UInt32 = 0
            for index in 0..<remaining {
                tail |= UInt32(bytes[tailOffset + index]) << (index * 8)
            }
            tail = tail &* c1
            tail = (tail << 15) | (tail >> 17)
            tail = tail &* c2
            hash ^= tail
        }

        hash ^= UInt32(truncatingIfNeeded: bytes.count)
        hash ^= hash >> 16
        hash = hash &* 0x85ebca6b
        hash ^= hash >> 13
        hash = hash &* 0xc2b2ae35
        hash ^= hash >> 16
        return hash
    }

    /// Computes a polynomial rolling hash with wrapping 64-bit arithmetic.
    static func polynomialRollingHash(_ text: String, base: UInt64 = 31) -> UInt64 {
        text.utf8.reduce(UInt64(0)) { ($0 &* base) &+ UInt64($1) }
    }

    /// Computes the Adler-32 checksum.
    static func adler32(_ text: String) -> UInt32 {
        let modulus: UInt32 = 65_521
        var first: UInt32 = 1
        var second: UInt32 = 0
        for byte in text.utf8 {
            first = (first + UInt32(byte)) % modulus
            second = (second + first) % modulus
        }
        return (second << 16) | first
    }

    /// Computes the CRC-32/ISO-HDLC checksum.
    static func crc32(_ text: String) -> UInt32 {
        var crc: UInt32 = 0xFFFF_FFFF
        for byte in text.utf8 {
            crc ^= UInt32(byte)
            for _ in 0..<8 {
                crc = (crc & 1) == 1 ? (crc >> 1) ^ 0xEDB8_8320 : crc >> 1
            }
        }
        return crc ^ 0xFFFF_FFFF
    }

    // MARK: - Open-Addressing Probe Sequences

    /// Returns the bucket for the `attempt`th linear-probing collision.
    static func linearProbe(hash: UInt64, attempt: Int, capacity: Int) -> Int? {
        guard attempt >= 0, capacity > 0 else { return nil }
        let modulus = UInt64(capacity)
        let base = hash % modulus
        let offset = UInt64(attempt) % modulus
        return Int(addModulo(base, offset, modulus: modulus))
    }

    /// Returns the bucket for the `attempt`th quadratic-probing collision.
    static func quadraticProbe(hash: UInt64, attempt: Int, capacity: Int) -> Int? {
        guard attempt >= 0, capacity > 0 else { return nil }
        let modulus = UInt64(capacity)
        let step = UInt64(attempt) % modulus
        let offset = multiplyModulo(step, step, modulus: modulus)
        return Int(addModulo(hash % modulus, offset, modulus: modulus))
    }

    /// Returns the bucket for the `attempt`th double-hashing collision.
    static func doubleHashProbe(hash: UInt64, attempt: Int, capacity: Int) -> Int? {
        guard attempt >= 0, capacity > 1 else { return nil }
        let modulus = UInt64(capacity)
        let first = hash % modulus
        let step = 1 + (hash % (modulus - 1))
        let offset = multiplyModulo(UInt64(attempt) % modulus, step, modulus: modulus)
        return Int(addModulo(first, offset, modulus: modulus))
    }

    private static func addModulo(_ first: Int, _ second: Int, modulus: Int) -> Int {
        first >= modulus - second ? first - (modulus - second) : first + second
    }

    private static func addModulo(_ first: UInt64, _ second: UInt64, modulus: UInt64) -> UInt64 {
        first >= modulus - second ? first - (modulus - second) : first + second
    }

    private static func multiplyModulo(_ first: UInt64, _ second: UInt64, modulus: UInt64) -> UInt64 {
        let product = first.multipliedFullWidth(by: second)
        return modulus.dividingFullWidth(product).remainder
    }
}
