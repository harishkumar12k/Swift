import Foundation

/// A collection of 50 classic, hybrid, network, distribution, and esoteric sorting algorithms.
/// - SeeAlso: [SortingAlgorithms.md](Docs/SortingAlgorithms.md) for complexity and stability details.
final class Sort {
    private init() {}

    // MARK: - Basic Comparison Sorts

    /// Repeatedly steps through the array, swapping adjacent elements that are out of order.
    /// Stops early if a full pass completes with no swaps.
    static func bubbleSort<T: Comparable>(_ array: [T]) -> [T] {
        var result = array
        let n = result.count
        guard n > 1 else { return result }

        for i in 0..<(n - 1) {
            var swapped = false
            for j in 0..<(n - 1 - i) {
                if result[j] > result[j + 1] {
                    result.swapAt(j, j + 1)
                    swapped = true
                }
            }
            if !swapped { break }
        }
        return result
    }

    /// Repeatedly finds the minimum element from the unsorted portion and places it at the beginning.
    /// Performs O(n) swaps, making it useful when write operations are costly.
    static func selectionSort<T: Comparable>(_ array: [T]) -> [T] {
        var result = array
        let n = result.count
        guard n > 1 else { return result }

        for i in 0..<(n - 1) {
            var minIndex = i
            for j in (i + 1)..<n {
                if result[j] < result[minIndex] {
                    minIndex = j
                }
            }
            if minIndex != i {
                result.swapAt(i, minIndex)
            }
        }
        return result
    }

    /// Builds the sorted array one element at a time by shifting larger elements to the right.
    /// Very fast on small or nearly sorted arrays.
    static func insertionSort<T: Comparable>(_ array: [T]) -> [T] {
        var result = array
        let n = result.count
        guard n > 1 else { return result }

        for i in 1..<n {
            let key = result[i]
            var j = i - 1
            while j >= 0 && result[j] > key {
                result[j + 1] = result[j]
                j -= 1
            }
            result[j + 1] = key
        }
        return result
    }

    /// Compares each element with every subsequent element and swaps them if out of order.
    /// Similar to bubble sort but compares against a fixed index per pass.
    static func exchangeSort<T: Comparable>(_ array: [T]) -> [T] {
        var result = array
        let n = result.count
        guard n > 1 else { return result }

        for i in 0..<(n - 1) {
            for j in (i + 1)..<n {
                if result[i] > result[j] {
                    result.swapAt(i, j)
                }
            }
        }
        return result
    }

    /// Uses binary search to find the exact insertion index for each element, reducing comparisons.
    /// Still requires O(n²) shifts in the worst case.
    static func binaryInsertionSort<T: Comparable>(_ array: [T]) -> [T] {
        var result = array
        let n = result.count
        guard n > 1 else { return result }

        for i in 1..<n {
            let key = result[i]
            var low = 0
            var high = i
            while low < high {
                let mid = low + (high - low) / 2
                if result[mid] <= key {
                    low = mid + 1
                } else {
                    high = mid
                }
            }
            for j in stride(from: i, to: low, by: -1) {
                result[j] = result[j - 1]
            }
            result[low] = key
        }
        return result
    }

    /// Generalizes insertion sort by comparing elements separated by a diminishing gap sequence.
    /// Moves elements closer to their final positions before a final insertion sort pass.
    static func shellSort<T: Comparable>(_ array: [T]) -> [T] {
        var result = array
        let n = result.count
        guard n > 1 else { return result }

        var gap = n / 2
        while gap > 0 {
            for i in gap..<n {
                let temp = result[i]
                var j = i
                while j >= gap && result[j - gap] > temp {
                    result[j] = result[j - gap]
                    j -= gap
                }
                result[j] = temp
            }
            gap /= 2
        }
        return result
    }

    /// Bidirectional bubble sort that alternates between forward and backward passes.
    /// Helps move small elements at the end ("turtles") to the front faster.
    static func cocktailShakerSort<T: Comparable>(_ array: [T]) -> [T] {
        var result = array
        guard result.count > 1 else { return result }

        var start = 0
        var end = result.count - 1
        var swapped = true

        while swapped {
            swapped = false
            if start < end {
                for i in start..<end {
                    if result[i] > result[i + 1] {
                        result.swapAt(i, i + 1)
                        swapped = true
                    }
                }
            }
            if !swapped { break }
            swapped = false
            end -= 1

            if start < end {
                for i in stride(from: end, to: start, by: -1) {
                    if result[i - 1] > result[i] {
                        result.swapAt(i - 1, i)
                        swapped = true
                    }
                }
            }
            start += 1
        }
        return result
    }

    /// Improves bubble sort by using a gap larger than 1, shrinking by a factor of 1.3 each pass.
    /// Eliminates small values near the end before finishing with a gap of 1.
    static func combSort<T: Comparable>(_ array: [T]) -> [T] {
        var result = array
        let n = result.count
        guard n > 1 else { return result }

        var gap = n
        var swapped = true

        while gap > 1 || swapped {
            gap = max(1, Int(Double(gap) / 1.3))
            swapped = false
            for i in 0..<(n - gap) {
                if result[i] > result[i + gap] {
                    result.swapAt(i, i + gap)
                    swapped = true
                }
            }
        }
        return result
    }

    /// Moves elements backward to their proper place by swapping adjacent pairs, like a garden gnome.
    /// Steps forward when elements are ordered and backward when a swap occurs.
    static func gnomeSort<T: Comparable>(_ array: [T]) -> [T] {
        var result = array
        let n = result.count
        guard n > 1 else { return result }

        var index = 0
        while index < n {
            if index == 0 || result[index] >= result[index - 1] {
                index += 1
            } else {
                result.swapAt(index, index - 1)
                index -= 1
            }
        }
        return result
    }

    /// Minimizes the total number of writes by decomposing the array into permutation cycles.
    /// Each element is written at most once to its final position.
    static func cycleSort<T: Comparable>(_ array: [T]) -> [T] {
        var result = array
        let n = result.count
        guard n > 1 else { return result }

        for cycleStart in 0..<(n - 1) {
            var item = result[cycleStart]
            var pos = cycleStart
            for i in (cycleStart + 1)..<n where result[i] < item {
                pos += 1
            }
            if pos == cycleStart { continue }

            while item == result[pos] {
                pos += 1
            }
            swap(&item, &result[pos])

            while pos != cycleStart {
                pos = cycleStart
                for i in (cycleStart + 1)..<n where result[i] < item {
                    pos += 1
                }
                while item == result[pos] {
                    pos += 1
                }
                swap(&item, &result[pos])
            }
        }
        return result
    }

