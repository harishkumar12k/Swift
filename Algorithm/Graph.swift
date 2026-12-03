import Foundation

/// A weighted graph and a collection of common graph algorithms.
/// - SeeAlso: [GraphAlgorithms.md](Docs/GraphAlgorithms.md) for complexity and behavior details.
struct Graph<Node: Hashable> {
    /// An edge stored in the graph's adjacency list.
    struct Edge {
        let destination: Node
        let weight: Double
    }

    /// An edge in a minimum spanning forest.
    struct WeightedEdge {
        let source: Node
        let destination: Node
        let weight: Double
    }

    /// The edges and total weight of a minimum spanning forest.
    struct SpanningForest {
        let edges: [WeightedEdge]
        let totalWeight: Double
    }

    let isDirected: Bool
    private(set) var vertices: [Node] = []
    private var vertexSet: Set<Node> = []
    private var adjacency: [Node: [Edge]] = [:]

    init(directed: Bool = false) {
        isDirected = directed
    }

    /// Adds a vertex if it is not already present.
    mutating func addVertex(_ vertex: Node) {
        guard vertexSet.insert(vertex).inserted else { return }
        vertices.append(vertex)
        adjacency[vertex] = []
    }

    /// Adds or updates an edge, creating either endpoint if needed.
    /// In an undirected graph, the edge is stored in both adjacency lists.
    mutating func addEdge(from source: Node, to destination: Node, weight: Double = 1) {
        addVertex(source)
        addVertex(destination)
        setNeighbor(destination, weight: weight, for: source)
        if !isDirected && source != destination {
            setNeighbor(source, weight: weight, for: destination)
        }
    }

    /// Returns neighbors in edge-insertion order, or an empty array for an unknown vertex.
    func neighbors(of vertex: Node) -> [Edge] {
        adjacency[vertex] ?? []
    }

    private mutating func setNeighbor(_ destination: Node, weight: Double, for source: Node) {
        guard var edges = adjacency[source] else { return }
        if let index = edges.firstIndex(where: { $0.destination == destination }) {
            edges[index] = Edge(destination: destination, weight: weight)
        } else {
            edges.append(Edge(destination: destination, weight: weight))
        }
        adjacency[source] = edges
    }

    private var arcs: [WeightedEdge] {
        vertices.flatMap { source in
            (adjacency[source] ?? []).map {
                WeightedEdge(source: source, destination: $0.destination, weight: $0.weight)
            }
        }
    }

    private var undirectedEdges: [WeightedEdge] {
        let vertexIndex = Dictionary(uniqueKeysWithValues: vertices.enumerated().map { ($0.element, $0.offset) })
        return arcs.filter { edge in
            isDirected || vertexIndex[edge.source, default: 0] <= vertexIndex[edge.destination, default: 0]
        }
    }

    // MARK: - Traversal

    /// Visits every vertex reachable from `start` in breadth-first order.
    func breadthFirstTraversal(from start: Node) -> [Node] {
        guard vertexSet.contains(start) else { return [] }
        var result: [Node] = []
        var queue = [start]
        var visited: Set<Node> = [start]
        var head = 0

        while head < queue.count {
            let current = queue[head]
            head += 1
            result.append(current)
            for edge in adjacency[current] ?? [] where visited.insert(edge.destination).inserted {
                queue.append(edge.destination)
            }
        }
        return result
    }

    /// Visits every vertex reachable from `start` in depth-first order.
    func depthFirstTraversal(from start: Node) -> [Node] {
        guard vertexSet.contains(start) else { return [] }
        var result: [Node] = []
        var stack = [start]
        var visited: Set<Node> = []

        while let current = stack.popLast() {
            guard visited.insert(current).inserted else { continue }
            result.append(current)
            for edge in (adjacency[current] ?? []).reversed() where !visited.contains(edge.destination) {
                stack.append(edge.destination)
            }
        }
        return result
    }

    // MARK: - Connectivity and Structure

