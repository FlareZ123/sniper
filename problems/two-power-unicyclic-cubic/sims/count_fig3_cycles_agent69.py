#!/usr/bin/env python3
"""Exact simple-cycle census for Figure 3 and Figure 2 of the 2022 paper.

The Figure 3 graph K is transcribed on vertices 0..7. Figure 2 is K plus
its omitted terminal edge (2, 6). Cycles are counted as undirected edge sets.
"""
from collections import Counter

N = 8
K_EDGES = [
    (0, 1), (0, 4), (0, 7), (1, 2), (1, 7), (2, 3),
    (3, 4), (3, 5), (4, 5), (5, 6), (6, 7),
]
FIGURE_2_EDGES = K_EDGES + [(2, 6)]


def simple_cycles(edges, n=N):
    """Return each undirected simple cycle once, as a canonical vertex tuple."""
    adjacency = [set() for _ in range(n)]
    for u, v in edges:
        if u == v or not (0 <= u < n and 0 <= v < n):
            raise ValueError("invalid edge")
        adjacency[u].add(v)
        adjacency[v].add(u)

    cycles = set()
    for start in range(n):
        def visit(path):
            last = path[-1]
            for nxt in adjacency[last]:
                if nxt == start and len(path) >= 3:
                    forward = tuple(path)
                    reverse = (forward[0],) + tuple(reversed(forward[1:]))
                    cycles.add(min(forward, reverse))
                elif nxt > start and nxt not in path:
                    visit(path + [nxt])
        visit([start])
    return cycles


def census(edges):
    cycles = simple_cycles(edges)
    counts = Counter(map(len, cycles))
    return dict(sorted(counts.items())), cycles


def main():
    k_counts, k_cycles = census(K_EDGES)
    g_counts, g_cycles = census(FIGURE_2_EDGES)
    expected_k = {3: 2, 5: 2, 6: 5, 7: 4, 8: 1}
    expected_g = {3: 2, 4: 2, 5: 4, 6: 7, 7: 8, 8: 3}
    assert k_counts == expected_k, (k_counts, expected_k)
    assert g_counts == expected_g, (g_counts, expected_g)
    assert (0, 1, 2, 3, 4, 5, 6, 7) in k_cycles
    assert len([c for c in k_cycles if len(c) == 8]) == 1
    assert len([c for c in g_cycles if len(c) == 8]) == 3
    print("K (Figure 3) cycle counts:", k_counts)
    print("G (Figure 2) cycle counts:", g_counts)
    print("K Hamilton cycle:", (0, 1, 2, 3, 4, 5, 6, 7))


if __name__ == "__main__":
    main()