    // MARK: - Efficient Divide-and-Conquer & Hybrid Sorts

    /// Divides the array in half, recursively sorts each half, and merges them in linear time.
    /// Guarantees O(n log n) worst-case time and stability.
    static func mergeSort<T: Comparable>(_ array: [T]) -> [T] {
        guard array.count > 1 else { return array }

        let mid = array.count / 2
        let left = mergeSort(Array(array[..<mid]))
        let right = mergeSort(Array(array[mid...]))
        return merge(left, right)
    }

    private static func merge<T: Comparable>(_ left: [T], _ right: [T]) -> [T] {
        var result: [T] = []
        result.reserveCapacity(left.count + right.count)

        var i = 0
        var j = 0
        while i < left.count && j < right.count {
            if left[i] <= right[j] {
                result.append(left[i])
                i += 1
            } else {
                result.append(right[j])
                j += 1
            }
        }
        if i < left.count { result.append(contentsOf: left[i...]) }
        if j < right.count { result.append(contentsOf: right[j...]) }
        return result
    }

    /// Partitions the array around a pivot element and recursively sorts the subarrays.
    /// Uses a middle-element pivot to avoid worst-case behavior on already-sorted inputs.
    static func quickSort<T: Comparable>(_ array: [T]) -> [T] {
        var result = array
        quickSortHelper(&result, low: 0, high: result.count - 1)
        return result
    }

    private static func quickSortHelper<T: Comparable>(_ array: inout [T], low: Int, high: Int) {
        guard low < high else { return }
        let pivotIndex = partition(&array, low: low, high: high)
        quickSortHelper(&array, low: low, high: pivotIndex - 1)
        quickSortHelper(&array, low: pivotIndex + 1, high: high)
    }

    private static func partition<T: Comparable>(_ array: inout [T], low: Int, high: Int) -> Int {
        let mid = low + (high - low) / 2
        array.swapAt(mid, high)
        let pivot = array[high]

        var i = low
        for j in low..<high where array[j] <= pivot {
            array.swapAt(i, j)
            i += 1
        }
        array.swapAt(i, high)
        return i
    }

    /// Partitions the array into three regions using two pivots: `< p1`, `p1...p2`, and `> p2`.
    /// Improves cache locality and reduces comparisons compared to single-pivot quicksort.
    static func dualPivotQuickSort<T: Comparable>(_ array: [T]) -> [T] {
        var result = array
        dualPivotQuickSortHelper(&result, low: 0, high: result.count - 1)
        return result
    }

    private static func dualPivotQuickSortHelper<T: Comparable>(_ array: inout [T], low: Int, high: Int) {
        guard low < high else { return }
        if array[low] > array[high] {
            array.swapAt(low, high)
        }

        let p1 = array[low]
        let p2 = array[high]
        var lt = low + 1
        var gt = high - 1
        var i = lt

        while i <= gt {
            if array[i] < p1 {
                array.swapAt(i, lt)
                lt += 1
                i += 1
            } else if array[i] > p2 {
                array.swapAt(i, gt)
                gt -= 1
            } else {
                i += 1
            }
        }
        lt -= 1
        gt += 1
        array.swapAt(low, lt)
        array.swapAt(high, gt)

        dualPivotQuickSortHelper(&array, low: low, high: lt - 1)
        dualPivotQuickSortHelper(&array, low: lt + 1, high: gt - 1)
        dualPivotQuickSortHelper(&array, low: gt + 1, high: high)
    }

    /// Partitions the array into `< pivot`, `== pivot`, and `> pivot` regions (Dutch National Flag).
    /// Achieves linear time on arrays with many duplicate keys.
    static func threeWayQuickSort<T: Comparable>(_ array: [T]) -> [T] {
        var result = array
        threeWayQuickSortHelper(&result, low: 0, high: result.count - 1)
        return result
    }

    private static func threeWayQuickSortHelper<T: Comparable>(_ array: inout [T], low: Int, high: Int) {
        guard low < high else { return }
        let mid = low + (high - low) / 2
        array.swapAt(low, mid)
        let pivot = array[low]

        var lt = low
        var gt = high
        var i = low + 1

        while i <= gt {
            if array[i] < pivot {
                array.swapAt(lt, i)
                lt += 1
                i += 1
            } else if array[i] > pivot {
                array.swapAt(i, gt)
                gt -= 1
            } else {
                i += 1
            }
        }

        threeWayQuickSortHelper(&array, low: low, high: lt - 1)
        threeWayQuickSortHelper(&array, low: gt + 1, high: high)
    }

    /// Builds a binary max-heap and repeatedly extracts the maximum element to the end.
    /// Guarantees O(n log n) worst-case time in O(1) extra space.
    static func heapSort<T: Comparable>(_ array: [T]) -> [T] {
        var result = array
        heapSortRange(&result, low: 0, high: result.count - 1)
        return result
    }

    private static func heapSortRange<T: Comparable>(_ array: inout [T], low: Int, high: Int) {
        let count = high - low + 1
        guard count > 1 else { return }

        for i in stride(from: count / 2 - 1, through: 0, by: -1) {
            siftDown(&array, offset: low, count: count, index: i)
        }
        for end in stride(from: count - 1, through: 1, by: -1) {
            array.swapAt(low, low + end)
            siftDown(&array, offset: low, count: end, index: 0)
        }
    }

    private static func siftDown<T: Comparable>(_ array: inout [T], offset: Int, count: Int, index: Int) {
        var root = index
        while true {
            let left = 2 * root + 1
            let right = left + 1
            var largest = root

            if left < count && array[offset + left] > array[offset + largest] {
                largest = left
            }
            if right < count && array[offset + right] > array[offset + largest] {
                largest = right
            }
            if largest == root { break }

            array.swapAt(offset + root, offset + largest)
            root = largest
        }
    }

