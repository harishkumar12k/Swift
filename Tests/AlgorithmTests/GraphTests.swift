import XCTest
@testable import Algorithm

final class GraphTests: XCTestCase {
    func testTraversalConnectivityCycleAndBipartite() {
        var graph = Graph<String>()
        graph.addEdge(from: "A", to: "B")
        graph.addEdge(from: "B", to: "C")
        graph.addEdge(from: "C", to: "D")
        graph.addVertex("E")

        XCTAssertEqual(graph.breadthFirstTraversal(from: "A"), ["A", "B", "C", "D"])
        XCTAssertEqual(graph.depthFirstTraversal(from: "A"), ["A", "B", "C", "D"])
        XCTAssertEqual(graph.weaklyConnectedComponents().count, 2)
        XCTAssertFalse(graph.hasCycle())
        XCTAssertTrue(graph.isBipartite())

        graph.addEdge(from: "C", to: "A")
        XCTAssertTrue(graph.hasCycle())
        XCTAssertFalse(graph.isBipartite())
    }

    func testDirectedGraphAlgorithms() {
        var graph = Graph<String>(directed: true)
        for edge in [("A", "C"), ("B", "C"), ("C", "D"), ("E", "F")] {
            graph.addEdge(from: edge.0, to: edge.1)
        }

        let topo = graph.topologicalSort()!
        XCTAssertEqual(Set(topo), Set(["A", "B", "C", "D", "E", "F"]))
        XCTAssertLessThan(topo.firstIndex(of: "A")!, topo.firstIndex(of: "C")!)
        XCTAssertLessThan(topo.firstIndex(of: "B")!, topo.firstIndex(of: "C")!)
        XCTAssertLessThan(topo.firstIndex(of: "C")!, topo.firstIndex(of: "D")!)
        XCTAssertFalse(graph.breadthFirstTraversal(from: "A").isEmpty)

        var cyclic = Graph<String>(directed: true)
        cyclic.addEdge(from: "A", to: "B")
        cyclic.addEdge(from: "B", to: "A")
        XCTAssertTrue(cyclic.hasCycle())
        XCTAssertNil(cyclic.topologicalSort())
    }

    func testSCCBridgesAndArticulationPoints() {
        var directed = Graph<Int>(directed: true)
        directed.addEdge(from: 1, to: 2)
        directed.addEdge(from: 2, to: 1)
        directed.addEdge(from: 2, to: 3)
        let components = directed.stronglyConnectedComponents()
        XCTAssertTrue(components.contains([1, 2]) || components.contains([2, 1]))

        var undirected = Graph<Int>()
        undirected.addEdge(from: 1, to: 2)
        undirected.addEdge(from: 1, to: 3)
        undirected.addEdge(from: 2, to: 4)
        XCTAssertEqual(Set(undirected.bridges().map { Set([$0.source, $0.destination]) }), Set([
            Set([1, 3]),
            Set([2, 4])
        ]))
        XCTAssertEqual(undirected.articulationPoints(), [1, 2])
    }

    func testShortestPathAlgorithms() {
        var graph = Graph<String>()
        graph.addEdge(from: "A", to: "B", weight: 4)
        graph.addEdge(from: "A", to: "C", weight: 1)
        graph.addEdge(from: "C", to: "B", weight: 2)
        XCTAssertEqual(graph.dijkstra(from: "A")!["B"], 3)

        var negative = Graph<String>(directed: true)
        negative.addEdge(from: "A", to: "B", weight: -1)
        negative.addEdge(from: "B", to: "C", weight: -2)
        XCTAssertEqual(negative.bellmanFord(from: "A")!["C"], -3)
        XCTAssertEqual(negative.floydWarshall()!["A"]["C"], -3)

        var negativeCycle = Graph<String>(directed: true)
        negativeCycle.addEdge(from: "A", to: "B", weight: 1)
        negativeCycle.addEdge(from: "B", to: "C", weight: -2)
        negativeCycle.addEdge(from: "C", to: "B", weight: 1)
        XCTAssertNil(negativeCycle.bellmanFord(from: "A"))
        XCTAssertNil(negativeCycle.floydWarshall())
    }

    func testMinimumSpanningForests() {
        var graph = Graph<String>()
        graph.addEdge(from: "A", to: "B", weight: 1)
        graph.addEdge(from: "A", to: "C", weight: 4)
        graph.addEdge(from: "B", to: "C", weight: 2)
        graph.addVertex("D")

        let kruskal = graph.minimumSpanningForestKruskal()
        let prim = graph.minimumSpanningForestPrim()
        XCTAssertEqual(kruskal.totalWeight, 3)
        XCTAssertEqual(prim.totalWeight, 3)
        XCTAssertEqual(kruskal.edges.count, 2)
        XCTAssertEqual(prim.edges.count, 2)

        var directed = Graph<String>(directed: true)
        directed.addEdge(from: "A", to: "B")
        XCTAssertTrue(directed.minimumSpanningForestKruskal().edges.isEmpty)
        XCTAssertTrue(directed.minimumSpanningForestPrim().edges.isEmpty)
    }
}
