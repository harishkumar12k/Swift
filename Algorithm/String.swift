/// A collection of common string data structures and algorithms.
/// - SeeAlso: [StringAlgorithms.md](Docs/StringAlgorithms.md) for complexity details.
final class StringAlgorithms {
    private init() {}

    // MARK: - Basic Operations

    /// Returns the string with its characters in reverse order.
    static func reverse(_ text: String) -> String {
        Swift.String(text.reversed())
    }

    /// Returns the string with its characters in reverse order.
    static func reverseString(_ text: String) -> String {
        reverse(text)
    }

    /// Reports whether every character occurs at most once.
    static func hasUniqueCharacters(_ text: String) -> Bool {
        var seen = Set<Character>()
        for character in text {
            if !seen.insert(character).inserted { return false }
        }
        return true
    }

    /// Alias for hasUniqueCharacters.
    static func isUnique(_ text: String) -> Bool {
        hasUniqueCharacters(text)
    }

    /// Returns whether text ignores case and non-letter characters when checked for a palindrome.
    static func isPalindrome(_ text: String) -> Bool {
        let characters = text.lowercased().filter { $0.isLetter }
        return characters.elementsEqual(characters.reversed())
    }

    /// Returns whether text, including only alphanumeric characters and ignoring case, is a palindrome.
    static func isAlphanumericPalindrome(_ text: String) -> Bool {
        let characters = Array(text.lowercased().filter { $0.isLetter || $0.isNumber })
        var left = 0
        var right = characters.count - 1
        while left < right {
            if characters[left] != characters[right] { return false }
            left += 1
            right -= 1
        }
        return true
    }

    // MARK: - Anagrams and Character Counts

    /// Reports whether both strings contain exactly the same characters with the same frequencies.
    static func areAnagrams(_ first: String, _ second: String) -> Bool {
        if first.count != second.count { return false }
        var counts: [Character: Int] = [:]
        for character in first {
            counts[character, default: 0] += 1
        }
        for character in second {
            guard let count = counts[character], count > 0 else { return false }
            counts[character] = count - 1
        }
        return counts.values.allSatisfy { $0 == 0 }
    }

    /// Alias for areAnagrams.
    static func isAnagram(_ first: String, _ second: String) -> Bool {
        areAnagrams(first, second)
    }

    /// Returns the index of the first character that occurs once, or nil.
    static func firstUniqueCharacter(_ text: String) -> Int? {
        let characters = Array(text)
        var counts: [Character: Int] = [:]
        for character in characters {
            counts[character, default: 0] += 1
        }
        for (index, character) in characters.enumerated() {
            if counts[character] == 1 { return index }
        }
        return nil
    }

    /// Removes repeated characters while preserving the first occurrence of each character.
    static func removeDuplicateCharacters(_ text: String) -> String {
        var seen = Set<Character>()
        return Swift.String(text.filter { seen.insert($0).inserted })
    }

    /// Alias for removeDuplicateCharacters.
    static func removeDuplicates(_ text: String) -> String {
        removeDuplicateCharacters(text)
    }

    /// Groups strings that are anagrams of one another.
    static func groupAnagrams(_ words: [String]) -> [[String]] {
        var groups: [String: [String]] = [:]
        for word in words {
            let key = Swift.String(word.sorted())
            groups[key, default: []].append(word)
        }
        return Array(groups.values)
    }

    // MARK: - Substrings and Prefixes

    /// Returns the longest common prefix of the supplied strings.
    static func longestCommonPrefix(_ strings: [String]) -> String {
        guard let first = strings.first else { return "" }
        var prefix = Array(first)
        for text in strings.dropFirst() {
            let characters = Array(text)
            var length = 0
            while length < prefix.count
                && length < characters.count
                && prefix[length] == characters[length] {
                length += 1
            }
            prefix.removeSubrange(length..<prefix.count)
            if prefix.isEmpty { break }
        }
        return Swift.String(prefix)
    }

