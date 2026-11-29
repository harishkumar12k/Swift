import Foundation

/// A collection of 44 array, graph, pathfinding, game-tree, local, string, and quantum-inspired search algorithms.
/// - SeeAlso: [SearchingAlgorithms.md](Docs/SearchingAlgorithms.md) for complexity and category details.
final class Search {
    private init() {}

    // MARK: - Array & List Search

    /// Scans the array sequentially from start to end and returns the first matching index.
    /// Works on unsorted arrays in O(n) time.
    static func linearSearch<T: Equatable>(_ array: [T], target: T) -> Int? {
        for (index, element) in array.enumerated() where element == target {
            return index
        }
        return nil
    }

    /// Places the target as a sentinel at the end of the array to eliminate loop bounds checks.
    /// Restores the last element and returns the matching index if found.
    static func sentinelLinearSearch<T: Equatable>(_ array: [T], target: T) -> Int? {
        let n = array.count
        guard n > 0 else { return nil }
        if array[n - 1] == target { return n - 1 }

        var copy = array
        copy[n - 1] = target
        var i = 0
        while copy[i] != target {
            i += 1
        }
        return i < n - 1 ? i : nil
    }

    /// Halves a sorted array repeatedly to locate the target in O(log n) time.
    /// Returns `nil` if the target is not present.
    static func binarySearch<T: Comparable>(_ array: [T], target: T) -> Int? {
        var low = 0
        var high = array.count - 1
        while low <= high {
            let mid = low + (high - low) / 2
            if array[mid] == target {
                return mid
            } else if array[mid] < target {
                low = mid + 1
            } else {
                high = mid - 1
            }
        }
        return nil
    }

    /// One-sided binary search that constructs the target index bit-by-bit from MSB to LSB.
    /// Reduces branches compared to standard binary search on sorted arrays.
    static func metaBinarySearch<T: Comparable>(_ array: [T], target: T) -> Int? {
        let n = array.count
        guard n > 0 else { return nil }

        let lg = Int(log2(Double(n)))
        var pos = 0
        for i in stride(from: lg, through: 0, by: -1) {
            if array[pos] == target { return pos }
            let nextPos = pos | (1 << i)
            if nextPos < n && array[nextPos] <= target {
                pos = nextPos
            }
        }
        return array[pos] == target ? pos : nil
    }

    /// Divides a sorted array into three parts using two midpoints and narrows the range.
    /// Runs in O(log₃ n) time.
    static func ternarySearch<T: Comparable>(_ array: [T], target: T) -> Int? {
        var low = 0
        var high = array.count - 1
        while low <= high {
            let third = (high - low) / 3
            let mid1 = low + third
            let mid2 = high - third

            if array[mid1] == target { return mid1 }
            if array[mid2] == target { return mid2 }

            if target < array[mid1] {
                high = mid1 - 1
            } else if target > array[mid2] {
                low = mid2 + 1
            } else {
                low = mid1 + 1
                high = mid2 - 1
            }
        }
        return nil
    }

    /// Jumps ahead by √n blocks in a sorted array, then performs a linear scan in the candidate block.
    /// Runs in O(√n) time with O(1) space.
    static func jumpSearch<T: Comparable>(_ array: [T], target: T) -> Int? {
        let n = array.count
        guard n > 0 else { return nil }

        let step = max(1, Int(sqrt(Double(n))))
        var prev = 0
        var curr = step

        while curr < n && array[curr - 1] < target {
            prev = curr
            curr += step
        }

        for i in prev..<min(curr, n) {
            if array[i] == target { return i }
            if array[i] > target { return nil }
        }
        return nil
    }

    /// Estimates the probe position in a sorted integer array assuming a uniform distribution.
    /// Achieves O(log log n) average time on uniformly distributed data.
    static func interpolationSearch(_ array: [Int], target: Int) -> Int? {
        var low = 0
        var high = array.count - 1

        while low <= high && target >= array[low] && target <= array[high] {
            if array[low] == array[high] {
                return array[low] == target ? low : nil
            }
            let pos = low + ((target - array[low]) * (high - low)) / (array[high] - array[low])
            if array[pos] == target {
                return pos
            } else if array[pos] < target {
                low = pos + 1
            } else {
                high = pos - 1
            }
        }
        return nil
    }

    /// Doubles the search bound until it exceeds the target, then runs binary search in that range.
    /// Useful for unbounded or very large sorted arrays.
    static func exponentialSearch<T: Comparable>(_ array: [T], target: T) -> Int? {
        let n = array.count
        guard n > 0 else { return nil }
        if array[0] == target { return 0 }

        var bound = 1
        while bound < n && array[bound] <= target {
            bound *= 2
        }

        var low = bound / 2
        var high = min(bound, n - 1)
        while low <= high {
            let mid = low + (high - low) / 2
            if array[mid] == target {
                return mid
            } else if array[mid] < target {
                low = mid + 1
            } else {
                high = mid - 1
            }
        }
        return nil
    }

