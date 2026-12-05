import XCTest
@testable import Algorithm

final class StringTests: XCTestCase {
    func testBasicStringOperations() {
        XCTAssertEqual(StringAlgorithms.reverse("swift"), "tfiws")
        XCTAssertEqual(StringAlgorithms.reverseString("abc"), "cba")
        XCTAssertTrue(StringAlgorithms.hasUniqueCharacters("swift"))
        XCTAssertFalse(StringAlgorithms.hasUniqueCharacters("letter"))
        XCTAssertTrue(StringAlgorithms.isPalindrome("A man, a plan, a canal: Panama"))
        XCTAssertTrue(StringAlgorithms.isAlphanumericPalindrome("A1b2B1a"))
        XCTAssertFalse(StringAlgorithms.isAlphanumericPalindrome("swift"))
    }

    func testAnagramsAndCharacterCounts() {
        XCTAssertTrue(StringAlgorithms.areAnagrams("listen", "silent"))
        XCTAssertTrue(StringAlgorithms.isAnagram("debit card", "bad credit"))
        XCTAssertFalse(StringAlgorithms.areAnagrams("abc", "abd"))
        XCTAssertEqual(StringAlgorithms.firstUniqueCharacter("leetcode"), 0)
        XCTAssertNil(StringAlgorithms.firstUniqueCharacter("aabb"))
        XCTAssertEqual(StringAlgorithms.removeDuplicateCharacters("tree traversal"), "tre avl")
        XCTAssertEqual(StringAlgorithms.removeDuplicates("aabbcc"), "abc")

        let grouped = Set(StringAlgorithms.groupAnagrams(["eat", "tea", "tan", "ate", "nat", "bat"]).map { Set($0) })
        XCTAssertEqual(grouped.count, 3)
        XCTAssertTrue(grouped.contains(["eat", "tea", "ate"]))
    }

    func testSubstringsAndPrefixes() {
        XCTAssertEqual(StringAlgorithms.longestCommonPrefix(["flower", "flow", "flight"]), "fl")
        XCTAssertEqual(StringAlgorithms.longestCommonPrefix([]), "")
        XCTAssertEqual(StringAlgorithms.longestCommonSubstring("OldSite", "NewSite"), "Site")
        XCTAssertEqual(StringAlgorithms.longestSubstringWithoutRepeatingCharacters("abcabcbb"), "abc")
        XCTAssertEqual(StringAlgorithms.longestPalindrome("babad"), "bab")
        XCTAssertEqual(StringAlgorithms.longestPalindromeSubstring("cbbd"), "bb")
        XCTAssertEqual(StringAlgorithms.longestRepeatedSubstring("banana"), "ana")
        XCTAssertEqual(StringAlgorithms.minimumWindowSubstring("ADOBECODEBANC", "ABC"), "BANC")
        XCTAssertEqual(StringAlgorithms.minimumWindowSubstring("a", "aa"), "")
    }

    func testMatchingAndDistanceAlgorithms() {
        XCTAssertEqual(StringAlgorithms.prefixTable("ababaca"), [0, 0, 1, 2, 3, 0, 1])
        XCTAssertEqual(StringAlgorithms.kmpSearch("abxabcabcaby", "abcaby"), [6])
        XCTAssertEqual(StringAlgorithms.editDistance("kitten", "sitting"), 3)
        XCTAssertTrue(StringAlgorithms.isOneEditApart("pale", "ple"))
        XCTAssertTrue(StringAlgorithms.isOneEditApart("pales", "pale"))
        XCTAssertFalse(StringAlgorithms.isOneEditApart("pale", "bake"))
    }

    func testRunLengthEncoding() {
        XCTAssertEqual(StringAlgorithms.runLengthEncode("aaabbc"), "a3b2c1")
        XCTAssertEqual(StringAlgorithms.runLengthDecode("a3b2c1"), "aaabbc")
        XCTAssertEqual(StringAlgorithms.runLengthEncode(""), "")
        XCTAssertEqual(StringAlgorithms.runLengthDecode(""), "")
    }
}
