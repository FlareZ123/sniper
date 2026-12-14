#!/usr/bin/env python3
"""Exact finite checks for the cycle-layer Mader-bound construction.

Uses only the Python standard library. The all-parameter proof is in
mader-divisible-three-construction.md; finite checks do not replace it.
"""

from collections import Counter
from itertools import combinations
from math import comb
from time import perf_counter
import json


class Orbits:
    def __init__(self, n):
        self.parent = list(range(n))

    def find(self, i):
        while self.parent[i] != i:
            self.parent[i] = self.parent[self.parent[i]]
            i = self.parent[i]
        return i

    def union(self, i, j):
        i, j = self.find(i), self.find(j)
        if i != j:
            self.parent[j] = i

    def sizes(self):
        return sorted(Counter(self.find(i) for i in range(len(self.parent))).values())


def components(adj, alive):
    result = []
    while alive:
        reach = todo = alive & -alive
        while todo:
            low = todo & -todo
            todo ^= low
            fresh = adj[low.bit_length() - 1] & alive & ~reach
            reach |= fresh
            todo |= fresh
        result.append(reach.bit_count())
        alive &= ~reach
    return sorted(result)


def connected(adj, alive):
    if not alive:
        return False
    reach = todo = alive & -alive
    while todo:
        low = todo & -todo
        todo ^= low
        fresh = adj[low.bit_length() - 1] & alive & ~reach
        reach |= fresh
        if reach == alive:
            return True
        todo |= fresh
    return reach == alive


def verify(a, cycle_length=4):
    start = perf_counter()
    if a < 3 or cycle_length < 4:
        raise ValueError("the theorem requires a >= 3 and cycle_length >= 4")
    vertices = [(i, j) for i in range(cycle_length) for j in range(a)]
    n = len(vertices)
    index = {v: i for i, v in enumerate(vertices)}
    edges = [(u, v) for u, v in combinations(range(n), 2)
             if vertices[u][1] != vertices[v][1]
             and (vertices[u][0] - vertices[v][0]) % cycle_length in (0, 1, cycle_length - 1)]
    edge_index = {e: i for i, e in enumerate(edges)}
    adj = [0] * n
    for u, v in edges:
        adj[u] |= 1 << v
        adj[v] |= 1 << u
    degree, target = 3 * (a - 1), 2 * a
    if any(neighbors.bit_count() != degree for neighbors in adj):
        raise ValueError("degree failure")

    generators = [[((i + 1) % cycle_length, j) for i, j in vertices],
                  [((-i) % cycle_length, j) for i, j in vertices]]
    for c in range(a - 1):
        p = list(range(a))
        p[c], p[c + 1] = p[c + 1], p[c]
        generators.append([(i, p[j]) for i, j in vertices])
    vertex_orbits, edge_orbits = Orbits(n), Orbits(len(edges))
    for labels in generators:
        p = [index[v] for v in labels]
        if sorted(p) != list(range(n)):
            raise ValueError("generator is not a permutation")
        for i in range(n):
            vertex_orbits.union(i, p[i])
        for i, (u, v) in enumerate(edges):
            image = tuple(sorted((p[u], p[v])))
            if image not in edge_index:
                raise ValueError("generator is not an automorphism")
            edge_orbits.union(i, edge_index[image])
    if vertex_orbits.sizes() != [n]:
        raise ValueError("subgroup is not vertex-transitive")
    expected_orbits = [cycle_length * a * (a - 1) // 2,
                       cycle_length * a * (a - 1)]
    if edge_orbits.sizes() != expected_orbits:
        raise ValueError("unexpected edge orbit sizes")

    common = {"within_layer": set(), "consecutive_layers": set()}
    for u, v in edges:
        kind = "within_layer" if vertices[u][0] == vertices[v][0] else "consecutive_layers"
        common[kind].add((adj[u] & adj[v]).bit_count())
    if common != {"within_layer": {3 * (a - 2)}, "consecutive_layers": {2 * (a - 2)}}:
        raise ValueError("common-neighbor invariant failure")
    if common["within_layer"] & common["consecutive_layers"]:
        raise ValueError("full-group edge orbits were not separated")

    full = (1 << n) - 1
    upper_cut = sum(1 << v for v, (i, _) in enumerate(vertices) if i in (0, 2))
    upper_components = components(adj, full ^ upper_cut)
    if upper_cut.bit_count() != target or upper_components != [a, (cycle_length - 3) * a]:
        raise ValueError("explicit upper cut failure")
    cut_counts = []
    for r in range(target):
        checked = 0
        for cut in combinations(range(n), r):
            mask = sum(1 << v for v in cut)
            if not connected(adj, full ^ mask):
                raise ValueError(f"lower bound failure at cut {cut}")
            checked += 1
        if checked != comb(n, r):
            raise ValueError("incomplete cut enumeration")
        cut_counts.append(checked)
    return {
        "parameter_a": a,
        "cycle_length": cycle_length,
        "vertices": n,
        "edges": len(edges),
        "degree": degree,
        "connectivity": target,
        "generator_count": len(generators),
        "subgroup_vertex_orbit_sizes": vertex_orbits.sizes(),
        "subgroup_edge_orbit_sizes": edge_orbits.sizes(),
        "edge_common_neighbor_counts": {k: sorted(v) for k, v in common.items()},
        "two_layer_deletion_component_sizes": upper_components,
        "checked_cuts_by_size": cut_counts,
        "total_checked_cuts": sum(cut_counts),
        "elapsed_seconds": round(perf_counter() - start, 3),
        "result": "PASS",
    }


if __name__ == "__main__":
    print(json.dumps({"cases": [verify(a, cycle_length) for a, cycle_length
                                 in ((3, 4), (4, 4), (5, 4), (3, 5), (3, 6))],
                      "all_cases_pass": True}, indent=2))
