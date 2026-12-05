import XCTest
@testable import Algorithm

final class SearchTests: XCTestCase {
    func testArraySearchAlgorithms() {
        let sorted = [1, 3, 5, 7, 9]
        XCTAssertEqual(Search.linearSearch([3, 1, 3], target: 3), 0)
        XCTAssertEqual(Search.sentinelLinearSearch([3, 1, 3], target: 3), 0)
        XCTAssertEqual(Search.binarySearch(sorted, target: 7), 3)
        XCTAssertEqual(Search.metaBinarySearch(sorted, target: 7), 3)
        XCTAssertEqual(Search.ternarySearch(sorted, target: 7), 3)
        XCTAssertEqual(Search.jumpSearch(sorted, target: 7), 3)
        XCTAssertEqual(Search.interpolationSearch([10, 20, 30, 40, 50], target: 40), 3)
        XCTAssertEqual(Search.exponentialSearch(sorted, target: 9), 4)
        XCTAssertEqual(Search.fibonacciSearch(sorted, target: 5), 2)
        XCTAssertEqual(Search.ubiquitousBinarySearch(sorted, target: 7), 3)
        XCTAssertEqual(Search.hashTableSearch(["a", "b", "c"], target: "b"), 1)
        XCTAssertEqual(Search.sublistSearch([1, 2, 3, 4], sublist: [2, 3]), 1)

        XCTAssertNil(Search.binarySearch(sorted, target: 4))
        XCTAssertNil(Search.jumpSearch([], target: 1))
    }

    func testGraphAndShortestPathSearches() {
        let graph: [Int: [Int]] = [
            1: [2, 3], 2: [1, 4], 3: [1, 4], 4: [2, 3]
        ]
        XCTAssertEqual(Search.breadthFirstSearch(start: 1, goal: 4) { graph[$0] ?? [] }, [1, 2, 4])
        XCTAssertEqual(Search.depthFirstSearch(start: 1, goal: 4) { graph[$0] ?? [] }, [1, 2, 4])
        XCTAssertEqual(Search.iterativeDeepeningDFS(start: 1, goal: 4, maxDepth: 3) { graph[$0] ?? [] }, [1, 2, 4])
        XCTAssertEqual(Search.bidirectionalSearch(start: 1, goal: 4) { graph[$0] ?? [] }, [1, 2, 4])

        let weighted: [Int: [(Int, Double)]] = [
            1: [(2, 1), (3, 4)], 2: [(3, 2)], 3: []
        ]
        XCTAssertEqual(Search.uniformCostSearch(start: 1, goal: 3) { weighted[$0] ?? [] }?.cost, 3)
        XCTAssertEqual(Search.dijkstra(start: 1) { weighted[$0] ?? [] }[3], 3)
        XCTAssertEqual(Search.bellmanFord(vertexCount: 3, edges: [(1, 2, -1), (2, 3, -2)], start: 1), [.infinity, 0, -3])

        let matrix = [[0.0, 2.0, .infinity], [2.0, 0.0, 1.0], [.infinity, 1.0, 0.0]]
        XCTAssertEqual(Search.floydWarshall(matrix: matrix)[0][2], 3)
    }

