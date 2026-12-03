# Graph Algorithms Reference

A quick reference for the graph data structure and algorithms implemented in `Graph.swift`.
`V` is the number of vertices and `E` is the number of edges. `D` is the maximum DFS depth.

| Algorithm | Time Complexity | Space | Notes |
| :--- | :--- | :--- | :--- |
| **Breadth-First Traversal** | O(V + E) | O(V) | Visits reachable vertices level by level. |
| **Depth-First Traversal** | O(V + E) | O(V) | Visits reachable vertices depth-first. |
| **Weakly Connected Components** | O(V + E) | O(V + E) | Treats every edge as undirected. |
| **Cycle Detection** | O(V + E) | O(V) | Supports directed and undirected graphs. |
| **Bipartite Check** | O(V + E) | O(V + E) | Checks a two-coloring, treating edges as undirected. |
| **Topological Sort** | O(V + E) | O(V) | Kahn's algorithm; returns `nil` for undirected graphs or directed cycles. |
| **Strongly Connected Components** | O(V + E) | O(V + E) | Kosaraju's algorithm for directed graphs. |
| **Bridges** | O(V + E) | O(V) | Finds edges whose removal increases the number of components. |
| **Articulation Points** | O(V + E) | O(V) | Finds vertices whose removal increases the number of components. |
| **Dijkstra's Algorithm** | O(V² + E) | O(V) | Non-negative edge weights; returns `nil` for negative weights. |
| **Bellman-Ford Algorithm** | O(V · E) | O(V) | Supports negative weights; returns `nil` for reachable negative cycles. |
| **Floyd-Warshall Algorithm** | O(V³) | O(V²) | All-pairs shortest paths; returns `nil` for negative cycles. |
| **Kruskal's Minimum Spanning Forest** | O(E log E) | O(V + E) | Undirected graphs; supports disconnected graphs. |
| **Prim's Minimum Spanning Forest** | O(V² + E) | O(V + E) | Undirected graphs; uses a linear frontier selection. |

`Graph` stores weighted edges in an adjacency list. `addEdge` creates missing vertices,
updates an existing edge between the same endpoints, and stores both directions for
undirected graphs. Unreachable shortest-path vertices are omitted by Dijkstra and
Bellman-Ford; Floyd-Warshall represents them with `.infinity`.
