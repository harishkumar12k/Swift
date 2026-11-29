# Sorting Algorithms Reference

A quick reference for all sorting algorithms implemented in `Sort.swift`.

| Algorithm | Best | Average | Worst | Space | Stable | Notes |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Bubble Sort** | O(n) | O(n²) | O(n²) | O(1) | Yes | Repeatedly swaps adjacent out-of-order elements. |
| **Selection Sort** | O(n²) | O(n²) | O(n²) | O(1) | No | Selects the minimum element and places it at the front. |
| **Insertion Sort** | O(n) | O(n²) | O(n²) | O(1) | Yes | Builds the sorted array one element at a time. |
| **Merge Sort** | O(n log n) | O(n log n) | O(n log n) | O(n) | Yes | Divide-and-conquer sort that merges sorted halves. |
| **Quick Sort** | O(n log n) | O(n log n) | O(n²) | O(log n) | No | Partitions around a pivot and recursively sorts subarrays. |
| **Heap Sort** | O(n log n) | O(n log n) | O(n log n) | O(1) | No | Uses a binary max-heap to extract elements in order. |
| **Shell Sort** | O(n log n) | O(n^(4/3)) | O(n²) | O(1) | No | Generalization of insertion sort using diminishing gaps. |
| **Cycle Sort** | O(n²) | O(n²) | O(n²) | O(1) | No | Minimizes the number of writes by rotating cycles. |
| **Cocktail Shaker Sort** | O(n) | O(n²) | O(n²) | O(1) | Yes | Bidirectional bubble sort. |
| **Comb Sort** | O(n log n) | O(n²) | O(n²) | O(1) | No | Improves bubble sort by using a shrinking gap (> 1). |
| **Gnome Sort** | O(n) | O(n²) | O(n²) | O(1) | Yes | Moves elements backward like insertion sort via swaps. |
| **Counting Sort** | O(n + k) | O(n + k) | O(n + k) | O(n + k) | Yes | Counts occurrences of each integer value. |
| **Radix Sort** | O(nk) | O(nk) | O(nk) | O(n + k) | Yes | Sorts integers digit by digit from least to most significant. |
| **Bucket Sort** | O(n + k) | O(n + k) | O(n²) | O(n + k) | Yes | Distributes elements into buckets, sorts each, and concatenates. |
| **Pigeonhole Sort** | O(n + N) | O(n + N) | O(n + N) | O(n + N) | Yes | Places elements into pigeonholes matching their key range. |
| **TimSort** | O(n) | O(n log n) | O(n log n) | O(n) | Yes | Hybrid of merge sort and insertion sort on natural runs. |
| **IntroSort** | O(n log n) | O(n log n) | O(n log n) | O(log n) | No | Hybrid of quicksort, heapsort, and insertion sort. |
| **Tree Sort** | O(n log n) | O(n log n) | O(n²) | O(n) | Yes | Inserts elements into a BST and performs an in-order traversal. |
| **Cube Sort** | O(n) | O(n log n) | O(n log n) | O(n) | No | Parallel-friendly multi-dimensional balanced tree/cube sort. |
| **Strand Sort** | O(n) | O(n²) | O(n²) | O(n) | Yes | Repeatedly extracts sorted strands and merges them. |
| **Library Sort** | O(n) | O(n log n) | O(n²) | O(n) | Yes | Gapped insertion sort leaving spaces for faster insertions. |
| **Patience Sorting** | O(n) | O(n log n) | O(n log n) | O(n) | No | Deals elements into piles and merges them using a min-heap. |
| **Smoothsort** | O(n) | O(n log n) | O(n log n) | O(1) | No | Heapsort variant using Leonardo heaps, adaptive to nearly sorted data. |
| **Block Sort** | O(n) | O(n log n) | O(n log n) | O(1) | Yes | In-place stable merge sort using internal buffer blocks. |
| **Tournament Sort** | O(n log n) | O(n log n) | O(n log n) | O(n) | No | Uses a tournament tree to repeatedly select the minimum element. |
| **Odd-Even Sort** | O(n) | O(n²) | O(n²) | O(1) | Yes | Parallel-friendly bubble sort comparing odd/even indexed pairs. |
| **Bitonic Sorter** | O(log² n) par | O(log² n) par | O(n log² n) | O(n log² n) | No | Sorting network that builds and merges bitonic sequences. |
| **Batcher Odd-Even Mergesort** | O(log² n) par | O(log² n) par | O(n log² n) | O(n log² n) | No | Sorting network using recursive odd-even merges. |
| **Pairwise Sorting Network** | O(log² n) par | O(log² n) par | O(n log² n) | O(n log² n) | No | Sorting network that pairs elements and merges them. |
| **Flashsort** | O(n) | O(n + r) | O(n²) | O(n) | No | Distribution sort using linear interpolation into classes. |
| **Postman Sort** | O(n) | O(n + k) | O(n²) | O(n + k) | Yes | Top-down radix-like distribution sort by most significant digit. |
| **Burstsort** | O(n) | O(n log n) | O(n log n) | O(n) | No | Cache-efficient trie/bucket sort for strings or integer keys. |
| **Spreadsort** | O(n) | O(n log(k/n)) | O(n log n) | O(n) | No | Hybrid radix/comparison sort (Boost.Sort style). |
| **American Flag Sort** | O(nk) | O(nk) | O(nk) | O(k) | No | In-place MSD radix sort using bucket counts. |
| **Bead Sort** | O(S) | O(S) | O(S) | O(n · max) | No | Gravity-inspired sort for non-negative integers. |
| **Spaghetti Sort** | O(n) | O(n) | O(n) | O(n) | No | Analog-inspired sort selecting rods by length. |
| **Pancake Sorting** | O(n) | O(n²) | O(n²) | O(1) | No | Sorts by repeatedly flipping prefixes of the array. |
| **Stooge Sort** | O(n^2.7095) | O(n^2.7095) | O(n^2.7095) | O(n) | No | Recursive sort that sorts first 2/3, last 2/3, and first 2/3 again. |
| **BogoSort** | O(n) | O((n+1)!) | Unbounded | O(1) | No | Randomly shuffles until sorted. |
| **Bozo Sort** | O(n) | O((n+1)!) | Unbounded | O(1) | No | Randomly swaps two elements until sorted. |
| **Slowsort** | O(n^(log n)) | O(n^(log n)) | O(n^(log n)) | O(n) | No | Multiply-and-surrender recursive sort. |
| **Sleep Sort** | O(max) | O(max) | O(max) | O(n) | No | Schedules each element with a delay proportional to its value. |
| **Quantum BogoSort** | O(n) | O(n) | O(n) | O(n) | No | Joke sort: checks if sorted, otherwise "destroys the universe" (throws/falls back). |
| **Stalin Sort** | O(n) | O(n) | O(n) | O(n) | Yes | Removes any element that is out of order, leaving a sorted subsequence. |
| **Miracle Sort** | O(n) | Unbounded | Unbounded | O(1) | No | Waits for a cosmic ray / miracle to sort the array (bounded check here). |
| **Exchange Sort** | O(n²) | O(n²) | O(n²) | O(1) | No | Compares each element with all subsequent elements and swaps. |
| **Binary Insertion Sort** | O(n log n) | O(n²) | O(n²) | O(1) | Yes | Uses binary search to find the insertion position. |
| **Dual-Pivot Quicksort** | O(n log n) | O(n log n) | O(n²) | O(log n) | No | Partitions into three parts using two pivots. |
| **3-Way Quicksort** | O(n) | O(n log n) | O(n²) | O(log n) | No | Partitions into `< pivot`, `== pivot`, and `> pivot`. |
| **pdqsort** | O(n) | O(n log n) | O(n log n) | O(log n) | No | Pattern-Defeating Quicksort: adaptive hybrid of quicksort, heapsort, and insertion sort. |