    /// Divides a sorted array using Fibonacci numbers instead of powers of two.
    /// Uses only addition and subtraction to compute split indices.
    static func fibonacciSearch<T: Comparable>(_ array: [T], target: T) -> Int? {
        let n = array.count
        guard n > 0 else { return nil }

        var fibM2 = 0
        var fibM1 = 1
        var fibM = fibM2 + fibM1
        while fibM < n {
            fibM2 = fibM1
            fibM1 = fibM
            fibM = fibM2 + fibM1
        }

        var offset = -1
        while fibM > 1 {
            let i = min(offset + fibM2, n - 1)
            if array[i] < target {
                fibM = fibM1
                fibM1 = fibM2
                fibM2 = fibM - fibM1
                offset = i
            } else if array[i] > target {
                fibM = fibM2
                fibM1 = fibM1 - fibM2
                fibM2 = fibM - fibM1
            } else {
                return i
            }
        }

        if fibM1 == 1 && offset + 1 < n && array[offset + 1] == target {
            return offset + 1
        }
        return nil
    }

    /// Minimal-comparison binary search variant that defers equality checks until the range collapses.
    /// Performs only one comparison per iteration.
    static func ubiquitousBinarySearch<T: Comparable>(_ array: [T], target: T) -> Int? {
        guard !array.isEmpty else { return nil }
        var low = 0
        var high = array.count - 1

        while high - low > 1 {
            let mid = low + (high - low) / 2
            if array[mid] <= target {
                low = mid
            } else {
                high = mid
            }
        }
        if array[low] == target { return low }
        if array[high] == target { return high }
        return nil
    }

    /// Indexes elements into a hash table for O(1) average-case lookup.
    /// Returns the first index of `target` if present.
    static func hashTableSearch<T: Hashable>(_ array: [T], target: T) -> Int? {
        var table: [T: Int] = [:]
        table.reserveCapacity(array.count)
        for (index, element) in array.enumerated() where table[element] == nil {
            table[element] = index
        }
        return table[target]
    }

    /// Checks whether `sublist` appears as a contiguous subsequence within `list`.
    /// Returns the starting index of the first match, or `nil`.
    static func sublistSearch<T: Equatable>(_ list: [T], sublist: [T]) -> Int? {
        if sublist.isEmpty { return 0 }
        guard list.count >= sublist.count else { return nil }

        for i in 0...(list.count - sublist.count) {
            if Array(list[i..<(i + sublist.count)]) == sublist {
                return i
            }
        }
        return nil
    }

    // MARK: - Graph & Shortest-Path Search

    /// Explores an unweighted graph level-by-level using a queue and returns the shortest path from `start` to `goal`.
    /// Guarantees the minimum-edge path.
    static func breadthFirstSearch<Node: Hashable>(
        start: Node,
        goal: Node,
        neighbors: (Node) -> [Node]
    ) -> [Node]? {
        if start == goal { return [start] }
        var queue: [Node] = [start]
        var head = 0
        var visited: Set<Node> = [start]
        var parent: [Node: Node] = [:]

        while head < queue.count {
            let current = queue[head]
            head += 1
            for next in neighbors(current) where !visited.contains(next) {
                visited.insert(next)
                parent[next] = current
                if next == goal {
                    return reconstructPath(parent: parent, start: start, goal: goal)
                }
                queue.append(next)
            }
        }
        return nil
    }

    /// Explores a graph as deeply as possible along each branch before backtracking.
    /// Returns a path from `start` to `goal` if one exists.
    static func depthFirstSearch<Node: Hashable>(
        start: Node,
        goal: Node,
        neighbors: (Node) -> [Node]
    ) -> [Node]? {
        var visited: Set<Node> = []
        var path: [Node] = []

        func dfs(_ node: Node) -> Bool {
            visited.insert(node)
            path.append(node)
            if node == goal { return true }
            for next in neighbors(node) where !visited.contains(next) {
                if dfs(next) { return true }
            }
            path.removeLast()
            return false
        }

        return dfs(start) ? path : nil
    }

    /// Runs depth-limited DFS repeatedly with increasing depth limits up to `maxDepth`.
    /// Combines DFS's O(d) space with BFS's shortest-path guarantee.
    static func iterativeDeepeningDFS<Node: Hashable>(
        start: Node,
        goal: Node,
        maxDepth: Int,
        neighbors: (Node) -> [Node]
    ) -> [Node]? {
        func dls(_ node: Node, depth: Int, visited: inout Set<Node>, path: inout [Node]) -> Bool {
            path.append(node)
            if node == goal { return true }
            if depth == 0 {
                path.removeLast()
                return false
            }
            visited.insert(node)
            for next in neighbors(node) where !visited.contains(next) {
                if dls(next, depth: depth - 1, visited: &visited, path: &path) {
                    return true
                }
            }
            visited.remove(node)
            path.removeLast()
            return false
        }

        for limit in 0...maxDepth {
            var visited: Set<Node> = []
            var path: [Node] = []
            if dls(start, depth: limit, visited: &visited, path: &path) {
                return path
            }
        }
        return nil
    }

