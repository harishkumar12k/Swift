import XCTest
@testable import Algorithm

final class SortTests: XCTestCase {
    private let input = [5, 1, 3, 1, 4, 2]
    private let expected = [1, 1, 2, 3, 4, 5]

    func testComparisonAndHybridSorts() {
        let sorts: [(String, ([Int]) -> [Int])] = [
            ("bubble", Sort.bubbleSort),
            ("selection", Sort.selectionSort),
            ("insertion", Sort.insertionSort),
            ("exchange", Sort.exchangeSort),
            ("binaryInsertion", Sort.binaryInsertionSort),
            ("shell", Sort.shellSort),
            ("cocktail", Sort.cocktailShakerSort),
            ("comb", Sort.combSort),
            ("gnome", Sort.gnomeSort),
            ("cycle", Sort.cycleSort),
            ("merge", Sort.mergeSort),
            ("quick", Sort.quickSort),
            ("dualPivot", Sort.dualPivotQuickSort),
            ("threeWay", Sort.threeWayQuickSort),
            ("heap", Sort.heapSort),
            ("tim", Sort.timSort),
            ("intro", Sort.introSort),
            ("pdq", Sort.pdqSort),
            ("tree", Sort.treeSort),
            ("cube", Sort.cubeSort),
            ("strand", Sort.strandSort),
            ("library", Sort.librarySort),
            ("patience", Sort.patienceSort),
            ("smooth", Sort.smoothSort),
            ("block", Sort.blockSort),
            ("tournament", Sort.tournamentSort),
            ("oddEven", Sort.oddEvenSort),
            ("bitonic", Sort.bitonicSort),
            ("batcher", Sort.batcherOddEvenMergeSort),
            ("pairwise", Sort.pairwiseSortingNetwork),
            ("pancake", Sort.pancakeSort),
            ("stooge", Sort.stoogeSort),
            ("slow", Sort.slowSort),
            ("quantumBogo", Sort.quantumBogoSort),
            ("miracle", { Sort.miracleSort($0) })
        ]

        for (name, sort) in sorts {
            XCTAssertEqual(sort(input), expected, "\(name) sort failed")
            XCTAssertEqual(sort([]), [], "\(name) sort failed for empty input")
            XCTAssertEqual(sort([7]), [7], "\(name) sort failed for one item")
        }
    }

    func testDistributionAndSpecializedSorts() {
        let sorts: [(String, ([Int]) -> [Int])] = [
            ("counting", Sort.countingSort),
            ("radix", Sort.radixSort),
            ("bucket", Sort.bucketSort),
            ("pigeonhole", Sort.pigeonholeSort),
            ("flash", Sort.flashSort),
            ("postman", Sort.postmanSort),
            ("burst", Sort.burstSort),
            ("spread", Sort.spreadSort),
            ("americanFlag", Sort.americanFlagSort),
            ("bead", Sort.beadSort),
            ("spaghetti", Sort.spaghettiSort),
            ("sleep", Sort.sleepSort)
        ]

        for (name, sort) in sorts {
            XCTAssertEqual(sort(input), expected, "\(name) sort failed")
        }
        XCTAssertEqual(Sort.countingSort([-3, 1, -1, 0]), [-3, -1, 0, 1])
        XCTAssertEqual(Sort.radixSort([-3, 1, -1, 0]), [-3, -1, 0, 1])
        XCTAssertEqual(Sort.sleepSort([-3, 1, -1, 0]), [-3, -1, 0, 1])
    }

    func testRandomAndSubsequenceSorts() {
        XCTAssertEqual(Sort.bogoSort([3, 1, 2]), [1, 2, 3])
        XCTAssertEqual(Sort.bozoSort([3, 1, 2]), [1, 2, 3])
        XCTAssertEqual(Sort.stalinSort([5, 1, 4, 2, 3]), [5])
        XCTAssertEqual(Sort.miracleSort([3, 1, 2], allowFallback: false), [3, 1, 2])
        XCTAssertEqual(Sort.miracleSort([3, 1, 2], allowFallback: true), [1, 2, 3])
    }
}
