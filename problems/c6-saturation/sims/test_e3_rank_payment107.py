#!/usr/bin/env python3
"""Exact finite checks for Agent 107's C6 E=3 rank-payment review.

The graph test exhausts small connected anchors/connectors and all simple
port sets of size at most five. It checks the component-attachment formula
and includes a two-old-component counterexample showing why T=1 is essential.
"""
from itertools import combinations


def components(n, edges):
    parent = list(range(n))

    def find(x):
        while parent[x] != x:
            parent[x] = parent[parent[x]]
            x = parent[x]
        return x

    for u, v in edges:
        a, b = find(u), find(v)
        if a != b:
            parent[a] = b
    return len({find(i) for i in range(n)})


def cycle_rank(n, edges):
    return len(edges) - n + components(n, edges)


def connected_graphs(n):
    possible = list(combinations(range(n), 2))
    for mask in range(1 << len(possible)):
        edges = [e for i, e in enumerate(possible) if mask >> i & 1]
        if components(n, edges) == 1:
            yield edges


checked = 0
for n_anchor in range(1, 4):
    for n_connector in range(1, 5):
        for anchor_edges in connected_graphs(n_anchor):
            for connector_edges in connected_graphs(n_connector):
                r = cycle_rank(n_connector, connector_edges)
                candidates = [
                    (a, n_anchor + j)
                    for a in range(n_anchor)
                    for j in range(n_connector)
                ]
                for k in range(1, min(5, len(candidates)) + 1):
                    for ports in combinations(candidates, k):
                        edges = list(anchor_edges)
                        edges += [
                            (n_anchor + u, n_anchor + v)
                            for u, v in connector_edges
                        ]
                        edges += list(ports)
                        before = cycle_rank(n_anchor, anchor_edges)
                        after = cycle_rank(n_anchor + n_connector, edges)
                        assert after - before == r + k - 1
                        for s in range(1, k + 1):
                            baseline = r + s - 1
                            assert after - before == baseline + (k - s)
                        checked += 1

# Necessity of T=1: one connector vertex joins two old isolated components.
# The resulting path has no cycle, so the second port only joins components.
old_rank = cycle_rank(2, [])
new_rank = cycle_rank(3, [(0, 2), (1, 2)])
assert old_rank == new_rank == 0
assert 0 + 2 - 2 == 0  # r+k-T for T=2
assert 0 + 2 - 1 == 1  # incorrect if T=1 is assumed

# Exhaustively check the small arithmetic envelope for p_s=1,2,3.
for p_s in (1, 2, 3):
    large_y_q = 21 + (2 + 3) + (3 - p_s)
    small_y_q = 21 + 4 + (3 - p_s)
    assert large_y_q == 29 - p_s
    assert small_y_q == 28 - p_s
    large_y_seed = 46 * large_y_q + 610
    small_y_seed = 46 * small_y_q + 582
    assert large_y_seed == 1944 - 46 * p_s
    assert small_y_seed == 1870 - 46 * p_s
assert 21 * 46 + 610 == 1576
assert 21 * 46 + 582 == 1548

print(f"PASS: {checked} connected-anchor/connector/port configurations")
print("PASS: each port beyond s charged incidences pays one extra cycle rank")
print("PASS: T=2 counterexample prevents an invalid T=1 inference")
print("PASS: large-Y/small-Y E=3 charge and seed envelopes")