    /// Returns the longest contiguous substring shared by both strings.
    static func longestCommonSubstring(_ first: String, _ second: String) -> String {
        let firstCharacters = Array(first)
        let secondCharacters = Array(second)
        var previous = Array(repeating: 0, count: secondCharacters.count + 1)
        var longestLength = 0
        var longestEnd = 0

        for i in 1...firstCharacters.count {
            var current = Array(repeating: 0, count: secondCharacters.count + 1)
            for j in 1...secondCharacters.count {
                if firstCharacters[i - 1] == secondCharacters[j - 1] {
                    current[j] = previous[j - 1] + 1
                    if current[j] > longestLength {
                        longestLength = current[j]
                        longestEnd = i
                    }
                }
            }
            previous = current
        }
        guard longestLength > 0 else { return "" }
        let start = longestEnd - longestLength
        return Swift.String(firstCharacters[start..<longestEnd])
    }

    /// Returns the longest substring that has no repeated character.
    static func longestSubstringWithoutRepeatingCharacters(_ text: String) -> String {
        let characters = Array(text)
        var lastIndex: [Character: Int] = [:]
        var start = 0
        var longestStart = 0
        var longestLength = 0

        for (index, character) in characters.enumerated() {
            if let previous = lastIndex[character], previous >= start {
                start = previous + 1
            }
            lastIndex[character] = index
            let length = index - start + 1
            if length > longestLength {
                longestStart = start
                longestLength = length
            }
        }
        guard longestLength > 0 else { return "" }
        return Swift.String(characters[longestStart..<longestStart + longestLength])
    }

    /// Returns the longest palindromic substring.
    static func longestPalindrome(_ text: String) -> String {
        let characters = Array(text)
        guard !characters.isEmpty else { return "" }
        var longestStart = 0
        var longestLength = 1

        func expand(_ left: Int, _ right: Int) -> (Int, Int) {
            var left = left
            var right = right
            while left >= 0 && right < characters.count && characters[left] == characters[right] {
                left -= 1
                right += 1
            }
            let start = left + 1
            let length = right - start - 1
            return (start, length)
        }

        for center in 0..<characters.count {
            let odd = expand(center, center)
            let even = expand(center, center + 1)
            let candidate = odd.1 >= even.1 ? odd : even
            if candidate.1 > longestLength {
                longestStart = candidate.0
                longestLength = candidate.1
            }
        }
        return Swift.String(characters[longestStart..<longestStart + longestLength])
    }

    /// Alias for longestPalindrome.
    static func longestPalindromeSubstring(_ text: String) -> String {
        longestPalindrome(text)
    }

    /// Returns the longest substring that repeats at least once.
    static func longestRepeatedSubstring(_ text: String) -> String {
        let characters = Array(text)
        guard characters.count > 1 else { return "" }
        for length in stride(from: characters.count - 1, through: 1, by: -1) {
            var seen = Set<String>()
            for start in 0...(characters.count - length) {
                let candidate = Swift.String(characters[start..<start + length])
                if seen.contains(candidate) { return candidate }
                seen.insert(candidate)
            }
        }
        return ""
    }

    /// Returns the smallest window in text that contains every character in pattern.
    static func minimumWindowSubstring(_ text: String, pattern: String) -> String {
        guard !pattern.isEmpty && pattern.count <= text.count else { return "" }
        let textCharacters = Array(text)
        let patternCharacters = Array(pattern)
        var required: [Character: Int] = [:]
        for character in patternCharacters {
            required[character, default: 0] += 1
        }

        var window: [Character: Int] = [:]
        var left = 0
        var matched = 0
        var start = 0
        var length = Int.max

        for right in textCharacters.indices {
            let character = textCharacters[right]
            window[character, default: 0] += 1
            if required[character] == window[character] { matched += 1 }

            while matched == required.count {
                if right - left + 1 < length {
                    start = left
                    length = right - left + 1
                }
                let leftCharacter = textCharacters[left]
                window[leftCharacter, default: 0] -= 1
                if let count = required[leftCharacter], window[leftCharacter] == count - 1 {
                    matched -= 1
                }
                left += 1
            }
        }
        return length == Int.max ? "" : Swift.String(textCharacters[start..<start + length])
    }

    // MARK: - Matching and Distances