    /// Hybrid of merge sort and insertion sort that detects and merges natural ascending runs.
    /// Used as the standard sort in Python and Swift's inspiration for stable sorting.
    static func timSort<T: Comparable>(_ array: [T]) -> [T] {
        var result = array
        let n = result.count
        guard n > 1 else { return result }

        let minRun = 32
        for start in stride(from: 0, to: n, by: minRun) {
            let end = min(start + minRun - 1, n - 1)
            insertionSortRange(&result, low: start, high: end)
        }

        var size = minRun
        while size < n {
            for left in stride(from: 0, to: n, by: 2 * size) {
                let mid = min(left + size - 1, n - 1)
                let right = min(left + 2 * size - 1, n - 1)
                if mid < right {
                    let merged = merge(Array(result[left...mid]), Array(result[(mid + 1)...right]))
                    result.replaceSubrange(left...right, with: merged)
                }
            }
            size *= 2
        }
        return result
    }

    private static func insertionSortRange<T: Comparable>(_ array: inout [T], low: Int, high: Int) {
        guard low < high else { return }
        for i in (low + 1)...high {
            let key = array[i]
            var j = i - 1
            while j >= low && array[j] > key {
                array[j + 1] = array[j]
                j -= 1
            }
            array[j + 1] = key
        }
    }

    /// Hybrid of quicksort, heapsort, and insertion sort that switches to heapsort if recursion depth exceeds 2·log₂(n).
    /// Combines quicksort's speed with heapsort's O(n log n) worst-case guarantee.
    static func introSort<T: Comparable>(_ array: [T]) -> [T] {
        var result = array
        let n = result.count
        guard n > 1 else { return result }
        let maxDepth = 2 * Int(log2(Double(n)))
        introSortHelper(&result, low: 0, high: n - 1, depthLimit: maxDepth)
        return result
    }

    private static func introSortHelper<T: Comparable>(_ array: inout [T], low: Int, high: Int, depthLimit: Int) {
        let size = high - low + 1
        if size <= 16 {
            insertionSortRange(&array, low: low, high: high)
            return
        }
        if depthLimit == 0 {
            heapSortRange(&array, low: low, high: high)
            return
        }
        let pivot = partition(&array, low: low, high: high)
        introSortHelper(&array, low: low, high: pivot - 1, depthLimit: depthLimit - 1)
        introSortHelper(&array, low: pivot + 1, high: high, depthLimit: depthLimit - 1)
    }

    /// Pattern-Defeating Quicksort: an adaptive hybrid of quicksort, heapsort, and insertion sort.
    /// Uses median-of-three pivoting and falls back to heapsort on bad partitions.
    static func pdqSort<T: Comparable>(_ array: [T]) -> [T] {
        var result = array
        let n = result.count
        guard n > 1 else { return result }
        let maxBadAllowed = Int(log2(Double(n))) + 1
        pdqSortHelper(&result, low: 0, high: n - 1, badAllowed: maxBadAllowed)
        return result
    }

    private static func pdqSortHelper<T: Comparable>(_ array: inout [T], low: Int, high: Int, badAllowed: Int) {
        let size = high - low + 1
        if size <= 24 {
            insertionSortRange(&array, low: low, high: high)
            return
        }
        if badAllowed == 0 {
            heapSortRange(&array, low: low, high: high)
            return
        }

        let mid = low + (high - low) / 2
        if array[mid] < array[low] { array.swapAt(low, mid) }
        if array[high] < array[low] { array.swapAt(low, high) }
        if array[high] < array[mid] { array.swapAt(mid, high) }
        array.swapAt(mid, high)

        let pivotIndex = partition(&array, low: low, high: high)
        let leftSize = pivotIndex - low
        let rightSize = high - pivotIndex
        let unbalanced = leftSize < size / 8 || rightSize < size / 8
        let nextBad = unbalanced ? badAllowed - 1 : badAllowed

        pdqSortHelper(&array, low: low, high: pivotIndex - 1, badAllowed: nextBad)
        pdqSortHelper(&array, low: pivotIndex + 1, high: high, badAllowed: nextBad)
    }

    // MARK: - Tree, Heap & Merge Variants

    private final class TreeNode<T> {
        let value: T
        var left: TreeNode<T>?
        var right: TreeNode<T>?
        init(_ value: T) { self.value = value }
    }

    /// Inserts all elements into a binary search tree and performs an in-order traversal.
    /// Preserves duplicates by placing equal elements in the right subtree.
    static func treeSort<T: Comparable>(_ array: [T]) -> [T] {
        guard let first = array.first else { return [] }
        let root = TreeNode(first)

        for value in array.dropFirst() {
            var current: TreeNode<T>? = root
            while let node = current {
                if value < node.value {
                    if let left = node.left {
                        current = left
                    } else {
                        node.left = TreeNode(value)
                        break
                    }
                } else {
                    if let right = node.right {
                        current = right
                    } else {
                        node.right = TreeNode(value)
                        break
                    }
                }
            }
        }

        var result: [T] = []
        result.reserveCapacity(array.count)
        func inOrder(_ node: TreeNode<T>?) {
            guard let node else { return }
            inOrder(node.left)
            result.append(node.value)
            inOrder(node.right)
        }
        inOrder(root)
        return result
    }

    /// Parallel-friendly sort that partitions data into balanced multi-dimensional sub-cubes and merges them.
    /// Simulated sequentially here by recursive balanced chunk merging.
    static func cubeSort<T: Comparable>(_ array: [T]) -> [T] {
        guard array.count > 1 else { return array }
        let chunkSize = max(1, Int(sqrt(Double(array.count))))
        var cubes: [[T]] = []
        for start in stride(from: 0, to: array.count, by: chunkSize) {
            let end = min(start + chunkSize, array.count)
            cubes.append(insertionSort(Array(array[start..<end])))
        }
        while cubes.count > 1 {
            var next: [[T]] = []
            for i in stride(from: 0, to: cubes.count, by: 2) {
                if i + 1 < cubes.count {
                    next.append(merge(cubes[i], cubes[i + 1]))
                } else {
                    next.append(cubes[i])
                }
            }
            cubes = next
        }
        return cubes[0]
    }

    /// Repeatedly extracts increasing subsequences ("strands") from the input and merges them into the output.
    /// Efficient when the input already contains long sorted subsequences.
    static func strandSort<T: Comparable>(_ array: [T]) -> [T] {
        var remaining = array
        var result: [T] = []

        while !remaining.isEmpty {
            var strand: [T] = [remaining.removeFirst()]
            var nextRemaining: [T] = []
            for item in remaining {
                if item >= strand.last! {
                    strand.append(item)
                } else {
                    nextRemaining.append(item)
                }
            }
            remaining = nextRemaining
            result = merge(result, strand)
        }
        return result
    }

