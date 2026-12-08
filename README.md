# Swift Algorithms

A Swift collection of classic, hybrid, and specialty data structures and algorithms.
The repository is organized as a Swift Package Manager package with implementations,
focused algorithm references, and XCTest coverage.

## Features

- **Sorting:** comparison, distribution, hybrid, network, recursive, and esoteric sorting
- **Searching:** array, graph, pathfinding, game-tree, local, metaheuristic, string, and
  quantum-inspired searching
- **Bit manipulation:** bit tests and updates, set-bit counting, XOR-based unique lookup,
  and bit reversal
- **Graphs:** traversal, connectivity, cycles, shortest paths, spanning forests, bridges,
  and articulation points
- **Strings:** palindromes, anagrams, substring search, edit distance, KMP, and run-length
  encoding
- **Trees:** traversal, binary search tree operations, validation, metrics, and inversion
- **Swift basics:** small examples for bitwise operators and numeric/string extensions

## Project Structure

```text
Algorithm/
  Sort.swift
  Search.swift
  BitManipulation.swift
  Graph.swift
  String.swift
  Tree.swift
  Docs/
    SortingAlgorithms.md
    SearchingAlgorithms.md
    BitManipulationAlgorithms.md
    GraphAlgorithms.md
    StringAlgorithms.md
    TreeAlgorithms.md
SwiftBasics/
  BitWiseOperator/
  Extensions/
Tests/
  AlgorithmTests/
Package.swift
```

## Algorithm Implementation Guides

- [Sorting algorithms](Algorithm/Docs/SortingAlgorithms.md)
- [Searching algorithms](Algorithm/Docs/SearchingAlgorithms.md)
- [Bit manipulation algorithms](Algorithm/Docs/BitManipulationAlgorithms.md)
- [Graph algorithms](Algorithm/Docs/GraphAlgorithms.md)
- [String algorithms](Algorithm/Docs/StringAlgorithms.md)
- [Tree algorithms](Algorithm/Docs/TreeAlgorithms.md)

## Requirements

- Swift 5.9 or later
- Swift Package Manager

## Building

From the repository root:

```sh
swift build
```

## Running Tests

```sh
swift test
```

The test suite covers sorting, searching, graph, string, and tree algorithms with normal,
edge, empty, duplicate, cyclic, and disconnected inputs where applicable.

## Example

```swift
let sorted = Sort.quickSort([5, 1, 4, 2, 3])
// [1, 2, 3, 4, 5]

let index = Search.binarySearch(sorted, target: 4)
// 3

let reversed = StringAlgorithms.reverse("Swift")
// "tfiwS"
```