    /// Returns weakly connected components by treating all edges as undirected.
    func weaklyConnectedComponents() -> [[Node]] {
        var undirectedNeighbors: [Node: [Node]] = Dictionary(
            uniqueKeysWithValues: vertices.map { ($0, []) }
        )
        for edge in arcs {
            undirectedNeighbors[edge.source, default: []].append(edge.destination)
            if edge.source != edge.destination {
                undirectedNeighbors[edge.destination, default: []].append(edge.source)
            }
        }

        var visited: Set<Node> = []
        var components: [[Node]] = []
        for vertex in vertices where !visited.contains(vertex) {
            var component: [Node] = []
            var queue = [vertex]
            visited.insert(vertex)
            var head = 0
            while head < queue.count {
                let current = queue[head]
                head += 1
                component.append(current)
                for neighbor in undirectedNeighbors[current] ?? [] where visited.insert(neighbor).inserted {
                    queue.append(neighbor)
                }
            }
            components.append(component)
        }
        return components
    }

    /// Reports whether the graph contains a cycle.
    func hasCycle() -> Bool {
        var visited: Set<Node> = []

        if isDirected {
            var active: Set<Node> = []
            func visit(_ vertex: Node) -> Bool {
                visited.insert(vertex)
                active.insert(vertex)
                for edge in adjacency[vertex] ?? [] {
                    if active.contains(edge.destination) { return true }
                    if !visited.contains(edge.destination) && visit(edge.destination) { return true }
                }
                active.remove(vertex)
                return false
            }
            for vertex in vertices where !visited.contains(vertex) {
                if visit(vertex) { return true }
            }
            return false
        }

        func visit(_ vertex: Node, parent: Node?) -> Bool {
            visited.insert(vertex)
            for edge in adjacency[vertex] ?? [] {
                if !visited.contains(edge.destination) {
                    if visit(edge.destination, parent: vertex) { return true }
                } else if edge.destination != parent {
                    return true
                }
            }
            return false
        }
        for vertex in vertices where !visited.contains(vertex) {
            if visit(vertex, parent: nil) { return true }
        }
        return false
    }

    /// Checks whether the graph can be colored with two colors, treating edges as undirected.
    func isBipartite() -> Bool {
        var neighbors: [Node: [Node]] = Dictionary(uniqueKeysWithValues: vertices.map { ($0, []) })
        for edge in arcs {
            neighbors[edge.source, default: []].append(edge.destination)
            if edge.source != edge.destination {
                neighbors[edge.destination, default: []].append(edge.source)
            }
        }

        var colors: [Node: Bool] = [:]
        for start in vertices where colors[start] == nil {
            colors[start] = false
            var queue = [start]
            var head = 0
            while head < queue.count {
                let current = queue[head]
                head += 1
                for neighbor in neighbors[current] ?? [] {
                    guard let color = colors[neighbor] else {
                        colors[neighbor] = !colors[current]!
                        queue.append(neighbor)
                        continue
                    }
                    if color == colors[current] { return false }
                }
            }
        }
        return true
    }

    /// Returns a topological ordering, or `nil` if the graph is undirected or contains a cycle.
    func topologicalSort() -> [Node]? {
        guard isDirected else { return nil }
        var indegree: [Node: Int] = Dictionary(uniqueKeysWithValues: vertices.map { ($0, 0) })
        for edge in arcs {
            indegree[edge.destination, default: 0] += 1
        }

        var queue = vertices.filter { indegree[$0] == 0 }
        var head = 0
        var result: [Node] = []
        while head < queue.count {
            let current = queue[head]
            head += 1
            result.append(current)
            for edge in adjacency[current] ?? [] {
                indegree[edge.destination, default: 0] -= 1
                if indegree[edge.destination] == 0 {
                    queue.append(edge.destination)
                }
            }
        }
        return result.count == vertices.count ? result : nil
    }

    /// Returns strongly connected components using Kosaraju's two-pass algorithm.
    /// Returns an empty array for an undirected graph.
    func stronglyConnectedComponents() -> [[Node]] {
        guard isDirected else { return [] }
        var visited: Set<Node> = []
        var order: [Node] = []

        func collectFinishOrder(_ vertex: Node) {
            visited.insert(vertex)
            for edge in adjacency[vertex] ?? [] where !visited.contains(edge.destination) {
                collectFinishOrder(edge.destination)
            }
            order.append(vertex)
        }
        for vertex in vertices where !visited.contains(vertex) {
            collectFinishOrder(vertex)
        }

        var reversed: [Node: [Node]] = Dictionary(uniqueKeysWithValues: vertices.map { ($0, []) })
        for edge in arcs {
            reversed[edge.destination, default: []].append(edge.source)
        }

        visited.removeAll()
        var components: [[Node]] = []
        func collectComponent(_ vertex: Node, into component: inout [Node]) {
            visited.insert(vertex)
            component.append(vertex)
            for neighbor in reversed[vertex] ?? [] where !visited.contains(neighbor) {
                collectComponent(neighbor, into: &component)
            }
        }
        for vertex in order.reversed() where !visited.contains(vertex) {
            var component: [Node] = []
            collectComponent(vertex, into: &component)
            components.append(component)
        }
        return components
    }

