#!/usr/bin/env python3
"""Independent finite checks for the generalized odd-LCF parity construction.

This is corroborative only. The all-parameter proof is analytic in the
companion manuscript and strict Lean certificate.
"""
from itertools import combinations


def make_graph(m, s):
    edges = []
    for i in range(m):
        edges.extend([
            ("A", i, ("e", i), ("o", i)),
            ("B", i, ("o", i), ("e", (i + 1) % m)),
            ("C", i, ("e", i), ("o", (i + s) % m)),
        ])
    return edges


def forbidden_offsets(m, s, x, y):
    edges = make_graph(m, s)
    edge_x = next((u, v) for t, i, u, v in edges if t == x and i == 0)
    adjacency = {frozenset((u, v)) for _, _, u, v in edges}
    forbidden = set()
    for j in range(m):
        edge_y = next((u, v) for t, i, u, v in edges if t == y and i == j)
        if set(edge_x) & set(edge_y) or any(
            frozenset((u, v)) in adjacency for u in edge_x for v in edge_y
        ):
            forbidden.add(j)
    return forbidden


def selected(m, s, x, y, offset, mixed_forbidden):
    if x == y:
        d = {"A": s + 1, "B": s, "C": 1}[x]
        return offset % m in {d % m, (-d) % m}
    if x < y:
        return offset % m not in mixed_forbidden[(x, y)]
    return selected(m, s, y, x, -offset, mixed_forbidden)


def check_parameter(m, s):
    edges = make_graph(m, s)
    adjacency = {frozenset((u, v)) for _, _, u, v in edges}
    mixed_forbidden = {
        (x, y): forbidden_offsets(m, s, x, y)
        for x, y in (("A", "B"), ("A", "C"), ("B", "C"))
    }

    def is_selected(x, y, i, j):
        return selected(m, s, x, y, j - i, mixed_forbidden)

    # Every selected pair is remote, and the unordered selection is symmetric.
    for x in "ABC":
        for y in "ABC":
            for i in range(m):
                for j in range(m):
                    if is_selected(x, y, i, j):
                        e1 = next((u, v) for t, k, u, v in edges if t == x and k == i)
                        e2 = next((u, v) for t, k, u, v in edges if t == y and k == j)
                        assert len(set(e1 + e2)) == 4
                        assert not any(
                            frozenset((u, v)) in adjacency for u in e1 for v in e2
                        )
                        assert is_selected(y, x, j, i)

    # Every selected partner subgraph has even degree at every vertex.
    for x in "ABC":
        for i in range(m):
            edge_x = next((u, v) for t, k, u, v in edges if t == x and k == i)
            for endpoint in edge_x:
                degree = 0
                for y in "ABC":
                    for j in range(m):
                        if x == y and i == j:
                            continue
                        if is_selected(x, y, i, j):
                            edge_y = next(
                                (u, v) for t, k, u, v in edges if t == y and k == j
                            )
                            degree += endpoint in edge_y
                assert degree % 2 == 0, (m, s, x, i, endpoint, degree)

    # Count selected crossings in the convex Hamiltonian-cycle drawing.
    position = {
        **{("e", i): 2 * i for i in range(m)},
        **{("o", i): 2 * i + 1 for i in range(m)},
    }
    crossings = 0
    for edge1, edge2 in combinations(edges, 2):
        t1, i, a, b = edge1
        t2, j, c, d = edge2
        if not is_selected(t1, t2, i, j):
            continue
        if len({a, b, c, d}) < 4:
            continue
        a, b = sorted((position[a], position[b]))
        c, d = sorted((position[c], position[d]))
        crossings += (a < c < b < d) or (c < a < d < b)
    assert crossings == m, (m, s, crossings)

    # The six ordered nonzero differences of {0,-1,s} are distinct mod m.
    differences = {1, -1, s, -s, s + 1, -s - 1}
    assert len({d % m for d in differences}) == 6
    return crossings


def main():
    tested = 0
    for s in range(2, 13):
        for m in range(2 * s + 3, min(2 * s + 24, 60)):
            check_parameter(m, s)
            tested += 1
    print(
        f"PASS: {tested} parameter pairs; s=2..12, "
        "2s+3<=m<min(2s+24,60). Checked remoteness, symmetry, "
        "even partner degrees, convex crossing count m, and six "
        "distinct nonzero differences."
    )


if __name__ == "__main__":
    main()
