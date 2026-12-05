import XCTest
@testable import Algorithm

final class TreeTests: XCTestCase {
    private func makeTree() -> Tree.Node<Int> {
        Tree.Node(
            value: 4,
            left: Tree.Node(value: 2, left: Tree.Node(value: 1), right: Tree.Node(value: 3)),
            right: Tree.Node(value: 6, left: Tree.Node(value: 5), right: Tree.Node(value: 7))
        )
    }

    func testTraversalsAndSearches() {
        let root = makeTree()
        XCTAssertEqual(Tree.preorder(root), [4, 2, 1, 3, 6, 5, 7])
        XCTAssertEqual(Tree.inorder(root), [1, 2, 3, 4, 5, 6, 7])
        XCTAssertEqual(Tree.postorder(root), [1, 3, 2, 5, 7, 6, 4])
        XCTAssertEqual(Tree.levelOrder(root), [4, 2, 6, 1, 3, 5, 7])
        XCTAssertTrue(Tree.depthFirstSearch(root, target: 7))
        XCTAssertTrue(Tree.breadthFirstSearch(root, target: 5))
        XCTAssertFalse(Tree.depthFirstSearch(root, target: 99))
        XCTAssertTrue(Tree.preorder(nil as Tree.Node<Int>?).isEmpty)
    }

    func testBSTOperationsAndValidation() {
        var root: Tree.Node<Int>? = nil
        for value in [4, 2, 6, 1, 3, 5, 7] {
            root = Tree.insert(value, into: root)
        }
        XCTAssertTrue(Tree.search(5, in: root) != nil)
        XCTAssertNil(Tree.search(9, in: root))
        XCTAssertTrue(Tree.isValidBinarySearchTree(root))

        root = Tree.delete(2, from: root)
        XCTAssertNil(Tree.search(2, in: root))
        XCTAssertTrue(Tree.isValidBinarySearchTree(root))

        let invalid = Tree.Node(value: 10, left: Tree.Node(value: 8), right: Tree.Node(value: 12, left: Tree.Node(value: 11)))
        XCTAssertFalse(Tree.isValidBinarySearchTree(invalid))
    }

    func testTreeProperties() {
        let root = makeTree()
        XCTAssertEqual(Tree.height(root), 3)
        XCTAssertEqual(Tree.nodeCount(root), 7)
        XCTAssertEqual(Tree.leafCount(root), 4)
        XCTAssertTrue(Tree.isBalanced(root))
        XCTAssertEqual(Tree.diameter(root), 4)
        XCTAssertEqual(Tree.height(nil), 0)
        XCTAssertEqual(Tree.nodeCount(nil), 0)
        XCTAssertEqual(Tree.leafCount(nil), 0)
        XCTAssertTrue(Tree.isBalanced(nil))
        XCTAssertEqual(Tree.diameter(nil), 0)
    }

    func testInvertAndSkewedBalance() {
        let root = makeTree()
        _ = Tree.invert(root)
        XCTAssertEqual(Tree.inorder(root), [7, 6, 5, 4, 3, 2, 1])

        let skewed = Tree.Node(value: 1, right: Tree.Node(value: 2, right: Tree.Node(value: 3)))
        XCTAssertFalse(Tree.isBalanced(skewed))
    }
}
