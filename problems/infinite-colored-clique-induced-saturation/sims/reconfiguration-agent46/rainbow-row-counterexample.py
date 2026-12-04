#!/usr/bin/env python3
"""Independent certificate: Hamming row distance 2, legal row distance 3.

No subset-DP or multisource-BFS implementation is reused.  Enumerate all one-
and two-edge changes, recognize row colourings by vertex deletion, and identify
explicit blocking triangles.  Colour 3 represents any colour absent from H.
"""

from itertools import combinations, product
import json
import time

started = time.monotonic()
H = [
    [-1, 2, 1, 1, 0, 0, 1, 1],
    [2, -1, 1, 1, 0, 0, 1, 1],
    [1, 1, -1, 1, 1, 1, 1, 0],
    [1, 1, 1, -1, 1, 1, 1, 0],
    [0, 0, 1, 1, -1, 0, 0, 0],
    [0, 0, 1, 1, 0, -1, 0, 0],
    [1, 1, 1, 1, 0, 0, -1, 0],
    [1, 1, 0, 0, 0, 0, 0, -1],
]
n = len(H)
edges = list(combinations(range(n), 2))


def gallai(C):
    return all(len({C[i][j], C[i][k], C[j][k]}) <= 2
               for i, j, k in combinations(range(n), 3))


def row_order(C):
    remaining = list(range(n))
    order = []
    while remaining:
        eligible = [v for v in remaining if len({C[v][w] for w in remaining if w != v}) <= 1]
        if not eligible:
            return None
        v = eligible[0]
        order.append(v)
        remaining.remove(v)
    return order


def changed(C, edits):
    D = [row[:] for row in C]
    for (u, v), color in edits:
        D[u][v] = D[v][u] = color
    return D


def blockers(C, edge, color):
    u, v = edge
    return [w for w in range(n) if w not in edge and len({color, C[u][w], C[v][w]}) == 3]


assert gallai(H) and row_order(H) is None
targets = []
counts = {}
for number in (1, 2):
    count = 0
    for pairs in combinations(edges, number):
        options = [[c for c in range(3) if c != H[u][v]] for u, v in pairs]
        for colors in product(*options):
            edits = list(zip(pairs, colors))
            C = changed(H, edits)
            order = row_order(C)
            if order is not None:
                assert gallai(C)
                count += 1
                targets.append({"edits": edits, "order": order,
                                "blocking_vertices": [blockers(H, edge, color) for edge, color in edits]})
    counts[number] = count
assert counts[1] == 0 and counts[2] > 0
assert all(all(item["blocking_vertices"]) for item in targets)

support = sorted({tuple(edge) for target in targets for edge, color in target["edits"]})
frozen = []
for edge in support:
    u, v = edge
    witnesses = {str(c): blockers(H, edge, c) for c in range(4) if c != H[u][v]}
    frozen.append({"edge": edge, "old": H[u][v], "blockers_by_alternative_color": witnesses,
                   "completely_frozen": all(witnesses.values())})

path = None
for color in (0, 1):
    first = ((0, 1), color)
    C = changed(H, [first])
    assert gallai(C)
    for pairs in combinations(edges, 2):
        edits = [(edge, 1 - C[edge[0]][edge[1]]) for edge in pairs]
        D = changed(C, edits)
        order = row_order(D)
        if order is not None:
            path = [first] + edits
            endpoint_order = order
            break
    if path:
        break
assert path is not None
C = H
for edit in path:
    assert C[edit[0][0]][edit[0][1]] != edit[1]
    assert not blockers(C, *edit)
    C = changed(C, [edit])
    assert gallai(C)
assert row_order(C) is not None

def generic_gallai(C):
    return all(len({C[i][j], C[i][k], C[j][k]}) <= 2
               for i, j, k in combinations(range(len(C)), 3))


# Add a new root 8, initially uniform in fresh colour 3, finally in fresh 4.
star_matrix = [row[:] + [3] for row in H] + [[3] * n + [-1]]
star_moves = []


def star_change(edge, color):
    u, v = edge
    old = star_matrix[u][v]
    assert old != color
    star_matrix[u][v] = star_matrix[v][u] = color
    assert generic_gallai(star_matrix)
    star_moves.append({"edge": edge, "old": old, "new": color})


for edge, color in path:
    star_change(edge, color)
order = endpoint_order
parked_colors = []
for position, v in enumerate(order[:-1]):
    color = star_matrix[v][order[position + 1]]
    assert all(star_matrix[v][w] == color for w in order[position + 1:])
    parked_colors.append(color)
    star_change((8, v), color)
star_change((8, order[-1]), 4)
for v in reversed(order[:-1]):
    star_change((8, v), 4)
for edge, color in reversed(path):
    star_change(edge, H[edge[0]][edge[1]])
assert len(star_moves) == 21
assert all(star_matrix[u][v] == H[u][v] for u, v in edges)
assert all(star_matrix[8][u] == 4 for u in range(n))

print(json.dumps({"n": n, "matrix": H, "one_edit_row_targets": counts[1],
                  "two_edit_row_targets": counts[2], "nearest_targets": targets,
                  "optimal_support_edges": frozen, "legal_path_length": len(path),
                  "legal_path": path, "endpoint_row_order": endpoint_order,
                  "hamming_row_distance": 2, "legal_row_distance": 3,
                  "star_switch_checked_upper_bound": 21, "star_path": star_moves,
                  "seconds": time.monotonic() - started, "result": "PASS"}, indent=2))
