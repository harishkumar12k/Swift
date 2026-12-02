import Foundation

/// A collection of binary-tree traversals, binary search tree operations, and structural algorithms.
/// - SeeAlso: [TreeAlgorithms.md](Docs/TreeAlgorithms.md) for complexity and behavior details.
final class Tree {
    /// A node in a binary tree.
    final class Node<T> {
        var value: T
        var left: Node<T>?
        var right: Node<T>?

        init(value: T, left: Node<T>? = nil, right: Node<T>? = nil) {
            self.value = value
            self.left = left
            self.right = right
        }
    }

    private init() {}

    // MARK: - Traversals

    /// Visits nodes root-left-right.
    static func preorder<T>(_ root: Node<T>?) -> [T] {
        var result: [T] = []
        func visit(_ node: Node<T>?) {
            guard let node else { return }
            result.append(node.value)
            visit(node.left)
            visit(node.right)
        }
        visit(root)
        return result
    }

    /// Visits nodes left-root-right.
    static func inorder<T>(_ root: Node<T>?) -> [T] {
        var result: [T] = []
        func visit(_ node: Node<T>?) {
            guard let node else { return }
            visit(node.left)
            result.append(node.value)
            visit(node.right)
        }
        visit(root)
        return result
    }

    /// Visits nodes left-right-root.
    static func postorder<T>(_ root: Node<T>?) -> [T] {
        var result: [T] = []
        func visit(_ node: Node<T>?) {
            guard let node else { return }
            visit(node.left)
            visit(node.right)
            result.append(node.value)
        }
        visit(root)
        return result
    }

    /// Visits nodes level by level from left to right.
    static func levelOrder<T>(_ root: Node<T>?) -> [T] {
        guard let root else { return [] }
        var result: [T] = []
        var queue = [root]
        var next = 0

        while next < queue.count {
            let node = queue[next]
            next += 1
            result.append(node.value)
            if let left = node.left { queue.append(left) }
            if let right = node.right { queue.append(right) }
        }
        return result
    }

    /// Returns whether a depth-first traversal finds the target.
    static func depthFirstSearch<T: Equatable>(_ root: Node<T>?, target: T) -> Bool {
        guard let root else { return false }
        return root.value == target
            || depthFirstSearch(root.left, target: target)
            || depthFirstSearch(root.right, target: target)
    }

    /// Returns whether a breadth-first traversal finds the target.
    static func breadthFirstSearch<T: Equatable>(_ root: Node<T>?, target: T) -> Bool {
        guard let root else { return false }
        var queue = [root]
        var next = 0

        while next < queue.count {
            let node = queue[next]
            next += 1
            if node.value == target { return true }
            if let left = node.left { queue.append(left) }
            if let right = node.right { queue.append(right) }
        }
        return false
    }

    // MARK: - Binary Search Tree Operations

    /// Inserts a value into a binary search tree. Duplicate values are ignored.
    @discardableResult
    static func insert<T: Comparable>(_ value: T, into root: Node<T>?) -> Node<T> {
        guard let root else { return Node(value: value) }
        if value < root.value {
            root.left = insert(value, into: root.left)
        } else if value > root.value {
            root.right = insert(value, into: root.right)
        }
        return root
    }

    /// Finds a value in a binary search tree.
    static func search<T: Comparable>(_ value: T, in root: Node<T>?) -> Node<T>? {
        guard let root else { return nil }
        if value == root.value { return root }
        return value < root.value
            ? search(value, in: root.left)
            : search(value, in: root.right)
    }

    /// Removes a value from a binary search tree and returns its updated root.
    static func delete<T: Comparable>(_ value: T, from root: Node<T>?) -> Node<T>? {
        guard let root else { return nil }

        if value < root.value {
            root.left = delete(value, from: root.left)
        } else if value > root.value {
            root.right = delete(value, from: root.right)
        } else {
            guard let right = root.right else { return root.left }
            guard root.left != nil else { return right }

            var successor = right
            while let next = successor.left {
                successor = next
            }
            root.value = successor.value
            root.right = delete(successor.value, from: right)
        }
        return root
    }

    /// Validates that every node obeys strict binary search tree ordering.
    static func isValidBinarySearchTree<T: Comparable>(_ root: Node<T>?) -> Bool {
        func isValid(_ node: Node<T>?, lowerBound: T?, upperBound: T?) -> Bool {
            guard let node else { return true }
            if let lowerBound, node.value <= lowerBound { return false }
            if let upperBound, node.value >= upperBound { return false }
            return isValid(node.left, lowerBound: lowerBound, upperBound: node.value)
                && isValid(node.right, lowerBound: node.value, upperBound: upperBound)
        }
        return isValid(root, lowerBound: nil, upperBound: nil)
    }

    // MARK: - Tree Properties

    /// Returns the height measured in nodes. An empty tree has height zero.
    static func height<T>(_ root: Node<T>?) -> Int {
        guard let root else { return 0 }
        return 1 + max(height(root.left), height(root.right))
    }

    /// Counts all nodes in the tree.
    static func nodeCount<T>(_ root: Node<T>?) -> Int {
        guard let root else { return 0 }
        return 1 + nodeCount(root.left) + nodeCount(root.right)
    }

    /// Counts nodes that have no children.
    static func leafCount<T>(_ root: Node<T>?) -> Int {
        guard let root else { return 0 }
        if root.left == nil && root.right == nil { return 1 }
        return leafCount(root.left) + leafCount(root.right)
    }

    /// Returns whether every node's subtrees differ in height by at most one.
    static func isBalanced<T>(_ root: Node<T>?) -> Bool {
        func balancedHeight(_ node: Node<T>?) -> Int {
            guard let node else { return 0 }
            let leftHeight = balancedHeight(node.left)
            guard leftHeight >= 0 else { return -1 }
            let rightHeight = balancedHeight(node.right)
            guard rightHeight >= 0, abs(leftHeight - rightHeight) <= 1 else { return -1 }
            return 1 + max(leftHeight, rightHeight)
        }
        return balancedHeight(root) >= 0
    }

    /// Returns the diameter, measured as the number of edges on the longest path.
    static func diameter<T>(_ root: Node<T>?) -> Int {
        var longestPath = 0

        func subtreeHeight(_ node: Node<T>?) -> Int {
            guard let node else { return 0 }
            let leftHeight = subtreeHeight(node.left)
            let rightHeight = subtreeHeight(node.right)
            longestPath = max(longestPath, leftHeight + rightHeight)
            return 1 + max(leftHeight, rightHeight)
        }

        _ = subtreeHeight(root)
        return longestPath
    }

    // MARK: - Tree Transformations

    /// Swaps the left and right subtrees at every node and returns the root.
    @discardableResult
    static func invert<T>(_ root: Node<T>?) -> Node<T>? {
        guard let root else { return nil }
        let left = root.left
        root.left = root.right
        root.right = left
        _ = invert(root.left)
        _ = invert(root.right)
        return root
    }
}
