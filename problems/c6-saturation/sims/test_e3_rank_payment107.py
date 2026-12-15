#!/usr/bin/env python3
"""Exact finite checks for Agent 107's C6 E=3 rank-payment review."""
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


def has_simple_path_of_length(graph, start, end, length):
    def walk(v, remaining, seen):
        if remaining == 0:
            return v == end
        for w in graph[v]:
            if w not in seen and walk(w, remaining - 1, seen | {w}):
                return True
        return False
    return walk(start, length, {start})


# Exact component-attachment formula when T=1.
checked = 0
for n_anchor in range(1, 4):
    for n_connector in range(1, 5):
        for anchor_edges in connected_graphs(n_anchor):
            for connector_edges in connected_graphs(n_connector):
                r = cycle_rank(n_connector, connector_edges)
                candidates = [(a, n_anchor + j) for a in range(n_anchor)
                              for j in range(n_connector)]
                for k in range(1, min(5, len(candidates)) + 1):
                    for ports in combinations(candidates, k):
                        edges = list(anchor_edges)
                        edges += [(n_anchor + u, n_anchor + v)
                                  for u, v in connector_edges]
                        edges += list(ports)
                        before = cycle_rank(n_anchor, anchor_edges)
                        after = cycle_rank(n_anchor + n_connector, edges)
                        assert after - before == r + k - 1
                        checked += 1

# One-port e=1 target: b=1, r=1, exactly one C-C edge. Every C must
# meet that edge (no internal C leaves), so only c=2, the B-C-C triangle.
for c in range(1, 9):
    valid_cc_edges = []
    for cc_edge in combinations(range(c), 2):
        degree = [0] * c
        degree[cc_edge[0]] += 1
        degree[cc_edge[1]] += 1
        if all(d >= 1 for d in degree):
            valid_cc_edges.append(cc_edge)
    if c == 2:
        assert valid_cc_edges == [(0, 1)]
    else:
        assert valid_cc_edges == []

# In the triangle, the unique external port is m-B. There is no simple
# four-edge path from the leafed mark m to either C vertex.
vertices = ("m", "B", "C1", "C2")
graph = {v: set() for v in vertices}
for u, v in (("m", "B"), ("B", "C1"), ("B", "C2"), ("C1", "C2")):
    graph[u].add(v)
    graph[v].add(u)
assert not has_simple_path_of_length(graph, "m", "C1", 4)
assert not has_simple_path_of_length(graph, "m", "C2", 4)

# k>=2 alone does not imply a cycle when T=2: one connector vertex joins
# two old isolated components, yielding a path and no new cycle.
old_rank = cycle_rank(2, [])
new_rank = cycle_rank(3, [(0, 2), (1, 2)])
assert old_rank == new_rank == 0
assert 0 + 2 - 2 == 0  # r+k-T, T=2
assert 0 + 2 - 1 == 1  # invalid T=1 inference

# E=3 arithmetic envelopes, with p_s=1,2,3.
for p_s in (1, 2, 3):
    large_y_q = 21 + (2 + 3) + (3 - p_s)
    small_y_q = 21 + 4 + (3 - p_s)
    assert large_y_q == 29 - p_s
    assert small_y_q == 28 - p_s
    assert 46 * large_y_q + 610 == 1944 - 46 * p_s
    assert 46 * small_y_q + 582 == 1870 - 46 * p_s
assert 21 * 46 + 610 == 1576
assert 21 * 46 + 582 == 1548

print(f"PASS: {checked} connected-anchor/connector/port configurations")
print("PASS: one-port e=1 target is forced to the B-C-C triangle")
print("PASS: triangle has no required four-edge leaf-to-C path")
print("PASS: T=2 counterexample blocks the invalid all-nonbare payment")
print("PASS: large-Y/small-Y E=3 charge and seed bounds")