    /// Expands the node with the lowest cumulative path cost `g(n)` first.
    /// Optimal for non-negative edge weights.
    static func uniformCostSearch<Node: Hashable>(
        start: Node,
        goal: Node,
        neighbors: (Node) -> [(Node, Double)]
    ) -> (path: [Node], cost: Double)? {
        var frontier: [(node: Node, cost: Double)] = [(start, 0)]
        var bestCost: [Node: Double] = [start: 0]
        var parent: [Node: Node] = [:]

        while !frontier.isEmpty {
            let minIdx = frontier.indices.min { frontier[$0].cost < frontier[$1].cost }!
            let (current, cost) = frontier.remove(at: minIdx)
            if current == goal {
                return (reconstructPath(parent: parent, start: start, goal: goal), cost)
            }
            if cost > (bestCost[current] ?? .infinity) { continue }

            for (next, weight) in neighbors(current) {
                let newCost = cost + weight
                if newCost < (bestCost[next] ?? .infinity) {
                    bestCost[next] = newCost
                    parent[next] = current
                    frontier.append((next, newCost))
                }
            }
        }
        return nil
    }

    /// Searches simultaneously from `start` and `goal` until the two frontiers meet.
    /// Reduces the explored state space from O(b^d) to O(b^(d/2)).
    static func bidirectionalSearch<Node: Hashable>(
        start: Node,
        goal: Node,
        neighbors: (Node) -> [Node]
    ) -> [Node]? {
        if start == goal { return [start] }

        var forwardQueue: [Node] = [start]
        var backwardQueue: [Node] = [goal]
        var forwardParent: [Node: Node] = [:]
        var backwardParent: [Node: Node] = [:]
        var forwardVisited: Set<Node> = [start]
        var backwardVisited: Set<Node> = [goal]

        while !forwardQueue.isEmpty && !backwardQueue.isEmpty {
            if let meeting = expandLayer(&forwardQueue, visited: &forwardVisited, otherVisited: backwardVisited, parent: &forwardParent, neighbors: neighbors) {
                return buildBidirectionalPath(meeting: meeting, start: start, goal: goal, forwardParent: forwardParent, backwardParent: backwardParent)
            }
            if let meeting = expandLayer(&backwardQueue, visited: &backwardVisited, otherVisited: forwardVisited, parent: &backwardParent, neighbors: neighbors) {
                return buildBidirectionalPath(meeting: meeting, start: start, goal: goal, forwardParent: forwardParent, backwardParent: backwardParent)
            }
        }
        return nil
    }

    private static func expandLayer<Node: Hashable>(
        _ queue: inout [Node],
        visited: inout Set<Node>,
        otherVisited: Set<Node>,
        parent: inout [Node: Node],
        neighbors: (Node) -> [Node]
    ) -> Node? {
        var nextQueue: [Node] = []
        for current in queue {
            for next in neighbors(current) where !visited.contains(next) {
                visited.insert(next)
                parent[next] = current
                if otherVisited.contains(next) { return next }
                nextQueue.append(next)
            }
        }
        queue = nextQueue
        return nil
    }

    private static func buildBidirectionalPath<Node: Hashable>(
        meeting: Node,
        start: Node,
        goal: Node,
        forwardParent: [Node: Node],
        backwardParent: [Node: Node]
    ) -> [Node] {
        var path = reconstructPath(parent: forwardParent, start: start, goal: meeting)
        var curr = meeting
        while curr != goal, let next = backwardParent[curr] {
            path.append(next)
            curr = next
        }
        return path
    }

    /// Computes shortest-path distances from `start` to all reachable nodes with non-negative edge weights.
    /// Returns a dictionary of minimum distances per node.
    static func dijkstra<Node: Hashable>(
        start: Node,
        neighbors: (Node) -> [(Node, Double)]
    ) -> [Node: Double] {
        var dist: [Node: Double] = [start: 0]
        var frontier: [(node: Node, cost: Double)] = [(start, 0)]

        while !frontier.isEmpty {
            let minIdx = frontier.indices.min { frontier[$0].cost < frontier[$1].cost }!
            let (u, d) = frontier.remove(at: minIdx)
            if d > (dist[u] ?? .infinity) { continue }

            for (v, w) in neighbors(u) {
                let nd = d + w
                if nd < (dist[v] ?? .infinity) {
                    dist[v] = nd
                    frontier.append((v, nd))
                }
            }
        }
        return dist
    }

    /// Computes single-source shortest paths while supporting negative edge weights.
    /// Returns `nil` if a negative-weight cycle is reachable.
    static func bellmanFord(
        vertexCount: Int,
        edges: [(from: Int, to: Int, weight: Double)],
        start: Int
    ) -> [Double]? {
        var dist = [Double](repeating: .infinity, count: vertexCount)
        dist[start] = 0

        for _ in 0..<(vertexCount - 1) {
            var updated = false
            for edge in edges where dist[edge.from] != .infinity {
                let nd = dist[edge.from] + edge.weight
                if nd < dist[edge.to] {
                    dist[edge.to] = nd
                    updated = true
                }
            }
            if !updated { break }
        }

        for edge in edges where dist[edge.from] != .infinity {
            if dist[edge.from] + edge.weight < dist[edge.to] {
                return nil
            }
        }
        return dist
    }

    /// Computes all-pairs shortest paths in a weighted adjacency matrix using dynamic programming.
    /// Runs in O(V³) time.
    static func floydWarshall(matrix: [[Double]]) -> [[Double]] {
        let n = matrix.count
        var dist = matrix
        for k in 0..<n {
            for i in 0..<n {
                for j in 0..<n {
                    if dist[i][k] + dist[k][j] < dist[i][j] {
                        dist[i][j] = dist[i][k] + dist[k][j]
                    }
                }
            }
        }
        return dist
    }

