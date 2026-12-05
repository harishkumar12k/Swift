# String Algorithms Reference

A quick reference for string algorithms implemented in `String.swift`.

| Algorithm | Time Complexity | Space | Notes |
| :--- | :--- | :--- | :--- |
| **Reverse** | O(n) | O(n) | Reverses the Unicode characters. |
| **Unique Characters** | O(n) | O(n) | Uses a set to detect repeated characters. |
| **Palindrome** | O(n) | O(n) | Ignores case and non-letter characters. |
| **Alphanumeric Palindrome** | O(n) | O(n) | Ignores case and symbols, preserving letters and numbers. |
| **Anagram** | O(n) | O(k) | Compares character frequencies. |
| **First Unique Character** | O(n) | O(k) | Returns the first character occurring exactly once. |
| **Remove Duplicate Characters** | O(n) | O(k) | Preserves insertion order. |
| **Group Anagrams** | O(n · m log m) | O(n · m) | Groups words by their sorted character key. |
| **Longest Common Prefix** | O(total characters) | O(n) | Compares prefixes across all strings. |
| **Longest Common Substring** | O(n · m) | O(m) | Uses dynamic programming. |
| **Longest Substring Without Repeating** | O(n) | O(k) | Uses a sliding window and last-seen positions. |
| **Longest Palindromic Substring** | O(n²) | O(n) | Expands around every character and gap. |
| **Longest Repeated Substring** | O(n²) | O(n) | Checks decreasing substring lengths. |
| **Minimum Window Substring** | O(n) | O(k) | Uses a sliding window over character frequencies. |
| **KMP / Prefix Table** | O(n + m) | O(n + m) | Avoids repeated comparisons with a longest-prefix table. |
| **Levenshtein Distance** | O(n · m) | O(m) | Counts insertions, deletions, and substitutions. |
| **One Edit Apart** | O(n) | O(1) | Checks for at most one character edit. |
| **Run-Length Encode** | O(n) | O(n) | Counts adjacent repeated characters. |
| **Run-Length Decode** | O(output length) | O(output length) | Decodes characters followed by numeric counts. |