    /// Builds the longest-prefix-suffix table used by KMP.
    static func prefixTable(_ pattern: String) -> [Int] {
        let characters = Array(pattern)
        var result = Array(repeating: 0, count: characters.count)
        var length = 0
        var index = 1
        while index < characters.count {
            if characters[index] == characters[length] {
                length += 1
                result[index] = length
                index += 1
            } else if length > 0 {
                length = result[length - 1]
            } else {
                index += 1
            }
        }
        return result
    }

    /// Finds every start index of pattern in text using the KMP algorithm.
    static func kmpSearch(_ text: String, pattern: String) -> [Int] {
        guard !pattern.isEmpty, text.count >= pattern.count else { return [] }
        let textCharacters = Array(text)
        let patternCharacters = Array(pattern)
        let table = prefixTable(pattern)
        var matches: [Int] = []
        var matched = 0
        var index = 0
        while index < textCharacters.count {
            if textCharacters[index] == patternCharacters[matched] {
                index += 1
                matched += 1
                if matched == patternCharacters.count {
                    matches.append(index - matched)
                    matched = table[matched - 1]
                }
            } else if matched > 0 {
                matched = table[matched - 1]
            } else {
                index += 1
            }
        }
        return matches
    }

    /// Returns the Levenshtein edit distance between two strings.
    static func editDistance(_ first: String, _ second: String) -> Int {
        let firstCharacters = Array(first)
        let secondCharacters = Array(second)
        var previous = Array(0...secondCharacters.count)
        for i in 1...firstCharacters.count {
            var current = Array(repeating: 0, count: secondCharacters.count + 1)
            current[0] = i
            for j in 1...secondCharacters.count {
                if firstCharacters[i - 1] == secondCharacters[j - 1] {
                    current[j] = previous[j - 1]
                } else {
                    current[j] = 1 + min(previous[j], current[j - 1], previous[j - 1])
                }
            }
            previous = current
        }
        return previous[secondCharacters.count]
    }

    /// Reports whether first and second differ by at most one insertion, deletion, or substitution.
    static func isOneEditApart(_ first: String, _ second: String) -> Bool {
        let firstCharacters = Array(first)
        let secondCharacters = Array(second)
        if abs(firstCharacters.count - secondCharacters.count) > 1 { return false }

        var firstIndex = 0
        var secondIndex = 0
        var edits = 0
        while firstIndex < firstCharacters.count && secondIndex < secondCharacters.count {
            if firstCharacters[firstIndex] == secondCharacters[secondIndex] {
                firstIndex += 1
                secondIndex += 1
            } else {
                edits += 1
                if edits > 1 { return false }
                if firstCharacters.count > secondCharacters.count {
                    firstIndex += 1
                } else if firstCharacters.count < secondCharacters.count {
                    secondIndex += 1
                } else {
                    firstIndex += 1
                    secondIndex += 1
                }
            }
        }
        return edits + (firstCharacters.count - firstIndex) + (secondCharacters.count - secondIndex) <= 1
    }

    // MARK: - Encoding

    /// Encodes repeated adjacent characters in run-length form.
    static func runLengthEncode(_ text: String) -> String {
        let characters = Array(text)
        guard !characters.isEmpty else { return "" }
        var result = ""
        var index = 0
        while index < characters.count {
            let character = characters[index]
            var end = index + 1
            while end < characters.count && characters[end] == character {
                end += 1
            }
            result.append(character)
            result.append(Swift.String(end - index))
            index = end
        }
        return result
    }

    /// Decodes a run-length-encoded string such as `"a3b2"`.
    static func runLengthDecode(_ text: String) -> String {
        var result = ""
        var index = 0
        let characters = Array(text)
        while index < characters.count {
            let character = characters[index]
            index += 1
            var number = ""
            while index < characters.count && characters[index].isNumber {
                number.append(characters[index])
                index += 1
            }
            if let count = Int(number), count >= 0 {
                result.append(contentsOf: repeatElement(character, count: count))
            } else {
                result.append(character)
            }
        }
        return result
    }
}

typealias StringDSA = StringAlgorithms