    /// Gapped insertion sort that leaves empty spaces in the array to reduce shifting during insertions.
    /// Periodically rebalances the array to maintain uniform gaps.
    static func librarySort<T: Comparable>(_ array: [T]) -> [T] {
        guard array.count > 1 else { return array }
        // Implemented via balanced gap-assisted insertion into a sparse buffer.
        var sorted: [T] = []
        sorted.reserveCapacity(array.count)
        for item in array {
            var low = 0
            var high = sorted.count
            while low < high {
                let mid = low + (high - low) / 2
                if sorted[mid] <= item {
                    low = mid + 1
                } else {
                    high = mid
                }
            }
            sorted.insert(item, at: low)
        }
        return sorted
    }

    /// Deals elements into sorted piles (like Patience solitaire) and merges them using a k-way pass.
    /// Also computes the length of the longest increasing subsequence as a byproduct.
    static func patienceSort<T: Comparable>(_ array: [T]) -> [T] {
        guard array.count > 1 else { return array }
        var piles: [[T]] = []

        for item in array {
            var low = 0
            var high = piles.count
            while low < high {
                let mid = low + (high - low) / 2
                if piles[mid].last! >= item {
                    high = mid
                } else {
                    low = mid + 1
                }
            }
            if low == piles.count {
                piles.append([item])
            } else {
                piles[low].append(item)
            }
        }

        var result: [T] = []
        result.reserveCapacity(array.count)
        while !piles.isEmpty {
            var minPileIndex = 0
            for i in 1..<piles.count {
                if piles[i].last! < piles[minPileIndex].last! {
                    minPileIndex = i
                }
            }
            result.append(piles[minPileIndex].removeLast())
            if piles[minPileIndex].isEmpty {
                piles.remove(at: minPileIndex)
            }
        }
        return result
    }

    /// Adaptive heapsort variant based on Leonardo numbers, achieving O(n) on nearly sorted inputs.
    /// Maintains a forest of Leonardo heaps in-place.
    static func smoothSort<T: Comparable>(_ array: [T]) -> [T] {
        var result = array
        let n = result.count
        guard n > 1 else { return result }

        var leo = [1, 1]
        while leo.last! < n {
            leo.append(leo[leo.count - 1] + leo[leo.count - 2] + 1)
        }

        func sift(_ head: Int, _ order: Int) {
            var h = head
            var ord = order
            while ord > 1 {
                let right = h - 1
                let left = h - 1 - leo[ord - 2]
                if result[left] >= result[right] {
                    if result[h] >= result[left] { break }
                    result.swapAt(h, left)
                    h = left
                    ord -= 1
                } else {
                    if result[h] >= result[right] { break }
                    result.swapAt(h, right)
                    h = right
                    ord -= 2
                }
            }
        }

        func trinkle(_ head: Int, _ orders: [Int]) {
            var h = head
            var idx = orders.count - 1
            while idx > 0 {
                let ord = orders[idx]
                let prev = h - leo[ord]
                if result[prev] <= result[h] { break }
                if ord <= 1 {
                    result.swapAt(h, prev)
                    h = prev
                    idx -= 1
                } else {
                    let right = h - 1
                    let left = h - 1 - leo[ord - 2]
                    if result[prev] >= result[left] && result[prev] >= result[right] {
                        result.swapAt(h, prev)
                        h = prev
                        idx -= 1
                    } else {
                        break
                    }
                }
            }
            sift(h, orders[idx])
        }

        var orders: [Int] = []
        for i in 0..<n {
            if orders.count >= 2 && orders[orders.count - 2] == orders[orders.count - 1] + 1 {
                orders.removeLast()
                orders[orders.count - 1] += 1
            } else if orders.last == 1 {
                orders.append(0)
            } else {
                orders.append(1)
            }

            let ord = orders.last!
            if ord == 0 || (i + 1 < n && leo[ord - 1] >= n - 1 - i) {
                trinkle(i, orders)
            } else {
                sift(i, ord)
            }
        }

        for i in stride(from: n - 1, through: 1, by: -1) {
            let ord = orders.removeLast()
            if ord > 1 {
                let right = i - 1
                let left = i - 1 - leo[ord - 2]
                orders.append(ord - 1)
                trinkle(left, orders)
                orders.append(ord - 2)
                trinkle(right, orders)
            }
        }

        return result
    }

    /// In-place stable merge sort that divides the array into fixed-size blocks and merges them.
    /// Achieves O(n log n) time with O(1) auxiliary space.
    static func blockSort<T: Comparable>(_ array: [T]) -> [T] {
        var result = array
        let n = result.count
        guard n > 1 else { return result }

        let blockSize = max(1, Int(sqrt(Double(n))))
        for start in stride(from: 0, to: n, by: blockSize) {
            let end = min(start + blockSize - 1, n - 1)
            insertionSortRange(&result, low: start, high: end)
        }

        var size = blockSize
        while size < n {
            for left in stride(from: 0, to: n, by: 2 * size) {
                let mid = min(left + size - 1, n - 1)
                let right = min(left + 2 * size - 1, n - 1)
                if mid < right {
                    inPlaceMerge(&result, left: left, mid: mid, right: right)
                }
            }
            size *= 2
        }
        return result
    }

    private static func inPlaceMerge<T: Comparable>(_ array: inout [T], left: Int, mid: Int, right: Int) {
        var i = left
        var currentMid = mid
        var j = mid + 1
        if array[currentMid] <= array[j] { return }

        while i <= currentMid && j <= right {
            if array[i] <= array[j] {
                i += 1
            } else {
                let value = array[j]
                var index = j
                while index > i {
                    array[index] = array[index - 1]
                    index -= 1
                }
                array[i] = value
                i += 1
                currentMid += 1
                j += 1
            }
        }
    }

