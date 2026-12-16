#!/usr/bin/env python3
"""Deterministic exact witness for two C4s sharing one edge."""
from itertools import combinations
import random
import networkx as nx


def four_cycles(graph, left, right):
    cycles = set()
    for side in (left, right):
        for u, v in combinations(side, 2):
            common = set(graph[u]) & set(graph[v])
            for x, y in combinations(sorted(common), 2):
                cycles.add(frozenset((u, v, x, y)))
    return cycles


def min_dom_size(graph, target):
    vertices = list(graph)
    for k in range(len(vertices) + 1):
        for chosen in combinations(vertices, k):
            covered = set(chosen)
            for v in chosen:
                covered.update(graph[v])
            if target <= covered:
                return k
    raise AssertionError("no dominating set found")


def build_witness():
    rng = random.Random(3)
    m = 4
    left = [f"a{i}" for i in range(m)]
    right = [f"b{i}" for i in range(m)]
    left_stubs = [v for v, d in zip(left, [2, 2, 3, 3]) for _ in range(d)]
    right_stubs = [v for v, d in zip(right, [2, 2, 3, 3]) for _ in range(d)]
    rng.shuffle(right_stubs)
    edges = list(zip(left_stubs, right_stubs))
    assert len(set(edges)) == len(edges)
    h = nx.Graph()
    h.add_nodes_from(left)
    h.add_nodes_from(right)
    h.add_edges_from(edges)
    assert nx.is_connected(h)
    assert not four_cycles(h, left, right)

    terminal_edges = [(u, v) for u in left[:2] for v in right[:2] if h.has_edge(u, v)]
    assert len(terminal_edges) == 1
    t1, t0 = terminal_edges[0]
    t2 = next(v for v in right[:2] if v != t0)
    t3 = next(u for u in left[:2] if u != t1)

    g = h.copy()
    g.add_edges_from([
        ("v0", "v1"), ("v1", "v2"), ("v2", "v3"), ("v3", "v0"),
        ("v0", t0), ("v1", t1), ("v2", t2), ("v3", t3),
    ])
    assert len(g) == 12
    assert all(g.degree(v) == 3 for v in g)
    assert nx.is_bipartite(g)
    cycles = four_cycles(g, left + ["v0", "v2"], right + ["v1", "v3"])
    assert len(cycles) == 2
    assert frozenset(("v0", "v1", t0, t1)) in cycles
    assert frozenset(("v0", "v1", "v2", "v3")) in cycles
    return h, g, left, right, (t0, t1, t2, t3)


def main():
    h, g, left, right, terminals = build_witness()
    t0, t1, t2, t3 = terminals
    x, y = sorted(h[t2])
    p = {t0, t2, x, y}
    f = h.subgraph(set(h) - p).copy()
    assert len(p) == 4
    assert f.degree(t1) == 1
    assert f.degree(t3) == 2
    assert all(f.degree(v) in (1, 2, 3) for v in f)
    degree_one = sum(f.degree(v) == 1 for v in f)
    degree_two = sum(f.degree(v) == 2 for v in f)
    assert degree_one == 1
    assert degree_two in (4, 6)
    weight = 8 * degree_one + 5 * degree_two + 4 * sum(f.degree(v) == 3 for v in f)
    n = len(h)
    assert weight <= 4 * n - 6
    gamma_f = min_dom_size(f, set(f))
    assert gamma_f <= (n - 2) // 3
    gamma_g = min_dom_size(g, set(g))
    assert gamma_g <= len(g) // 3
    print(f"PASS: |G|={len(g)}, exactly two C4s sharing v0-v1, gamma(G)={gamma_g}")
    print(f"PASS: |H|={n}, P={sorted(p)}, F degree counts: 1:{degree_one}, 2:{degree_two}, 3:{sum(f.degree(v)==3 for v in f)}")
    print(f"PASS: w(F)={weight} <= 4|H|-6={4*n-6}; exact gamma(F)={gamma_f}")


if __name__ == "__main__":
    main()
