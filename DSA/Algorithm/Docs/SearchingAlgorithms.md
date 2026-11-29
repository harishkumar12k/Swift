# Searching Algorithms Reference

A quick reference for all searching algorithms implemented in `Search.swift`.

| Algorithm | Time Complexity | Space | Category | Notes |
| :--- | :--- | :--- | :--- | :--- |
| **Linear Search** | O(n) | O(1) | Array | Scans sequentially from start to end. |
| **Sentinel Linear Search** | O(n) | O(1) | Array | Places target at the end to eliminate bounds checks. |
| **Binary Search** | O(log n) | O(1) | Array (Sorted) | Halves the search interval each step. |
| **Meta Binary Search** | O(log n) | O(1) | Array (Sorted) | One-sided binary search using bit-wise index construction. |
| **Ternary Search** | O(log₃ n) | O(1) | Array (Sorted) | Splits the sorted range into three parts. |
| **Jump Search** | O(√n) | O(1) | Array (Sorted) | Jumps ahead by √n blocks, then linear-scans the block. |
| **Interpolation Search** | O(log log n) avg | O(1) | Array (Sorted) | Estimates probe position assuming uniform distribution. |
| **Exponential Search** | O(log n) | O(1) | Array (Sorted) | Doubles range until exceeding target, then binary searches. |
| **Fibonacci Search** | O(log n) | O(1) | Array (Sorted) | Divides array using Fibonacci numbers. |
| **Ubiquitous Binary Search** | O(log n) | O(1) | Array (Sorted) | Minimal-comparison binary search variant. |
| **Hash Table Search** | O(1) avg | O(n) | Hash | Builds/uses a hash map for constant-time lookup. |
| **Sublist Search** | O(n · m) | O(1) | List | Checks if a contiguous sublist exists in a list. |
| **Breadth-First Search (BFS)** | O(V + E) | O(V) | Graph | Explores neighbors level by level using a queue. |
| **Depth-First Search (DFS)** | O(V + E) | O(V) | Graph | Explores as far as possible along each branch. |
| **IDDFS** | O(b^d) | O(d) | Graph | Depth-limited DFS with increasing depth limits. |
| **Uniform Cost Search (UCS)** | O(E log V) | O(V) | Graph | Expands the lowest cumulative-cost node first. |
| **Bidirectional Search** | O(b^(d/2)) | O(b^(d/2)) | Graph | Searches simultaneously from start and goal. |
| **Dijkstra's Algorithm** | O(E log V) | O(V) | Graph | Single-source shortest paths for non-negative weights. |
| **Bellman-Ford Algorithm** | O(V · E) | O(V) | Graph | Single-source shortest paths supporting negative weights. |
| **Floyd-Warshall Algorithm** | O(V³) | O(V²) | Graph | All-pairs shortest paths via dynamic programming. |
| **A* Search** | O(E log V) | O(V) | Informed | Best-first search using `f(n) = g(n) + h(n)`. |
| **IDA*** | O(b^d) | O(d) | Informed | Memory-bounded A* using iterative f-cost thresholds. |
| **Greedy Best-First Search** | O(E log V) | O(V) | Informed | Expands the node with the lowest heuristic `h(n)`. |
| **Beam Search** | O(b · w · d) | O(w) | Informed | Breadth-first search keeping only top `w` candidates per level. |
| **Jump Point Search (JPS)** | O(E log V) | O(V) | Grid | Optimizes A* on uniform grids by pruning symmetric paths. |
| **D* (Dynamic A*)** | O(E log V) | O(V) | Grid | Incremental replanning search for dynamic environments. |
| **LPA*** | O(E log V) | O(V) | Grid | Lifelong Planning A* reusing prior search results. |
| **Theta*** | O(E log V) | O(V) | Grid | Any-angle A* allowing line-of-sight parent shortcuts. |
| **Fringe Search** | O(E) | O(V) | Grid | Cache-friendly alternative to IDA* using a fringe list. |
| **Minimax** | O(b^d) | O(d) | Game Tree | Optimal two-player zero-sum decision search. |
| **Alpha-Beta Pruning** | O(b^(d/2)) best | O(d) | Game Tree | Prunes minimax branches that cannot affect the outcome. |
| **MCTS** | O(k · d) | O(k) | Game Tree | Uses random rollouts and UCB1 to guide tree search. |
| **Hill Climbing** | O(steps) | O(1) | Local | Moves greedily to the best improving neighbor. |
| **Simulated Annealing** | O(steps) | O(1) | Local | Accepts worse neighbors with decaying probability. |
| **Tabu Search** | O(steps · k) | O(tabu) | Local | Uses a tabu list to avoid revisiting recent states. |
| **Genetic Algorithm** | O(gen · pop) | O(pop) | Metaheuristic | Evolves a population via selection, crossover, and mutation. |
| **Local Beam Search** | O(steps · k) | O(k) | Local | Tracks `k` best states in parallel. |
| **Naive String Search** | O(n · m) | O(1) | String | Checks for pattern match at every text offset. |
| **Knuth-Morris-Pratt (KMP)** | O(n + m) | O(m) | String | Uses LPS prefix table to avoid re-scanning characters. |
| **Boyer-Moore** | O(n / m) best | O(σ) | String | Matches right-to-left using bad-character heuristic. |
| **Rabin-Karp** | O(n + m) avg | O(1) | String | Uses rolling hash to find candidate pattern matches. |
| **Z-Algorithm** | O(n + m) | O(n + m) | String | Computes Z-array of longest prefix matches. |
| **Aho-Corasick** | O(n + m + z) | O(m · σ) | String | Multi-pattern search using a trie with failure links. |
| **Grover's Algorithm** | O(√n) | O(n) sim | Quantum | Simulates amplitude amplification to find a marked item. |
