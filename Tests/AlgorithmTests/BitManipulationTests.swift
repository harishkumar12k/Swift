import XCTest
@testable import Algorithm

final class BitManipulationTests: XCTestCase {
    func testPowerOfTwoAndSetBitCounting() {
        XCTAssertTrue(BitManipulation.isPowerOfTwo(1))
        XCTAssertTrue(BitManipulation.isPowerOfTwo(1 << 63))
        XCTAssertFalse(BitManipulation.isPowerOfTwo(0))
        XCTAssertFalse(BitManipulation.isPowerOfTwo(12))
        XCTAssertEqual(BitManipulation.countSetBits(0b101101), 4)
        XCTAssertEqual(BitManipulation.countSetBits(0), 0)
    }

    func testBitAccessAndUpdates() {
        let value: UInt64 = 0b1010
        XCTAssertEqual(BitManipulation.bit(at: 3, in: value), true)
        XCTAssertEqual(BitManipulation.bit(at: 2, in: value), false)
        XCTAssertEqual(BitManipulation.settingBit(at: 0, in: value), 0b1011)
        XCTAssertEqual(BitManipulation.clearingBit(at: 3, in: value), 0b0010)
        XCTAssertEqual(BitManipulation.togglingBit(at: 1, in: value), 0b1000)
        XCTAssertEqual(BitManipulation.settingBit(at: 63, in: 0), 1 << 63)

        XCTAssertNil(BitManipulation.bit(at: -1, in: value))
        XCTAssertNil(BitManipulation.settingBit(at: 64, in: value))
        XCTAssertNil(BitManipulation.clearingBit(at: 64, in: value))
        XCTAssertNil(BitManipulation.togglingBit(at: 64, in: value))
    }

    func testLowestSetBitOperationsAndUniqueNumber() {
        XCTAssertEqual(BitManipulation.clearingLowestSetBit(0b110100), 0b110000)
        XCTAssertEqual(BitManipulation.clearingLowestSetBit(0), 0)
        XCTAssertEqual(BitManipulation.lowestSetBit(0b110100), 0b100)
        XCTAssertEqual(BitManipulation.lowestSetBit(0), 0)
        XCTAssertEqual(BitManipulation.lowestSetBitIndex(0b110100), 2)
        XCTAssertNil(BitManipulation.lowestSetBitIndex(0))
        XCTAssertEqual(BitManipulation.singleNumber(in: [4, 1, 2, 1, 2]), 4)
        XCTAssertEqual(BitManipulation.singleNumber(in: [-4, 1, 1]), -4)
    }

    func testReverseBits() {
        XCTAssertEqual(BitManipulation.reverseBits(1), 1 << 63)
        XCTAssertEqual(BitManipulation.reverseBits(0), 0)
        XCTAssertEqual(BitManipulation.reverseBits(UInt64.max), UInt64.max)
    }
}