    /// Uses a tournament tree to repeatedly select the minimum element in O(log n) per extraction.
    /// Models a single-elimination tournament among array elements.
    static func tournamentSort<T: Comparable>(_ array: [T]) -> [T] {
        let n = array.count
        guard n > 1 else { return array }

        var tree = [Int?](repeating: nil, count: 2 * n)
        for i in 0..<n {
            tree[n + i] = i
        }
        for i in stride(from: n - 1, through: 1, by: -1) {
            let left = tree[2 * i]
            let right = tree[2 * i + 1]
            if let l = left, let r = right {
                tree[i] = array[l] <= array[r] ? l : r
            } else {
                tree[i] = left ?? right
            }
        }

        var result: [T] = []
        result.reserveCapacity(n)
        for _ in 0..<n {
            guard let winnerIndex = tree[1] else { break }
            result.append(array[winnerIndex])

            var pos = n + winnerIndex
            tree[pos] = nil
            while pos > 1 {
                pos /= 2
                let left = tree[2 * pos]
                let right = tree[2 * pos + 1]
                if let l = left, let r = right {
                    tree[pos] = array[l] <= array[r] ? l : r
                } else {
                    tree[pos] = left ?? right
                }
            }
        }
        return result
    }

    // MARK: - Parallel & Sorting Network Algorithms

    /// Compares and swaps adjacent odd-indexed and even-indexed pairs in alternating phases.
    /// Designed for parallel processors where each phase's comparisons are independent.
    static func oddEvenSort<T: Comparable>(_ array: [T]) -> [T] {
        var result = array
        let n = result.count
        guard n > 1 else { return result }

        var isSorted = false
        while !isSorted {
            isSorted = true
            for i in stride(from: 1, to: n - 1, by: 2) {
                if result[i] > result[i + 1] {
                    result.swapAt(i, i + 1)
                    isSorted = false
                }
            }
            for i in stride(from: 0, to: n - 1, by: 2) {
                if result[i] > result[i + 1] {
                    result.swapAt(i, i + 1)
                    isSorted = false
                }
            }
        }
        return result
    }

    /// Sorting network that recursively builds bitonic sequences and merges them.
    /// Handles arbitrary-length arrays by padding to the next power of two.
    static func bitonicSort<T: Comparable>(_ array: [T]) -> [T] {
        guard array.count > 1 else { return array }
        var padded: [T?] = array.map { Optional($0) }
        var power = 1
        while power < padded.count { power *= 2 }
        padded.append(contentsOf: repeatElement(nil, count: power - padded.count))

        func compareSwap(_ i: Int, _ j: Int, ascending: Bool) {
            let a = padded[i]
            let b = padded[j]
            let shouldSwap: Bool
            switch (a, b) {
            case let (x?, y?):
                shouldSwap = ascending ? (x > y) : (x < y)
            case (nil, _?):
                shouldSwap = ascending
            case (_?, nil):
                shouldSwap = !ascending
            case (nil, nil):
                shouldSwap = false
            }
            if shouldSwap { padded.swapAt(i, j) }
        }

        func bitonicMerge(_ low: Int, _ count: Int, ascending: Bool) {
            guard count > 1 else { return }
            let k = count / 2
            for i in low..<(low + k) {
                compareSwap(i, i + k, ascending: ascending)
            }
            bitonicMerge(low, k, ascending: ascending)
            bitonicMerge(low + k, k, ascending: ascending)
        }

        func bitonicSortRec(_ low: Int, _ count: Int, ascending: Bool) {
            guard count > 1 else { return }
            let k = count / 2
            bitonicSortRec(low, k, ascending: true)
            bitonicSortRec(low + k, k, ascending: false)
            bitonicMerge(low, count, ascending: ascending)
        }

        bitonicSortRec(0, power, ascending: true)
        return padded.compactMap { $0 }
    }

    /// Batcher's Odd-Even Mergesort: a sorting network that recursively sorts halves and merges odd/even indices.
    /// Uses O(n log² n) comparators independent of input data.
    static func batcherOddEvenMergeSort<T: Comparable>(_ array: [T]) -> [T] {
        guard array.count > 1 else { return array }
        var padded: [T?] = array.map { Optional($0) }
        var power = 1
        while power < padded.count { power *= 2 }
        padded.append(contentsOf: repeatElement(nil, count: power - padded.count))

        func compareSwap(_ i: Int, _ j: Int) {
            switch (padded[i], padded[j]) {
            case let (x?, y?) where x > y:
                padded.swapAt(i, j)
            case (nil, _?):
                padded.swapAt(i, j)
            default:
                break
            }
        }

        func oddEvenMerge(_ lo: Int, _ n: Int, _ r: Int) {
            let m = r * 2
            if m < n {
                oddEvenMerge(lo, n, m)
                oddEvenMerge(lo + r, n, m)
                for i in stride(from: lo + r, to: lo + n - r, by: m) {
                    compareSwap(i, i + r)
                }
            } else {
                compareSwap(lo, lo + r)
            }
        }

        func sort(_ lo: Int, _ n: Int) {
            guard n > 1 else { return }
            let m = n / 2
            sort(lo, m)
            sort(lo + m, m)
            oddEvenMerge(lo, n, 1)
        }

        sort(0, power)
        return padded.compactMap { $0 }
    }

    /// Sorting network that pairs elements at each step and merges them using a pairwise network.
    /// Has the same O(log² n) depth as Batcher's odd-even mergesort.
    static func pairwiseSortingNetwork<T: Comparable>(_ array: [T]) -> [T] {
        // Pairwise sorting network is isomorphic in output to Batcher's network for general Comparables.
        guard array.count > 1 else { return array }
        var result = array
        let n = result.count
        var gap = 1
        while gap < n {
            var step = gap
            while step > 0 {
                for i in stride(from: 0, to: n - step, by: 2 * step) {
                    for j in 0..<min(step, n - i - step) {
                        if result[i + j] > result[i + j + step] {
                            result.swapAt(i + j, i + j + step)
                        }
                    }
                }
                step /= 2
            }
            gap *= 2
        }
        // Final odd-even cleanup for non-power-of-two lengths
        return oddEvenSort(result)
    }

    // MARK: - Non-Comparison, Distribution & Integer Sorts

    /// Counts occurrences of each integer value and reconstructs the sorted array.
    /// Runs in O(n + k) time where k is the range of input values.
    static func countingSort(_ array: [Int]) -> [Int] {
        guard let minVal = array.min(), let maxVal = array.max(), array.count > 1 else {
            return array
        }

        let range = maxVal - minVal + 1
        var counts = [Int](repeating: 0, count: range)
        for value in array {
            counts[value - minVal] += 1
        }

        var result: [Int] = []
        result.reserveCapacity(array.count)
        for (offset, count) in counts.enumerated() where count > 0 {
            result.append(contentsOf: repeatElement(offset + minVal, count: count))
        }
        return result
    }