    func testInformedAndGridSearches() {
        let graph: [Int: [(Int, Double)]] = [1: [(2, 1), (3, 4)], 2: [(3, 2)], 3: []]
        let heuristic: (Int, Int) -> Double = { abs($0 - $1) }
        XCTAssertEqual(Search.aStar(start: 1, goal: 3, neighbors: { graph[$0] ?? [] }, heuristic: heuristic)?.cost, 3)
        XCTAssertEqual(Search.idaStar(start: 1, goal: 3, neighbors: { graph[$0] ?? [] }, heuristic: heuristic)?.cost, 3)
        let greedy = Search.greedyBestFirstSearch(start: 1, goal: 3, neighbors: { graph[$0]?.map(\.0) ?? [] }, heuristic: heuristic)!
        XCTAssertEqual(greedy.first, 1)
        XCTAssertEqual(greedy.last, 3)
        XCTAssertEqual(Search.beamSearch(start: 1, goal: 3, beamWidth: 2, neighbors: { graph[$0]?.map(\.0) ?? [] }, heuristic: heuristic), [1, 2, 3])

        let grid = [
            [true, true, true],
            [true, false, true],
            [true, true, true]
        ]
        let start = Search.GridPoint(x: 0, y: 0)
        let goal = Search.GridPoint(x: 2, y: 2)
        XCTAssertNotNil(Search.jumpPointSearch(grid: grid, start: start, goal: goal))
        XCTAssertNotNil(Search.thetaStar(grid: grid, start: start, goal: goal))
        let gridNeighbors: (Search.GridPoint) -> [(Search.GridPoint, Double)] = { point in
            [(-1, 0), (1, 0), (0, -1), (0, 1)].compactMap { dx, dy in
                let next = Search.GridPoint(x: point.x + dx, y: point.y + dy)
                guard next.x >= 0, next.x < 3, next.y >= 0, next.y < 3, grid[next.y][next.x] else { return nil }
                return (next, 1)
            }
        }
        XCTAssertNotNil(Search.dStar(start: start, goal: goal, neighbors: gridNeighbors, heuristic: { a, b in Double(abs(a.x - b.x) + abs(a.y - b.y)) }))
        XCTAssertNotNil(Search.lpaStar(start: start, goal: goal, neighbors: gridNeighbors, heuristic: { a, b in Double(abs(a.x - b.x) + abs(a.y - b.y)) }))
        XCTAssertNotNil(Search.fringeSearch(start: 1, goal: 3, neighbors: { graph[$0] ?? [] }, heuristic: heuristic))
    }

    func testAdversarialAndLocalSearches() {
        let children: (Int) -> [Int] = { value in value < 3 ? [value + 1] : [] }
        let terminal: (Int) -> Bool = { $0 >= 3 }
        XCTAssertEqual(Search.minimax(state: 0, depth: 3, maximizingPlayer: true, isTerminal: terminal, evaluate: { Double($0) }, children: children), 3)
        XCTAssertEqual(Search.alphaBetaPruning(state: 0, depth: 3, maximizingPlayer: true, isTerminal: terminal, evaluate: { Double($0) }, children: children), 3)
        XCTAssertEqual(Search.hillClimbing(initial: 0, score: { Double($0) }, neighbors: { $0 < 5 ? [$0 + 1] : [] }), 5)
        XCTAssertGreaterThanOrEqual(Search.tabuSearch(initial: 0, score: { Double($0) }, neighbors: { $0 < 5 ? [$0 + 1] : [] }), 5)
        XCTAssertEqual(Search.simulatedAnnealing(initial: 0, maxSteps: 20, score: { Double($0) }, randomNeighbor: { min(5, $0 + 1) }), 5)
        XCTAssertEqual(Search.geneticAlgorithm(initialPopulation: [0, 1, 2], fitness: { Double($0) }, crossover: { max($0, $1) }, mutate: { $0 + 1 }), 3)
        XCTAssertEqual(Search.localBeamSearch(initialStates: [0, 1], score: { Double($0) }, neighbors: { $0 < 5 ? [$0 + 1] : [] }), 5)
        XCTAssertNotNil(Search.monteCarloTreeSearch(rootState: 0, iterations: 5, isTerminal: terminal, children: children, rolloutReward: { Double($0) }))
    }

    func testStringSearchAlgorithms() {
        let text = "ababa"
        XCTAssertEqual(Search.naiveStringSearch(text, pattern: "aba"), [0, 2])
        XCTAssertEqual(Search.kmpSearch(text, pattern: "aba"), [0, 2])
        XCTAssertEqual(Search.boyerMooreSearch(text, pattern: "aba"), [0, 2])
        XCTAssertEqual(Search.rabinKarpSearch(text, pattern: "aba"), [0, 2])
        XCTAssertEqual(Search.zAlgorithmSearch(text, pattern: "aba"), [0, 2])
        XCTAssertEqual(Search.ahoCorasickSearch(text, patterns: ["aba", "bab"]), ["aba": [0, 2], "bab": [1]])
        XCTAssertEqual(Search.groversSearch([1, 2, 3, 4]) { $0 == 3 }, 2)
    }
}
