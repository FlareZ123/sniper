#!/usr/bin/env python3
"""Exhaustive small-order regression for the bipartite endpoint obstruction."""
from itertools import combinations, permutations


def has_hamilton_path_ending(adj, vertices, endpoint):
    if len(vertices) == 1:
        return vertices[0] == endpoint
    for order in permutations(vertices):
        if order[-1] == endpoint and all(
            order[i + 1] in adj[order[i]] for i in range(len(order) - 1)
        ):
            return True
    return False


def is_endpoint_saturated(adj):
    vertices = tuple(adj)
    if any(
        all(order[i + 1] in adj[order[i]] for i in range(len(order) - 1))
        for order in permutations(vertices)
    ):
        return False
    for i, u in enumerate(vertices):
        for v in vertices[i + 1:]:
            if v in adj[u]:
                continue
            minus_v = tuple(w for w in vertices if w != v)
            minus_u = tuple(w for w in vertices if w != u)
            if not (
                has_hamilton_path_ending(adj, minus_v, u)
                or has_hamilton_path_ending(adj, minus_u, v)
            ):
                return False
    return True


def check_bipartite_graphs(a, b):
    x = tuple(range(a))
    y = tuple(range(a, a + b))
    possible = [(u, v) for u in x for v in y]
    checked = 0
    for mask in range(1 << (a * b)):
        adj = {v: set() for v in range(a + b)}
        for bit, (u, v) in enumerate(possible):
            if mask & (1 << bit):
                adj[u].add(v)
                adj[v].add(u)
        checked += 1
        if b == 0:
            u, v = x[:2]
        elif b == 1:
            u, v = x[:2]
        elif a == b:
            u, v = x[:2]
        else:
            u, v = y[:2]
        assert v not in adj[u]
        minus_v = tuple(w for w in range(a + b) if w != v)
        minus_u = tuple(w for w in range(a + b) if w != u)
        assert not has_hamilton_path_ending(adj, minus_v, u)
        assert not has_hamilton_path_ending(adj, minus_u, v)
    return checked


def main():
    # The order-four star shows that the theorem's bound is sharp.
    star = {0: {1, 2, 3}, 1: {0}, 2: {0}, 3: {0}}
    assert is_endpoint_saturated(star)
    total = 0
    for n in (5, 6):
        for b in range(n // 2 + 1):
            a = n - b
            total += check_bipartite_graphs(a, b)
    assert total == 882
    print(f"PASS: endpoint obstruction checked on {total} bipartite graphs")


if __name__ == "__main__":
    main()
