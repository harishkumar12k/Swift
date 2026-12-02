# Tree Algorithms Reference

A quick reference for the binary-tree algorithms implemented in `Tree.swift`.

| Algorithm | Time Complexity | Space | Notes |
| :--- | :--- | :--- | :--- |
| **Preorder Traversal** | O(n) | O(h) | Visits root, left subtree, then right subtree. |
| **Inorder Traversal** | O(n) | O(h) | Visits left subtree, root, then right subtree; yields sorted values for a valid BST. |
| **Postorder Traversal** | O(n) | O(h) | Visits left subtree, right subtree, then root. |
| **Level-Order Traversal** | O(n) | O(w) | Visits nodes breadth-first, where `w` is the maximum tree width. |
| **Depth-First Search** | O(n) | O(h) | Searches a general binary tree recursively. |
| **Breadth-First Search** | O(n) | O(w) | Searches a general binary tree level by level. |
| **BST Insert** | O(h) | O(h) | Inserts a value; duplicate values are ignored. |
| **BST Search** | O(h) | O(h) | Searches according to binary search tree ordering. |
| **BST Delete** | O(h) | O(h) | Removes a value, replacing a two-child node with its inorder successor. |
| **BST Validation** | O(n) | O(h) | Checks strict ordering across all subtrees. |
| **Height** | O(n) | O(h) | Measured in nodes; an empty tree has height zero. |
| **Node Count** | O(n) | O(h) | Counts every node in the tree. |
| **Leaf Count** | O(n) | O(h) | Counts nodes without children. |
| **Balance Check** | O(n) | O(h) | Checks that each node's subtree heights differ by at most one. |
| **Diameter** | O(n) | O(h) | Longest path between any two nodes, measured in edges. |
| **Invert Tree** | O(n) | O(h) | Swaps left and right children throughout the tree. |

`n` is the number of nodes, `h` is the tree height, and `w` is the maximum width.
For balanced trees, `h` is O(log n); for a skewed tree, `h` can be O(n).
