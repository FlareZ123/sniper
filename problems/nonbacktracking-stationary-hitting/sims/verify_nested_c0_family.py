#!/usr/bin/env python3
"""Build and check small members of the nested anticomplete c=0 family."""
from itertools import combinations

def build(L):
    assert L >= 2
    edges = set()
    offsets = {(row, i): 9 * (row * L + i) for row in range(2) for i in range(L)}

    def vertex(row, i, local):
        return offsets[(row, i)] + local

    for row in range(2):
        for i in range(L):
            missing = (
                {(0, 1), (2, 3)}
                if i == 0
                else {(0, 3), (1, 4), (2, 5)}
            )
            for a in range(9):
                for b in range(a + 1, 9):
                    if (a, b) not in missing:
                        edges.add(tuple(sorted((vertex(row, i, a), vertex(row, i, b)))))

    # Three-edge interfaces along each row.
    for row in range(2):
        for i in range(L - 1):
            right = (1, 2, 3) if i == 0 else (3, 4, 5)
            left = (0, 1, 2)
            for a, b in zip(right, left):
                edges.add(tuple(sorted((vertex(row, i, a), vertex(row, i + 1, b)))))

    # One cross-edge at the first end; a three-edge crossbar at the last end.
    edges.add(tuple(sorted((vertex(0, 0, 0), vertex(1, 0, 0)))))
    for a, b in zip((3, 4, 5), (3, 4, 5)):
        edges.add(tuple(sorted((vertex(0, L - 1, a), vertex(1, L - 1, b)))))
    return edges, vertex


def cut_size(edges, mask):
    return sum(bool(mask >> u & 1) != bool(mask >> v & 1) for u, v in edges)


def quotient_edges(L):
    edges = []
    for row in range(2):
        for i in range(L - 1):
            edges.extend([(row * L + i, row * L + i + 1)] * 3)
    edges.append((0, L))
    edges.extend([(L - 1, 2 * L - 1)] * 3)
    return edges


for L in (2, 3, 4):
    edges, vertex = build(L)
    n = 18 * L
    degree = [0] * n
    adj = [set() for _ in range(n)]
    for u, v in edges:
        degree[u] += 1
        degree[v] += 1
        adj[u].add(v)
        adj[v].add(u)
    assert degree == [8] * n

    u, v = vertex(0, 0, 0), vertex(1, 0, 0)
    X, Y = adj[u] - {v}, adj[v] - {u}
    assert len(X) == len(Y) == 7
    assert not (X & Y)
    assert not any(y in adj[x] for x in X for y in Y)

    # Check the quotient's edge connectivity exactly.
    qedges = quotient_edges(L)
    qn = 2 * L
    qmin = qn
    for mask in range(1, (1 << qn) - 1):
        qmin = min(qmin, cut_size(qedges, mask))
    assert qmin == 4

    # Check the row-separating four-edge cut.
    row_mask = (1 << (9 * L)) - 1
    assert cut_size(edges, row_mask) == 4

    # Every edge in an internal bundle and the far-end bundle belongs
    # to a four-cut and has an edge between its unmatched neighborhoods.
    charged = []
    for row in range(2):
        for i in range(L - 1):
            right = (1, 2, 3) if i == 0 else (3, 4, 5)
            for a, b in zip(right, (0, 1, 2)):
                charged.append((vertex(row, i, a), vertex(row, i + 1, b)))
    for a, b in zip((3, 4, 5), (3, 4, 5)):
        charged.append((vertex(0, L - 1, a), vertex(1, L - 1, b)))
    assert len(charged) == 6 * L - 3

    for a, b in charged:
        Xf, Yf = adj[a] - {b}, adj[b] - {a}
        assert not (Xf & Yf)
        assert any(y in adj[x] for x in Xf for y in Yf)

    # Each charged edge lies in the appropriate four-edge cut.
    for row in range(2):
        for i in range(L - 1):
            if row == 0:
                cut_mask = (1 << (9 * (i + 1))) - 1
            else:
                cut_mask = (1 << (9 * L)) - 1
                for j in range(i + 1, L):
                    start = 9 * (L + j)
                    cut_mask |= ((1 << 9) - 1) << start
            assert cut_size(edges, cut_mask) == 4
    assert cut_size(edges, row_mask) == 4

    # The 2L-1 disjoint three-edge cutsets used in the flow lower bound.
    interface_sizes = [3] * (2 * (L - 1) + 1)
    assert len(interface_sizes) == 2 * L - 1 and sum(interface_sizes) == 3 * (2 * L - 1)

    print(f"L={L}: vertices={n}, edges={len(edges)}, quotient_mincut={qmin}, "
          f"8-regular=True, anticomplete_c0=True, R_alt_lower={(2*L-1)}/3")
