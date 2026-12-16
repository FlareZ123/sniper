"""Exact nine-vertex counterexample to mandatory row-class snapshots.

This verifies one explicit 33-move path; it does not search for a shortest path.
"""

from itertools import combinations
import json


def gallai(matrix):
    return all(
        len({matrix[u][v], matrix[u][w], matrix[v][w]}) <= 2
        for u, v, w in combinations(range(len(matrix)), 3)
    )


def has_row_order(matrix, vertices):
    remaining = list(vertices)
    while len(remaining) > 1:
        removable = next(
            (
                v for v in remaining
                if len({matrix[v][w] for w in remaining if w != v}) <= 1
            ),
            None,
        )
        if removable is None:
            return False
        remaining.remove(removable)
    return True


def is_original_p4(matrix, block):
    return all(
        matrix[u][v] == (1 if block.index(v) == block.index(u) + 1 else 2)
        for u, v in combinations(block, 2)
    )


def threshold_edit_distance(matrix, vertices):
    vertices = list(vertices)
    size = 1 << len(vertices)
    optimum = [0] * size
    for mask in range(1, size):
        candidates = []
        for i, v in enumerate(vertices):
            if not (mask >> i) & 1:
                continue
            rest = mask ^ (1 << i)
            counts = [0, 0]
            for j, w in enumerate(vertices):
                if (rest >> j) & 1:
                    counts[matrix[v][w] - 1] += 1
            candidates.append(optimum[rest] + min(counts))
        optimum[mask] = min(candidates)
    return optimum[-1]


def main():
    a, b, c, d = 1, 2, 3, 4
    block_a = [0, 1, 2, 3]
    block_b = [4, 5, 6, 7]
    root = 8
    matrix = [[0] * 9 for _ in range(9)]
    for u, v in combinations(range(9), 2):
        colour = c if root in (u, v) else a
        matrix[u][v] = matrix[v][u] = colour
    for block in (block_a, block_b):
        for i, u in enumerate(block):
            for j, v in enumerate(block):
                if i < j:
                    matrix[u][v] = matrix[v][u] = a if j == i + 1 else b
    initial = [row[:] for row in matrix]
    te = threshold_edit_distance(initial, range(8))
    moves = []

    def check():
        assert gallai(matrix)
        assert is_original_p4(matrix, block_a) or is_original_p4(matrix, block_b)
        assert not has_row_order(matrix, range(8))

    def change(u, v, colour, phase):
        before = matrix[u][v]
        assert before != colour
        matrix[u][v] = matrix[v][u] = colour
        check()
        moves.append({"edge": [u, v], "from": before, "to": colour, "phase": phase})

    def monochrome(block, phase):
        for u, v in combinations(block, 2):
            if matrix[u][v] != a:
                change(u, v, a, phase)

    def restore(block, phase):
        for u, v in combinations(block, 2):
            if matrix[u][v] != initial[u][v]:
                change(u, v, initial[u][v], phase)

    check()
    monochrome(block_a, "1a")
    for u in block_a:
        change(root, u, a, "1b")
    restore(block_a, "1c")

    monochrome(block_b, "2a")
    for u in block_b[:-1]:
        change(root, u, a, "2b")
    change(root, block_b[-1], d, "2b")
    for u in reversed(block_b[:-1]):
        change(root, u, d, "2b")
    restore(block_b, "2c")

    monochrome(block_a, "3a")
    for u in block_a:
        change(root, u, d, "3b")
    restore(block_a, "3c")

    assert len(moves) == 33
    assert all(matrix[root][u] == d for u in range(8))
    assert all(matrix[u][v] == initial[u][v] for u, v in combinations(range(8), 2))
    print(json.dumps({
        "status": "PASS",
        "vertices": 9,
        "interior_vertices": 8,
        "moves": 33,
        "checked_states": 34,
        "rainbow_triangles": 0,
        "row_class_snapshots": 0,
        "untouched_P4_at_every_state": True,
        "threshold_edit_distance_of_interior": te,
        "known_shortest_star_switch_distance": 15 + 2 * te,
        "initial_matrix": initial,
        "path": moves,
    }, indent=2))


if __name__ == "__main__":
    main()