    /// Returns the bridge edges of an undirected graph.
    func bridges() -> [WeightedEdge] {
        guard !isDirected else { return [] }
        var discovery: [Node: Int] = [:]
        var low: [Node: Int] = [:]
        var time = 0
        var result: [WeightedEdge] = []

        func visit(_ vertex: Node, parent: Node?) {
            discovery[vertex] = time
            low[vertex] = time
            time += 1
            for edge in adjacency[vertex] ?? [] {
                let next = edge.destination
                if discovery[next] == nil {
                    visit(next, parent: vertex)
                    low[vertex] = min(low[vertex]!, low[next]!)
                    if low[next]! > discovery[vertex]! {
                        result.append(WeightedEdge(source: vertex, destination: next, weight: edge.weight))
                    }
                } else if next != parent {
                    low[vertex] = min(low[vertex]!, discovery[next]!)
                }
            }
        }
        for vertex in vertices where discovery[vertex] == nil {
            visit(vertex, parent: nil)
        }
        return result
    }

    /// Returns articulation points of an undirected graph in vertex-insertion order.
    func articulationPoints() -> [Node] {
        guard !isDirected else { return [] }
        var discovery: [Node: Int] = [:]
        var low: [Node: Int] = [:]
        var parent: [Node: Node] = [:]
        var points: Set<Node> = []
        var time = 0

        func visit(_ vertex: Node) {
            discovery[vertex] = time
            low[vertex] = time
            time += 1
            var childCount = 0

            for edge in adjacency[vertex] ?? [] {
                let next = edge.destination
                if discovery[next] == nil {
                    parent[next] = vertex
                    childCount += 1
                    visit(next)
                    low[vertex] = min(low[vertex]!, low[next]!)

                    if parent[vertex] != nil && low[next]! >= discovery[vertex]! {
                        points.insert(vertex)
                    }
                } else if next != parent[vertex] {
                    low[vertex] = min(low[vertex]!, discovery[next]!)
                }
            }
            if parent[vertex] == nil && childCount > 1 {
                points.insert(vertex)
            }
        }

        for vertex in vertices where discovery[vertex] == nil {
            visit(vertex)
        }
        return vertices.filter { points.contains($0) }
    }

    // MARK: - Shortest Paths

    /// Computes shortest distances from `source` using non-negative edge weights.
    /// Returns `nil` if the source is missing or any graph edge has a negative weight.
    func dijkstra(from source: Node) -> [Node: Double]? {
        guard vertexSet.contains(source), arcs.allSatisfy({ $0.weight >= 0 }) else { return nil }
        var distances: [Node: Double] = [source: 0]
        var settled: Set<Node> = []

        while settled.count < vertices.count {
            guard let current = vertices
                .filter({ !settled.contains($0) && distances[$0] != nil })
                .min(by: { distances[$0]! < distances[$1]! }) else {
                break
            }
            let currentDistance = distances[current]!
            settled.insert(current)
            for edge in adjacency[current] ?? [] where !settled.contains(edge.destination) {
                let candidate = currentDistance + edge.weight
                if candidate < distances[edge.destination, default: .infinity] {
                    distances[edge.destination] = candidate
                }
            }
        }
        return distances
    }

    /// Computes shortest distances from `source`, supporting negative weights.
    /// Returns `nil` if the source is missing or a reachable negative-weight cycle exists.
    func bellmanFord(from source: Node) -> [Node: Double]? {
        guard vertexSet.contains(source) else { return nil }
        var distances: [Node: Double] = [source: 0]

        if vertices.count > 1 {
            for _ in 1..<vertices.count {
                var updated = false
                for edge in arcs {
                    guard let distance = distances[edge.source] else { continue }
                    let candidate = distance + edge.weight
                    if candidate < distances[edge.destination, default: .infinity] {
                        distances[edge.destination] = candidate
                        updated = true
                    }
                }
                if !updated { break }
            }
        }

        for edge in arcs {
            if let distance = distances[edge.source],
               distance + edge.weight < distances[edge.destination, default: .infinity] {
                return nil
            }
        }
        return distances
    }

