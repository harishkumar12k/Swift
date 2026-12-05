// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "SwiftAlgorithms",
    targets: [
        .target(
            name: "Algorithm",
            path: "Algorithm"
        ),
        .testTarget(
            name: "AlgorithmTests",
            dependencies: ["Algorithm"],
            path: "Tests/AlgorithmTests"
        )
    ]
)
