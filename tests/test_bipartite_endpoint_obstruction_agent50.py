#!/usr/bin/env python3
"""Finite regression for the balanced bipartite endpoint obstruction."""
from itertools import permutations


def has_hamilton_path_ending(adj, vertices, endpoint):
    if len(vertices) == 1:
        return vertices[0] == endpoint
    for order in permutations(vertices):
        if order[-1] != endpoint:
            continue
        if all(order[i + 1] in adj[order[i]] for i in range(len(order) - 1)):
            return True
    return False


def check_all_balanced_bipartite_regular_graphs(m):
    x = tuple(range(m))
    y = tuple(range(m, 2 * m))
    possible = [(u, v) for u in x for v in y]
    checked = 0
    for mask in range(1 << (m * m)):
        adj = {v: set() for v in range(2 * m)}
        for bit, (u, v) in enumerate(possible):
            if mask & (1 << bit):
                adj[u].add(v)
                adj[v].add(u)
        if len({len(adj[v]) for v in range(2 * m)}) != 1:
            continue
        checked += 1
        for i, u in enumerate(x):
            for v in x[i + 1:]:
                assert v not in adj[u]
                minus_v = tuple(w for w in range(2 * m) if w != v)
                minus_u = tuple(w for w in range(2 * m) if w != u)
                assert not has_hamilton_path_ending(adj, minus_v, u)
                assert not has_hamilton_path_ending(adj, minus_u, v)
    return checked


def main():
    total = sum(check_all_balanced_bipartite_regular_graphs(m) for m in (2, 3))
    assert total > 0
    print(f"PASS: endpoint obstruction checked on {total} regular bipartite graphs")


if __name__ == "__main__":
    main()