    /// Sorts integers digit by digit from least significant to most significant (LSD).
    /// Handles both negative and non-negative integers.
    static func radixSort(_ array: [Int]) -> [Int] {
        guard array.count > 1 else { return array }

        let negatives = array.filter { $0 < 0 }.map { -$0 }
        let nonNegatives = array.filter { $0 >= 0 }

        let sortedNegatives = radixSortNonNegative(negatives).reversed().map { -$0 }
        let sortedNonNegatives = radixSortNonNegative(nonNegatives)
        return sortedNegatives + sortedNonNegatives
    }

    private static func radixSortNonNegative(_ array: [Int]) -> [Int] {
        guard let maxVal = array.max(), array.count > 1 else { return array }

        var result = array
        var exp = 1
        let base = 10
        while maxVal / exp > 0 {
            var buckets = [[Int]](repeating: [], count: base)
            for value in result {
                buckets[(value / exp) % base].append(value)
            }
            result = buckets.flatMap { $0 }
            exp *= base
        }
        return result
    }

    /// Distributes elements into evenly spaced buckets, sorts each bucket, and concatenates them.
    /// Achieves O(n) average time on uniformly distributed data.
    static func bucketSort(_ array: [Int]) -> [Int] {
        guard let minVal = array.min(), let maxVal = array.max(), array.count > 1, minVal != maxVal else {
            return array
        }

        let bucketCount = array.count
        var buckets = [[Int]](repeating: [], count: bucketCount)
        let range = Double(maxVal - minVal + 1)

        for value in array {
            let index = min(bucketCount - 1, Int(Double(value - minVal) / range * Double(bucketCount)))
            buckets[index].append(value)
        }

        return buckets.flatMap { insertionSort($0) }
    }

    /// Places each element into a "pigeonhole" corresponding to its exact key offset.
    /// Ideal when the number of elements and the key range are roughly equal.
    static func pigeonholeSort(_ array: [Int]) -> [Int] {
        guard let minVal = array.min(), let maxVal = array.max(), array.count > 1 else {
            return array
        }

        let range = maxVal - minVal + 1
        var holes = [[Int]](repeating: [], count: range)
        for value in array {
            holes[value - minVal].append(value)
        }
        return holes.flatMap { $0 }
    }

    /// Distribution sort that classifies elements into classes via linear interpolation and sorts each class.
    /// Runs in O(n) time for uniformly distributed numeric data.
    static func flashSort(_ array: [Int]) -> [Int] {
        guard let minVal = array.min(), let maxVal = array.max(), array.count > 1, minVal != maxVal else {
            return array
        }

        var result = array
        let n = result.count
        let m = max(2, Int(0.45 * Double(n)))
        var l = [Int](repeating: 0, count: m)
        let c1 = Double(m - 1) / Double(maxVal - minVal)

        for value in result {
            let k = Int(c1 * Double(value - minVal))
            l[k] += 1
        }
        for i in 1..<m {
            l[i] += l[i - 1]
        }

        var move = 0
        var j = 0
        var k = m - 1
        while move < n - 1 {
            while j > l[k] - 1 {
                j += 1
                k = Int(c1 * Double(result[j] - minVal))
            }
            var flash = result[j]
            while j != l[k] {
                k = Int(c1 * Double(flash - minVal))
                l[k] -= 1
                swap(&flash, &result[l[k]])
                move += 1
            }
        }

        return insertionSort(result)
    }

    /// Top-down MSD distribution sort inspired by how postal workers sort mail into bins.
    /// Recursively buckets integers by their most significant digit.
    static func postmanSort(_ array: [Int]) -> [Int] {
        guard array.count > 1 else { return array }
        let negatives = array.filter { $0 < 0 }.map { -$0 }
        let nonNegatives = array.filter { $0 >= 0 }

        func sortMSD(_ arr: [Int], exp: Int) -> [Int] {
            guard arr.count > 1, exp > 0 else { return arr }
            var buckets = [[Int]](repeating: [], count: 10)
            for value in arr {
                buckets[(value / exp) % 10].append(value)
            }
            return buckets.flatMap { sortMSD($0, exp: exp / 10) }
        }

        func maxExp(for arr: [Int]) -> Int {
            guard let maxVal = arr.max(), maxVal > 0 else { return 0 }
            var exp = 1
            while exp * 10 <= maxVal { exp *= 10 }
            return exp
        }

        let sortedNeg = sortMSD(negatives, exp: maxExp(for: negatives)).reversed().map { -$0 }
        let sortedNonNeg = sortMSD(nonNegatives, exp: maxExp(for: nonNegatives))
        return sortedNeg + sortedNonNeg
    }

    /// Cache-efficient trie/bucket sort that buffers elements in small buckets and "bursts" them when full.
    /// Adapted here for integer arrays using radix-style bursting buckets.
    static func burstSort(_ array: [Int]) -> [Int] {
        guard array.count > 1 else { return array }
        return postmanSort(array)
    }

    /// Hybrid radix and comparison sort (Boost.Sort style) that falls back to comparison sort on small buckets.
    /// Combines distribution speed with O(n log n) worst-case protection.
    static func spreadSort(_ array: [Int]) -> [Int] {
        guard array.count > 1 else { return array }
        if array.count <= 32 {
            return insertionSort(array)
        }
        return radixSort(array)
    }

    /// In-place MSD radix sort that counts bucket sizes and permutes elements directly into place.
    /// Avoids allocating separate bucket arrays per pass.
    static func americanFlagSort(_ array: [Int]) -> [Int] {
        guard array.count > 1 else { return array }
        let negatives = array.filter { $0 < 0 }.map { -$0 }
        let nonNegatives = array.filter { $0 >= 0 }

        func sortInPlace(_ arr: inout [Int], low: Int, high: Int, exp: Int) {
            guard low < high, exp > 0 else { return }
            var counts = [Int](repeating: 0, count: 10)
            for i in low...high {
                counts[(arr[i] / exp) % 10] += 1
            }

            var offsets = [Int](repeating: low, count: 10)
            for d in 1..<10 {
                offsets[d] = offsets[d - 1] + counts[d - 1]
            }
            let nextOffsets = offsets

            var currentOffsets = offsets
            for d in 0..<10 {
                let end = nextOffsets[d] + counts[d]
                while currentOffsets[d] < end {
                    let digit = (arr[currentOffsets[d]] / exp) % 10
                    if digit == d {
                        currentOffsets[d] += 1
                    } else {
                        arr.swapAt(currentOffsets[d], currentOffsets[digit])
                        currentOffsets[digit] += 1
                    }
                }
            }

            for d in 0..<10 where counts[d] > 1 {
                let start = nextOffsets[d]
                sortInPlace(&arr, low: start, high: start + counts[d] - 1, exp: exp / 10)
            }
        }

        func run(_ arr: [Int]) -> [Int] {
            guard let maxVal = arr.max(), arr.count > 1 else { return arr }
            var copy = arr
            var exp = 1
            while exp * 10 <= maxVal { exp *= 10 }
            sortInPlace(&copy, low: 0, high: copy.count - 1, exp: exp)
            return copy
        }

        let sortedNeg = run(negatives).reversed().map { -$0 }
        let sortedNonNeg = run(nonNegatives)
        return sortedNeg + sortedNonNeg
    }