    /// Computes shortest distances between every pair of vertices.
    /// Returns `nil` if the graph contains a negative-weight cycle.
    func floydWarshall() -> [Node: [Node: Double]]? {
        var distances: [Node: [Node: Double]] = [:]
        for vertex in vertices {
            var row = Dictionary(uniqueKeysWithValues: vertices.map { ($0, Double.infinity) })
            row[vertex] = 0
            distances[vertex] = row
        }
        for edge in arcs where edge.weight < distances[edge.source]![edge.destination]! {
            distances[edge.source]![edge.destination] = edge.weight
        }

        for intermediate in vertices {
            for source in vertices {
                let firstLeg = distances[source]![intermediate]!
                guard firstLeg.isFinite else { continue }
                for destination in vertices {
                    let secondLeg = distances[intermediate]![destination]!
                    guard secondLeg.isFinite else { continue }
                    let candidate = firstLeg + secondLeg
                    if candidate < distances[source]![destination]! {
                        distances[source]![destination] = candidate
                    }
                }
            }
        }
        if vertices.contains(where: { distances[$0]![$0]! < 0 }) {
            return nil
        }
        return distances
    }

    // MARK: - Minimum Spanning Forests

    /// Computes a minimum spanning forest with Kruskal's algorithm.
    /// For directed graphs, returns an empty forest.
    func minimumSpanningForestKruskal() -> SpanningForest {
        guard !isDirected else { return SpanningForest(edges: [], totalWeight: 0) }
        let disjointSet = DisjointSet(vertices)
        var result: [WeightedEdge] = []
        var totalWeight = 0.0
        for edge in undirectedEdges.sorted(by: { $0.weight < $1.weight }) {
            if disjointSet.union(edge.source, edge.destination) {
                result.append(edge)
                totalWeight += edge.weight
            }
        }
        return SpanningForest(edges: result, totalWeight: totalWeight)
    }

    /// Computes a minimum spanning forest with Prim's algorithm.
    /// For directed graphs, returns an empty forest.
    func minimumSpanningForestPrim() -> SpanningForest {
        guard !isDirected else { return SpanningForest(edges: [], totalWeight: 0) }
        var visited: Set<Node> = []
        var result: [WeightedEdge] = []
        var totalWeight = 0.0

        for start in vertices where !visited.contains(start) {
            visited.insert(start)
            var bestEdge: [Node: WeightedEdge] = [:]

            func considerEdges(from vertex: Node) {
                for edge in adjacency[vertex] ?? [] where !visited.contains(edge.destination) {
                    if edge.weight < (bestEdge[edge.destination]?.weight ?? .infinity) {
                        bestEdge[edge.destination] = WeightedEdge(
                            source: vertex,
                            destination: edge.destination,
                            weight: edge.weight
                        )
                    }
                }
            }

            considerEdges(from: start)
            while let next = vertices
                .filter({ !visited.contains($0) && bestEdge[$0] != nil })
                .min(by: { bestEdge[$0]!.weight < bestEdge[$1]!.weight }),
                  let edge = bestEdge.removeValue(forKey: next) {
                visited.insert(next)
                result.append(edge)
                totalWeight += edge.weight
                considerEdges(from: next)
            }
        }
        return SpanningForest(edges: result, totalWeight: totalWeight)
    }
}

private final class DisjointSet<Element: Hashable> {
    private var parent: [Element: Element]
    private var rank: [Element: Int]

    init(_ elements: [Element]) {
        parent = Dictionary(uniqueKeysWithValues: elements.map { ($0, $0) })
        rank = Dictionary(uniqueKeysWithValues: elements.map { ($0, 0) })
    }

    func union(_ first: Element, _ second: Element) -> Bool {
        let firstRoot = find(first)
        let secondRoot = find(second)
        guard firstRoot != secondRoot else { return false }

        if rank[firstRoot, default: 0] < rank[secondRoot, default: 0] {
            parent[firstRoot] = secondRoot
        } else if rank[firstRoot, default: 0] > rank[secondRoot, default: 0] {
            parent[secondRoot] = firstRoot
        } else {
            parent[secondRoot] = firstRoot
            rank[firstRoot, default: 0] += 1
        }
        return true
    }

    private func find(_ element: Element) -> Element {
        guard let ancestor = parent[element] else { return element }
        if ancestor == element { return element }
        let root = find(ancestor)
        parent[element] = root
        return root
    }
}