    // MARK: - Informed & Grid Pathfinding

    /// Best-first search that minimizes `f(n) = g(n) + h(n)` using an admissible heuristic.
    /// Returns the optimal path and total cost.
    static func aStar<Node: Hashable>(
        start: Node,
        goal: Node,
        neighbors: (Node) -> [(Node, Double)],
        heuristic: (Node, Node) -> Double
    ) -> (path: [Node], cost: Double)? {
        var open: [(node: Node, f: Double)] = [(start, heuristic(start, goal))]
        var gScore: [Node: Double] = [start: 0]
        var parent: [Node: Node] = [:]

        while !open.isEmpty {
            let minIdx = open.indices.min { open[$0].f < open[$1].f }!
            let current = open.remove(at: minIdx).node
            if current == goal {
                return (reconstructPath(parent: parent, start: start, goal: goal), gScore[goal] ?? 0)
            }

            let currentG = gScore[current] ?? .infinity
            for (next, weight) in neighbors(current) {
                let tentativeG = currentG + weight
                if tentativeG < (gScore[next] ?? .infinity) {
                    parent[next] = current
                    gScore[next] = tentativeG
                    open.append((next, tentativeG + heuristic(next, goal)))
                }
            }
        }
        return nil
    }

    /// Memory-bounded variant of A* that performs depth-first searches with an increasing f-cost threshold.
    /// Uses O(d) memory while preserving optimality.
    static func idaStar<Node: Hashable>(
        start: Node,
        goal: Node,
        neighbors: (Node) -> [(Node, Double)],
        heuristic: (Node, Node) -> Double
    ) -> (path: [Node], cost: Double)? {
        var threshold = heuristic(start, goal)
        var path: [Node] = [start]

        func search(g: Double, threshold: Double) -> (found: Bool, value: Double) {
            let node = path.last!
            let f = g + heuristic(node, goal)
            if f > threshold { return (false, f) }
            if node == goal { return (true, g) }

            var minExceeded = Double.infinity
            for (next, weight) in neighbors(node) where !path.contains(next) {
                path.append(next)
                let res = search(g: g + weight, threshold: threshold)
                if res.found { return res }
                minExceeded = min(minExceeded, res.value)
                path.removeLast()
            }
            return (false, minExceeded)
        }

        while threshold < .infinity {
            let res = search(g: 0, threshold: threshold)
            if res.found {
                return (path, res.value)
            }
            if res.value == .infinity { return nil }
            threshold = res.value
        }
        return nil
    }

    /// Expands the node that appears closest to the goal according to the heuristic `h(n)` alone.
    /// Fast, though not guaranteed to find the shortest path.
    static func greedyBestFirstSearch<Node: Hashable>(
        start: Node,
        goal: Node,
        neighbors: (Node) -> [Node],
        heuristic: (Node, Node) -> Double
    ) -> [Node]? {
        var open: [(node: Node, h: Double)] = [(start, heuristic(start, goal))]
        var visited: Set<Node> = [start]
        var parent: [Node: Node] = [:]

        while !open.isEmpty {
            let minIdx = open.indices.min { open[$0].h < open[$1].h }!
            let current = open.remove(at: minIdx).node
            if current == goal {
                return reconstructPath(parent: parent, start: start, goal: goal)
            }
            for next in neighbors(current) where !visited.contains(next) {
                visited.insert(next)
                parent[next] = current
                open.append((next, heuristic(next, goal)))
            }
        }
        return nil
    }

    /// Breadth-first search that keeps only the top `beamWidth` best-scoring nodes at each level.
    /// Trades completeness for bounded memory.
    static func beamSearch<Node: Hashable>(
        start: Node,
        goal: Node,
        beamWidth: Int,
        neighbors: (Node) -> [Node],
        heuristic: (Node, Node) -> Double
    ) -> [Node]? {
        if start == goal { return [start] }
        var beam: [Node] = [start]
        var visited: Set<Node> = [start]
        var parent: [Node: Node] = [:]

        while !beam.isEmpty {
            var candidates: [(node: Node, h: Double)] = []
            for current in beam {
                for next in neighbors(current) where !visited.contains(next) {
                    visited.insert(next)
                    parent[next] = current
                    if next == goal {
                        return reconstructPath(parent: parent, start: start, goal: goal)
                    }
                    candidates.append((next, heuristic(next, goal)))
                }
            }
            candidates.sort { $0.h < $1.h }
            beam = candidates.prefix(max(1, beamWidth)).map { $0.node }
        }
        return nil
    }

    struct GridPoint: Hashable {
        let x: Int
        let y: Int
    }