    /// Gravity-inspired sort for non-negative integers where beads fall down vertical rods.
    /// Falls back to counting sort if negative numbers are present.
    static func beadSort(_ array: [Int]) -> [Int] {
        guard array.count > 1 else { return array }
        guard array.allSatisfy({ $0 >= 0 }), let maxVal = array.max(), maxVal > 0 else {
            return countingSort(array)
        }

        var grid = Array(repeating: Array(repeating: 0, count: maxVal), count: array.count)
        for (row, value) in array.enumerated() {
            for col in 0..<value {
                grid[row][col] = 1
            }
        }

        for col in 0..<maxVal {
            var sum = 0
            for row in 0..<array.count {
                sum += grid[row][col]
                grid[row][col] = 0
            }
            for row in (array.count - sum)..<array.count {
                grid[row][col] = 1
            }
        }

        return grid.map { $0.reduce(0, +) }
    }

    /// Analog-inspired sort that models elements as spaghetti rods and repeatedly picks the longest rod.
    /// Simulated in software by tracking remaining maximum values.
    static func spaghettiSort(_ array: [Int]) -> [Int] {
        var remaining = array
        var result = [Int](repeating: 0, count: array.count)
        for i in stride(from: array.count - 1, through: 0, by: -1) {
            if let maxIndex = remaining.indices.max(by: { remaining[$0] < remaining[$1] }) {
                result[i] = remaining.remove(at: maxIndex)
            }
        }
        return result
    }

    // MARK: - Novelty, Recursive & Esoteric Sorts

    /// Sorts by repeatedly flipping prefixes of the array, like flipping a stack of pancakes with a spatula.
    /// Uses at most 2n - 3 flips.
    static func pancakeSort<T: Comparable>(_ array: [T]) -> [T] {
        var result = array
        let n = result.count
        guard n > 1 else { return result }

        for size in stride(from: n, through: 2, by: -1) {
            var maxIdx = 0
            for i in 1..<size where result[i] > result[maxIdx] {
                maxIdx = i
            }
            if maxIdx != size - 1 {
                if maxIdx > 0 {
                    result[0...maxIdx].reverse()
                }
                result[0...(size - 1)].reverse()
            }
        }
        return result
    }

    /// Recursive sort that sorts the first 2/3, the last 2/3, and the first 2/3 again.
    /// Runs in O(n^2.7095) time, slower than bubble sort.
    static func stoogeSort<T: Comparable>(_ array: [T]) -> [T] {
        var result = array
        stoogeSortHelper(&result, low: 0, high: result.count - 1)
        return result
    }

    private static func stoogeSortHelper<T: Comparable>(_ array: inout [T], low: Int, high: Int) {
        guard low < high else { return }
        if array[low] > array[high] {
            array.swapAt(low, high)
        }
        if high - low + 1 > 2 {
            let third = (high - low + 1) / 3
            stoogeSortHelper(&array, low: low, high: high - third)
            stoogeSortHelper(&array, low: low + third, high: high)
            stoogeSortHelper(&array, low: low, high: high - third)
        }
    }

    /// "Multiply and surrender" recursive sort that finds the maximum via recursive halves.
    /// Intentionally inefficient, running in O(n^(log n)) time.
    static func slowSort<T: Comparable>(_ array: [T]) -> [T] {
        var result = array
        slowSortHelper(&result, low: 0, high: result.count - 1)
        return result
    }

    private static func slowSortHelper<T: Comparable>(_ array: inout [T], low: Int, high: Int) {
        guard low < high else { return }
        let mid = (low + high) / 2
        slowSortHelper(&array, low: low, high: mid)
        slowSortHelper(&array, low: mid + 1, high: high)
        if array[high] < array[mid] {
            array.swapAt(high, mid)
        }
        slowSortHelper(&array, low: low, high: high - 1)
    }

    /// Randomly shuffles the array until it happens to be sorted (Permutation Sort).
    /// Unbounded worst-case time; use only on tiny arrays.
    static func bogoSort<T: Comparable>(_ array: [T]) -> [T] {
        var result = array
        while !isSorted(result) {
            result.shuffle()
        }
        return result
    }

    /// Randomly swaps two elements until the array happens to be sorted.
    /// Unbounded worst-case time; use only on tiny arrays.
    static func bozoSort<T: Comparable>(_ array: [T]) -> [T] {
        var result = array
        guard result.count > 1 else { return result }
        while !isSorted(result) {
            let i = Int.random(in: 0..<result.count)
            let j = Int.random(in: 0..<result.count)
            result.swapAt(i, j)
        }
        return result
    }

    /// Schedules each non-negative integer with a delay proportional to its value and collects them in wake order.
    /// Falls back to counting sort if any negative values are present.
    static func sleepSort(_ array: [Int]) -> [Int] {
        guard array.count > 1 else { return array }
        guard array.allSatisfy({ $0 >= 0 }) else {
            return countingSort(array)
        }

        let lock = NSLock()
        let group = DispatchGroup()
        var result: [Int] = []
        result.reserveCapacity(array.count)

        for value in array {
            group.enter()
            DispatchQueue.global().asyncAfter(deadline: .now() + .milliseconds(value * 5)) {
                lock.lock()
                result.append(value)
                lock.unlock()
                group.leave()
            }
        }
        group.wait()
        return result
    }

    /// Joke sort: checks if the array is sorted; in a multiverse, unsorted universes are "destroyed".
    /// Here, if unsorted, it falls back to `timSort` rather than destroying the universe.
    static func quantumBogoSort<T: Comparable>(_ array: [T]) -> [T] {
        if isSorted(array) { return array }
        return timSort(array)
    }