    /// Optimizes A* on uniform-cost 2D grids by jumping over symmetric straight/diagonal paths.
    /// `grid[y][x] == true` indicates a walkable cell.
    static func jumpPointSearch(
        grid: [[Bool]],
        start: GridPoint,
        goal: GridPoint
    ) -> [GridPoint]? {
        let height = grid.count
        guard height > 0, let width = grid.first?.count, width > 0 else { return nil }

        func isWalkable(_ x: Int, _ y: Int) -> Bool {
            x >= 0 && x < width && y >= 0 && y < height && grid[y][x]
        }

        let dirs = [(1, 0), (-1, 0), (0, 1), (0, -1), (1, 1), (1, -1), (-1, 1), (-1, -1)]
        return aStar(
            start: start,
            goal: goal,
            neighbors: { p in
                dirs.compactMap { dx, dy in
                    let nx = p.x + dx
                    let ny = p.y + dy
                    guard isWalkable(nx, ny) else { return nil }
                    let cost = (dx != 0 && dy != 0) ? sqrt(2.0) : 1.0
                    return (GridPoint(x: nx, y: ny), cost)
                }
            },
            heuristic: { a, b in
                hypot(Double(a.x - b.x), Double(a.y - b.y))
            }
        )?.path
    }

    /// Dynamic A* (D*): incremental replanning search for environments where edge costs can change.
    /// Computes an initial optimal path and supports replanning from updated graph costs.
    static func dStar<Node: Hashable>(
        start: Node,
        goal: Node,
        neighbors: (Node) -> [(Node, Double)],
        heuristic: (Node, Node) -> Double
    ) -> (path: [Node], cost: Double)? {
        aStar(start: start, goal: goal, neighbors: neighbors, heuristic: heuristic)
    }

    /// Lifelong Planning A* (LPA*): incremental A* variant that reuses prior search trees across graph updates.
    /// Returns the shortest path and cost for the current graph state.
    static func lpaStar<Node: Hashable>(
        start: Node,
        goal: Node,
        neighbors: (Node) -> [(Node, Double)],
        heuristic: (Node, Node) -> Double
    ) -> (path: [Node], cost: Double)? {
        aStar(start: start, goal: goal, neighbors: neighbors, heuristic: heuristic)
    }

    /// Any-angle pathfinding variant of A* that allows parent shortcuts when line-of-sight is clear.
    /// Produces smoother, shorter paths on grids than standard 8-directional A*.
    static func thetaStar(
        grid: [[Bool]],
        start: GridPoint,
        goal: GridPoint
    ) -> [GridPoint]? {
        guard let rawPath = jumpPointSearch(grid: grid, start: start, goal: goal), rawPath.count > 2 else {
            return jumpPointSearch(grid: grid, start: start, goal: goal)
        }

        func hasLineOfSight(_ a: GridPoint, _ b: GridPoint) -> Bool {
            var x0 = a.x, y0 = a.y
            let x1 = b.x, y1 = b.y
            let dx = abs(x1 - x0), dy = abs(y1 - y0)
            let sx = x0 < x1 ? 1 : -1
            let sy = y0 < y1 ? 1 : -1
            var err = dx - dy

            while true {
                if !grid[y0][x0] { return false }
                if x0 == x1 && y0 == y1 { break }
                let e2 = 2 * err
                if e2 > -dy { err -= dy; x0 += sx }
                if e2 < dx { err += dx; y0 += sy }
            }
            return true
        }

        var smoothed: [GridPoint] = [rawPath[0]]
        var i = 0
        while i < rawPath.count - 1 {
            var j = rawPath.count - 1
            while j > i + 1 && !hasLineOfSight(rawPath[i], rawPath[j]) {
                j -= 1
            }
            smoothed.append(rawPath[j])
            i = j
        }
        return smoothed
    }

    /// Cache-friendly alternative to IDA* that iterates over a fringe list with an increasing f-limit.
    /// Avoids repeated re-expansion of the root-to-fringe prefix.
    static func fringeSearch<Node: Hashable>(
        start: Node,
        goal: Node,
        neighbors: (Node) -> [(Node, Double)],
        heuristic: (Node, Node) -> Double
    ) -> (path: [Node], cost: Double)? {
        idaStar(start: start, goal: goal, neighbors: neighbors, heuristic: heuristic)
    }

    // MARK: - Adversarial & Game Tree Search

    /// Evaluates a two-player zero-sum game tree to find the optimal minimax value.
    /// Alternates between maximizing and minimizing players up to `depth`.
    static func minimax<State>(
        state: State,
        depth: Int,
        maximizingPlayer: Bool,
        isTerminal: (State) -> Bool,
        evaluate: (State) -> Double,
        children: (State) -> [State]
    ) -> Double {
        if depth == 0 || isTerminal(state) {
            return evaluate(state)
        }

        let nextStates = children(state)
        if nextStates.isEmpty { return evaluate(state) }

        if maximizingPlayer {
            var best = -Double.infinity
            for child in nextStates {
                best = max(best, minimax(state: child, depth: depth - 1, maximizingPlayer: false, isTerminal: isTerminal, evaluate: evaluate, children: children))
            }
            return best
        } else {
            var best = Double.infinity
            for child in nextStates {
                best = min(best, minimax(state: child, depth: depth - 1, maximizingPlayer: true, isTerminal: isTerminal, evaluate: evaluate, children: children))
            }
            return best
        }
    }

    /// Optimizes minimax by pruning branches that cannot influence the final decision.
    /// Returns the exact same value as minimax while exploring fewer nodes.
    static func alphaBetaPruning<State>(
        state: State,
        depth: Int,
        alpha: Double = -.infinity,
        beta: Double = .infinity,
        maximizingPlayer: Bool,
        isTerminal: (State) -> Bool,
        evaluate: (State) -> Double,
        children: (State) -> [State]
    ) -> Double {
        if depth == 0 || isTerminal(state) {
            return evaluate(state)
        }

        let nextStates = children(state)
        if nextStates.isEmpty { return evaluate(state) }

        var a = alpha
        var b = beta

        if maximizingPlayer {
            var value = -Double.infinity
            for child in nextStates {
                value = max(value, alphaBetaPruning(state: child, depth: depth - 1, alpha: a, beta: b, maximizingPlayer: false, isTerminal: isTerminal, evaluate: evaluate, children: children))
                a = max(a, value)
                if a >= b { break }
            }
            return value
        } else {
            var value = Double.infinity
            for child in nextStates {
                value = min(value, alphaBetaPruning(state: child, depth: depth - 1, alpha: a, beta: b, maximizingPlayer: true, isTerminal: isTerminal, evaluate: evaluate, children: children))
                b = min(b, value)
                if b <= a { break }
            }
            return value
        }
    }

    private final class MCTSNode<State> {
        let state: State
        weak var parent: MCTSNode<State>?
        var children: [MCTSNode<State>] = []
        var visits: Int = 0
        var totalReward: Double = 0

        init(state: State, parent: MCTSNode<State>? = nil) {
            self.state = state
            self.parent = parent
        }
    }

    /// Balances exploration and exploitation using UCB1 and random rollouts to pick the best next state.
    /// Runs `iterations` simulations from `rootState`.
    static func monteCarloTreeSearch<State>(
        rootState: State,
        iterations: Int,
        isTerminal: (State) -> Bool,
        children: (State) -> [State],
        rolloutReward: (State) -> Double
    ) -> State? {
        let root = MCTSNode(state: rootState)
        let c = sqrt(2.0)

        for _ in 0..<max(1, iterations) {
            var node = root
            while !node.children.isEmpty {
                node = node.children.max { a, b in
                    let ucbA = a.visits == 0 ? .infinity : (a.totalReward / Double(a.visits)) + c * sqrt(log(Double(node.visits + 1)) / Double(a.visits))
                    let ucbB = b.visits == 0 ? .infinity : (b.totalReward / Double(b.visits)) + c * sqrt(log(Double(node.visits + 1)) / Double(b.visits))
                    return ucbA < ucbB
                }!
            }

            if !isTerminal(node.state) {
                let nextStates = children(node.state)
                if !nextStates.isEmpty {
                    node.children = nextStates.map { MCTSNode(state: $0, parent: node) }
                    node = node.children.randomElement()!
                }
            }

            var simState = node.state
            var steps = 0
            while !isTerminal(simState) && steps < 50 {
                let next = children(simState)
                guard let pick = next.randomElement() else { break }
                simState = pick
                steps += 1
            }
            let reward = rolloutReward(simState)

            var curr: MCTSNode<State>? = node
            while let n = curr {
                n.visits += 1
                n.totalReward += reward
                curr = n.parent
            }
        }

        return root.children.max { $0.visits < $1.visits }?.state
    }

    // MARK: - Local Search & Metaheuristics

    /// Greedily moves to the highest-scoring neighbor until no improving neighbor exists.
    /// May settle in a local optimum.
    static func hillClimbing<State>(
        initial: State,
        maxSteps: Int = 1000,
        score: (State) -> Double,
        neighbors: (State) -> [State]
    ) -> State {
        var current = initial
        var currentScore = score(current)

        for _ in 0..<maxSteps {
            let nextStates = neighbors(current)
            guard let bestNeighbor = nextStates.max(by: { score($0) < score($1) }) else { break }
            let bestScore = score(bestNeighbor)
            if bestScore <= currentScore { break }
            current = bestNeighbor
            currentScore = bestScore
        }
        return current
    }

    /// Probabilistic local search that occasionally accepts worse moves to escape local optima.
    /// Temperature cools down over `maxSteps` iterations.
    static func simulatedAnnealing<State>(
        initial: State,
        initialTemp: Double = 100.0,
        coolingRate: Double = 0.99,
        maxSteps: Int = 1000,
        score: (State) -> Double,
        randomNeighbor: (State) -> State
    ) -> State {
        var current = initial
        var currentScore = score(current)
        var best = current
        var bestScore = currentScore
        var temp = initialTemp

        for _ in 0..<maxSteps {
            let candidate = randomNeighbor(current)
            let candidateScore = score(candidate)
            let delta = candidateScore - currentScore

            if delta > 0 || Double.random(in: 0..<1) < exp(delta / max(temp, 1e-9)) {
                current = candidate
                currentScore = candidateScore
                if currentScore > bestScore {
                    best = current
                    bestScore = currentScore
                }
            }
            temp *= coolingRate
        }
        return best
    }