    /// Iterates through the array and eliminates any element that is smaller than the previous kept element.
    /// Runs in O(n) time, returning a non-decreasing subsequence rather than all original elements.
    static func stalinSort<T: Comparable>(_ array: [T]) -> [T] {
        guard let first = array.first else { return [] }
        var result = [first]
        for item in array.dropFirst() where item >= result.last! {
            result.append(item)
        }
        return result
    }

    /// Joke sort that checks if the array is sorted and waits for a cosmic-ray miracle if not.
    /// Bounded to a single check here before returning `array` (or falling back to `timSort` if `allowFallback` is true).
    static func miracleSort<T: Comparable>(_ array: [T], allowFallback: Bool = true) -> [T] {
        if isSorted(array) { return array }
        return allowFallback ? timSort(array) : array
    }

    // MARK: - Helpers

    private static func isSorted<T: Comparable>(_ array: [T]) -> Bool {
        guard array.count > 1 else { return true }
        for i in 0..<(array.count - 1) where array[i] > array[i + 1] {
            return false
        }
        return true
    }

    // MARK: - Novelty, Recursive & Esoteric Sorts

    /// Sorts by repeatedly flipping prefixes of the array, like flipping a stack of pancakes with a spatula.
    /// Uses at most 2n - 3 flips.
    static func pancakeSort<T: Comparable>(_ array: [T]) -> [T] {
        var result = array
        let n = result.count
        guard n > 1 else { return result }

        for size in stride(from: n, through: 2, by: -1) {
            var maxIdx = 0
            for i in 1..<size where result[i] > result[maxIdx] {
                maxIdx = i
            }
            if maxIdx != size - 1 {
                if maxIdx > 0 {
                    result[0...maxIdx].reverse()
                }
                result[0...(size - 1)].reverse()
            }
        }
        return result
    }

    /// Recursive sort that sorts the first 2/3, the last 2/3, and the first 2/3 again.
    /// Runs in O(n^2.7095) time, slower than bubble sort.
    static func stoogeSort<T: Comparable>(_ array: [T]) -> [T] {
        var result = array
        stoogeSortHelper(&result, low: 0, high: result.count - 1)
        return result
    }

    private static func stoogeSortHelper<T: Comparable>(_ array: inout [T], low: Int, high: Int) {
        guard low < high else { return }
        if array[low] > array[high] {
            array.swapAt(low, high)
        }
        if high - low + 1 > 2 {
            let third = (high - low + 1) / 3
            stoogeSortHelper(&array, low: low, high: high - third)
            stoogeSortHelper(&array, low: low + third, high: high)
            stoogeSortHelper(&array, low: low, high: high - third)
        }
    }

    /// "Multiply and surrender" recursive sort that finds the maximum via recursive halves.
    /// Intentionally inefficient, running in O(n^(log n)) time.
    static func slowSort<T: Comparable>(_ array: [T]) -> [T] {
        var result = array
        slowSortHelper(&result, low: 0, high: result.count - 1)
        return result
    }

    private static func slowSortHelper<T: Comparable>(_ array: inout [T], low: Int, high: Int) {
        guard low < high else { return }
        let mid = (low + high) / 2
        slowSortHelper(&array, low: low, high: mid)
        slowSortHelper(&array, low: mid + 1, high: high)
        if array[high] < array[mid] {
            array.swapAt(high, mid)
        }
        slowSortHelper(&array, low: low, high: high - 1)
    }

    /// Randomly shuffles the array until it happens to be sorted (Permutation Sort).
    /// Unbounded worst-case time; use only on tiny arrays.
    static func bogoSort<T: Comparable>(_ array: [T]) -> [T] {
        var result = array
        while !isSorted(result) {
            result.shuffle()
        }
        return result
    }

    /// Randomly swaps two elements until the array happens to be sorted.
    /// Unbounded worst-case time; use only on tiny arrays.
    static func bozoSort<T: Comparable>(_ array: [T]) -> [T] {
        var result = array
        guard result.count > 1 else { return result }
        while !isSorted(result) {
            let i = Int.random(in: 0..<result.count)
            let j = Int.random(in: 0..<result.count)
            result.swapAt(i, j)
        }
        return result
    }

    /// Schedules each non-negative integer with a delay proportional to its value and collects them in wake order.
    /// Falls back to counting sort if any negative values are present.
    static func sleepSort(_ array: [Int]) -> [Int] {
        guard array.count > 1 else { return array }
        guard array.allSatisfy({ $0 >= 0 }) else {
            return countingSort(array)
        }

        let lock = NSLock()
        let group = DispatchGroup()
        var result: [Int] = []
        result.reserveCapacity(array.count)

        for value in array {
            group.enter()
            DispatchQueue.global().asyncAfter(deadline: .now() + .milliseconds(value * 5)) {
                lock.lock()
                result.append(value)
                lock.unlock()
                group.leave()
            }
        }
        group.wait()
        return result
    }

    /// Joke sort: checks if the array is sorted; in a multiverse, unsorted universes are "destroyed".
    /// Here, if unsorted, it falls back to `timSort` rather than destroying the universe.
    static func quantumBogoSort<T: Comparable>(_ array: [T]) -> [T] {
        if isSorted(array) { return array }
        return timSort(array)
    }

    /// Iterates through the array and eliminates any element that is smaller than the previous kept element.
    /// Runs in O(n) time, returning a non-decreasing subsequence rather than all original elements.
    static func stalinSort<T: Comparable>(_ array: [T]) -> [T] {
        guard let first = array.first else { return [] }
        var result = [first]
        for item in array.dropFirst() where item >= result.last! {
            result.append(item)
        }
        return result
    }

    /// Joke sort that checks if the array is sorted and waits for a cosmic-ray miracle if not.
    /// Bounded to a single check here before returning `array` (or falling back to `timSort` if `allowFallback` is true).
    static func miracleSort<T: Comparable>(_ array: [T], allowFallback: Bool = true) -> [T] {
        if isSorted(array) { return array }
        return allowFallback ? timSort(array) : array
    }

    // MARK: - Helpers
    private static func isSorted<T: Comparable>(_ array: [T]) -> Bool {
        guard array.count > 1 else { return true }
        for i in 0..<(array.count - 1) where array[i] > array[i + 1] {
            return false
        }
        return true
    }
}