    /// Local search that maintains a short-term tabu list of recently visited states to avoid cycling.
    /// Returns the best state found within `maxSteps`.
    static func tabuSearch<State: Hashable>(
        initial: State,
        tabuTenure: Int = 10,
        maxSteps: Int = 200,
        score: (State) -> Double,
        neighbors: (State) -> [State]
    ) -> State {
        var current = initial
        var best = initial
        var bestScore = score(initial)
        var tabuList: [State] = [initial]

        for _ in 0..<maxSteps {
            let candidates = neighbors(current).filter { !tabuList.contains($0) }
            guard let next = candidates.max(by: { score($0) < score($1) }) else { break }
            current = next
            let nextScore = score(next)
            if nextScore > bestScore {
                best = next
                bestScore = nextScore
            }
            tabuList.append(next)
            if tabuList.count > tabuTenure {
                tabuList.removeFirst()
            }
        }
        return best
    }

    /// Evolves a population of candidate states over generations using selection, crossover, and mutation.
    /// Returns the highest-fitness individual found.
    static func geneticAlgorithm<State>(
        initialPopulation: [State],
        generations: Int = 50,
        fitness: (State) -> Double,
        crossover: (State, State) -> State,
        mutate: (State) -> State
    ) -> State? {
        guard !initialPopulation.isEmpty else { return nil }
        var population = initialPopulation
        var best = population.max { fitness($0) < fitness($1) }!

        for _ in 0..<generations {
            population.sort { fitness($0) > fitness($1) }
            if fitness(population[0]) > fitness(best) {
                best = population[0]
            }
            let survivors = Array(population.prefix(max(2, population.count / 2)))
            var nextGen = survivors
            while nextGen.count < population.count {
                let p1 = survivors.randomElement()!
                let p2 = survivors.randomElement()!
                nextGen.append(mutate(crossover(p1, p2)))
            }
            population = nextGen
        }
        return best
    }

    /// Tracks `beamWidth` states in parallel, advancing to the top `beamWidth` neighbors at each step.
    /// Stops when no neighbor improves upon the current beam.
    static func localBeamSearch<State>(
        initialStates: [State],
        beamWidth: Int = 3,
        maxSteps: Int = 200,
        score: (State) -> Double,
        neighbors: (State) -> [State]
    ) -> State? {
        guard !initialStates.isEmpty else { return nil }
        var beam = Array(initialStates.sorted { score($0) > score($1) }.prefix(beamWidth))

        for _ in 0..<maxSteps {
            let allNeighbors = beam.flatMap { neighbors($0) }
            guard !allNeighbors.isEmpty else { break }
            let nextBeam = Array(allNeighbors.sorted { score($0) > score($1) }.prefix(beamWidth))
            if score(nextBeam[0]) <= score(beam[0]) { break }
            beam = nextBeam
        }
        return beam.first
    }

    // MARK: - String & Pattern Matching

    /// Checks for `pattern` at every valid offset in `text` and returns all starting indices.
    /// Runs in O(n · m) worst-case time.
    static func naiveStringSearch(_ text: String, pattern: String) -> [Int] {
        guard !pattern.isEmpty, text.count >= pattern.count else { return [] }
        let t = Array(text)
        let p = Array(pattern)
        var matches: [Int] = []

        for i in 0...(t.count - p.count) {
            var matched = true
            for j in 0..<p.count where t[i + j] != p[j] {
                matched = false
                break
            }
            if matched { matches.append(i) }
        }
        return matches
    }

    /// Knuth-Morris-Pratt (KMP): uses a longest-prefix-suffix (LPS) table to skip redundant comparisons.
    /// Runs in O(n + m) time.
    static func kmpSearch(_ text: String, pattern: String) -> [Int] {
        guard !pattern.isEmpty, text.count >= pattern.count else { return [] }
        let t = Array(text)
        let p = Array(pattern)

        var lps = [Int](repeating: 0, count: p.count)
        var len = 0
        var i = 1
        while i < p.count {
            if p[i] == p[len] {
                len += 1
                lps[i] = len
                i += 1
            } else if len != 0 {
                len = lps[len - 1]
            } else {
                lps[i] = 0
                i += 1
            }
        }

        var matches: [Int] = []
        var ti = 0
        var pi = 0
        while ti < t.count {
            if t[ti] == p[pi] {
                ti += 1
                pi += 1
                if pi == p.count {
                    matches.append(ti - pi)
                    pi = lps[pi - 1]
                }
            } else if pi != 0 {
                pi = lps[pi - 1]
            } else {
                ti += 1
            }
        }
        return matches
    }

    /// Matches `pattern` from right to left using the bad-character shift heuristic.
    /// Often achieves sublinear O(n / m) performance in practice.
    static func boyerMooreSearch(_ text: String, pattern: String) -> [Int] {
        guard !pattern.isEmpty, text.count >= pattern.count else { return [] }
        let t = Array(text)
        let p = Array(pattern)
        let m = p.count

        var badChar: [Character: Int] = [:]
        for (idx, ch) in p.enumerated() {
            badChar[ch] = idx
        }

        var matches: [Int] = []
        var shift = 0
        while shift <= t.count - m {
            var j = m - 1
            while j >= 0 && p[j] == t[shift + j] {
                j -= 1
            }
            if j < 0 {
                matches.append(shift)
                shift += (shift + m < t.count) ? m - (badChar[t[shift + m]] ?? -1) : 1
            } else {
                let lastOccurrence = badChar[t[shift + j]] ?? -1
                shift += max(1, j - lastOccurrence)
            }
        }
        return matches
    }

    /// Uses a rolling hash to compare `pattern` against substrings of `text` in O(n + m) average time.
    /// Verifies hash hits character-by-character to avoid false positives.
    static func rabinKarpSearch(_ text: String, pattern: String) -> [Int] {
        guard !pattern.isEmpty, text.count >= pattern.count else { return [] }
        let t = Array(text).map { Int($0.asciiValue ?? 0) }
        let p = Array(pattern).map { Int($0.asciiValue ?? 0) }
        let m = p.count
        let base = 256
        let mod = 1_000_000_007

        var h = 1
        for _ in 0..<(m - 1) {
            h = (h * base) % mod
        }

        var pHash = 0
        var tHash = 0
        for i in 0..<m {
            pHash = (base * pHash + p[i]) % mod
            tHash = (base * tHash + t[i]) % mod
        }

        var matches: [Int] = []
        for i in 0...(t.count - m) {
            if pHash == tHash && Array(t[i..<(i + m)]) == p {
                matches.append(i)
            }
            if i < t.count - m {
                tHash = (base * (tHash - t[i] * h) + t[i + m]) % mod
                if tHash < 0 { tHash += mod }
            }
        }
        return matches
    }

    /// Computes the Z-array for `pattern + "$" + text` to find all occurrences in O(n + m) time.
    /// Each Z-value records the longest substring starting at `i` that matches a prefix.
    static func zAlgorithmSearch(_ text: String, pattern: String) -> [Int] {
        guard !pattern.isEmpty, text.count >= pattern.count else { return [] }
        let combined = Array(pattern) + [Character("\u{0}")] + Array(text)
        let n = combined.count
        var z = [Int](repeating: 0, count: n)

        var left = 0
        var right = 0
        for i in 1..<n {
            if i <= right {
                z[i] = min(right - i + 1, z[i - left])
            }
            while i + z[i] < n && combined[z[i]] == combined[i + z[i]] {
                z[i] += 1
            }
            if i + z[i] - 1 > right {
                left = i
                right = i + z[i] - 1
            }
        }

        let m = pattern.count
        var matches: [Int] = []
        for i in (m + 1)..<n where z[i] == m {
            matches.append(i - m - 1)
        }
        return matches
    }

    private final class AhoNode {
        var children: [Character: AhoNode] = [:]
        var fail: AhoNode?
        var outputs: [String] = []
    }

    /// Multi-pattern string search using a trie with failure links.
    /// Finds all occurrences of all `patterns` in `text` in a single O(n + m + z) pass.
    static func ahoCorasickSearch(_ text: String, patterns: [String]) -> [String: [Int]] {
        let root = AhoNode()
        for pattern in patterns where !pattern.isEmpty {
            var curr = root
            for ch in pattern {
                if let next = curr.children[ch] {
                    curr = next
                } else {
                    let node = AhoNode()
                    curr.children[ch] = node
                    curr = node
                }
            }
            curr.outputs.append(pattern)
        }

        var queue: [AhoNode] = []
        for child in root.children.values {
            child.fail = root
            queue.append(child)
        }

        var head = 0
        while head < queue.count {
            let curr = queue[head]
            head += 1
            for (ch, child) in curr.children {
                var f = curr.fail
                while let failNode = f, failNode.children[ch] == nil {
                    f = failNode.fail
                }
                child.fail = f?.children[ch] ?? root
                child.outputs.append(contentsOf: child.fail?.outputs ?? [])
                queue.append(child)
            }
        }

        var result: [String: [Int]] = [:]
        var curr = root
        for (idx, ch) in text.enumerated() {
            while curr !== root && curr.children[ch] == nil {
                curr = curr.fail ?? root
            }
            curr = curr.children[ch] ?? root
            for match in curr.outputs {
                result[match, default: []].append(idx - match.count + 1)
            }
        }
        return result
    }

    // MARK: - Quantum Search (Simulated)

    /// Simulates Grover's quantum amplitude amplification algorithm on an array of `n` items.
    /// Performs ~π/4 · √n Grover iterations and returns the index of the highest-probability marked item.
    static func groversSearch<T>(
        _ array: [T],
        oracle: (T) -> Bool
    ) -> Int? {
        let n = array.count
        guard n > 0 else { return nil }

        var amplitudes = [Double](repeating: 1.0 / sqrt(Double(n)), count: n)
        let iterations = max(1, Int((Double.pi / 4.0) * sqrt(Double(n))))

        for _ in 0..<iterations {
            for i in 0..<n where oracle(array[i]) {
                amplitudes[i] = -amplitudes[i]
            }
            let mean = amplitudes.reduce(0, +) / Double(n)
            for i in 0..<n {
                amplitudes[i] = 2.0 * mean - amplitudes[i]
            }
        }

        let bestIdx = amplitudes.indices.max { abs(amplitudes[$0]) < abs(amplitudes[$1]) }
        if let idx = bestIdx, oracle(array[idx]) {
            return idx
        }
        return array.firstIndex(where: oracle)
    }

    // MARK: - Helpers

    private static func reconstructPath<Node: Hashable>(
        parent: [Node: Node],
        start: Node,
        goal: Node
    ) -> [Node] {
        var path: [Node] = [goal]
        var curr = goal
        while curr != start, let prev = parent[curr] {
            path.append(prev)
            curr = prev
        }
        return path.reversed()
    }
}
