#!/usr/bin/env python3
"""Exact standard-library checks of the new shape-(L) constructions.

Checks only the explicitly selected finite instances. The all-parameter
connectivity and orbit proofs are in shape-l-sharp-bounds-companion.md.
No numerical or probabilistic tests are used.
"""

from collections import Counter
from itertools import combinations
import json
from math import comb
from time import perf_counter


def build_line(q):
    vertices = [("U", c, i, j) for c in range(2)
                for i, j in combinations(range(q), 2)]
    vertices += [("W", i) for i in range(q)]
    edges = []
    for x, y in combinations(range(len(vertices)), 2):
        u, v = vertices[x], vertices[y]
        if u[0] == v[0] == "U":
            adjacent = u[1] == v[1] and bool(set(u[2:]) & set(v[2:]))
        elif u[0] == "U" and v[0] == "W":
            adjacent = v[1] in u[2:]
        else:
            adjacent = False
        if adjacent:
            edges.append((x, y))
    def relabel(p, swap):
        return [("U", c ^ swap, *sorted((p[i], p[j])))
                if label[0] == "U" else ("W", p[label[1]])
                for label in vertices
                for c, i, j in ([label[1:]] if label[0] == "U" else [(0, 0, 0)])]
    generators = []
    for i in range(q - 1):
        p = list(range(q))
        p[i], p[i + 1] = p[i + 1], p[i]
        generators.append(relabel(p, 0))
    generators.append(relabel(list(range(q)), 1))
    return vertices, edges, generators, 2 * (q - 1), q


def build_product(k):
    q = k + 2
    vertices = [("U", c, i, j) for c in range(k)
                for i in range(q) for j in range(k)]
    vertices += [("W", i) for i in range(q)]
    edges = []
    for x, y in combinations(range(len(vertices)), 2):
        u, v = vertices[x], vertices[y]
        if u[0] == v[0] == "U":
            adjacent = u[1] == v[1] and u[2] != v[2] and u[3] != v[3]
        elif u[0] == "U" and v[0] == "W":
            adjacent = u[2] == v[1]
        else:
            adjacent = False
        if adjacent:
            edges.append((x, y))
    generators = []
    for i in range(q - 1):
        def row(t):
            return i + 1 if t == i else i if t == i + 1 else t
        generators.append([("U", v[1], row(v[2]), v[3]) if v[0] == "U"
                           else ("W", row(v[1])) for v in vertices])
    for c in range(k):
        for j in range(k - 1):
            def column(t):
                return j + 1 if t == j else j if t == j + 1 else t
            generators.append([("U", v[1], v[2], column(v[3]))
                               if v[0] == "U" and v[1] == c else v
                               for v in vertices])
    for c in range(k - 1):
        def copy(t):
            return c + 1 if t == c else c if t == c + 1 else t
        generators.append([("U", copy(v[1]), v[2], v[3]) if v[0] == "U" else v
                           for v in vertices])
    return vertices, edges, generators, k * k, q


def build_degree_twelve(_):
    vertices = [("U", c, i, j) for c in range(2)
                for i in range(4) for j in range(3)]
    vertices += [("W", i, j) for i, j in combinations(range(4), 2)]
    edges = []
    for x, y in combinations(range(len(vertices)), 2):
        u, v = vertices[x], vertices[y]
        if u[0] == v[0] == "U":
            adjacent = u[1] == v[1] and u[2] != v[2]
        elif u[0] == "U" and v[0] == "W":
            adjacent = u[2] in v[1:]
        else:
            adjacent = False
        if adjacent:
            edges.append((x, y))
    generators = []
    for i in range(3):
        def part(t):
            return i + 1 if t == i else i if t == i + 1 else t
        generators.append([("U", v[1], part(v[2]), v[3]) if v[0] == "U"
                           else ("W", *sorted((part(v[1]), part(v[2]))))
                           for v in vertices])
    for c in range(2):
        for i in range(4):
            for j in range(2):
                def position(t):
                    return j + 1 if t == j else j if t == j + 1 else t
                generators.append([("U", c, i, position(v[3]))
                                   if v[0] == "U" and v[1:3] == (c, i)
                                   else v for v in vertices])
    generators.append([("U", 1 - v[1], v[2], v[3]) if v[0] == "U" else v
                       for v in vertices])
    return vertices, edges, generators, 12, 6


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


def verify(kind, parameter, builder):
    start = perf_counter()
    vertices, edges, generators, degree, target = builder(parameter)
    n = len(vertices)
    index = {v: i for i, v in enumerate(vertices)}
    if len(index) != n:
        raise ValueError("duplicate vertex labels")
    edge_index = {e: i for i, e in enumerate(edges)}
    adj = [0] * n
    for u, v in edges:
        adj[u] |= 1 << v
        adj[v] |= 1 << u
    if any(neighbors.bit_count() != degree for neighbors in adj):
        raise ValueError("degree failure")

    vertex_orbits, edge_orbits = Orbits(n), Orbits(len(edges))
    for labels in generators:
        p = [index[v] for v in labels]
        if sorted(p) != list(range(n)):
            raise ValueError("generator not a permutation")
        for i in range(n):
            vertex_orbits.union(i, p[i])
        for i, (u, v) in enumerate(edges):
            image = tuple(sorted((p[u], p[v])))
            if image not in edge_index:
                raise ValueError("generator not an automorphism")
            edge_orbits.union(i, edge_index[image])
    if len(vertex_orbits.sizes()) != 2 or len(edge_orbits.sizes()) != 2:
        raise ValueError("unexpected subgroup orbit counts")

    triangles = {"U": set(), "W": set()}
    for v in range(n):
        twice = sum((adj[v] & adj[u]).bit_count()
                    for u in range(n) if (adj[v] >> u) & 1)
        if twice % 2:
            raise ValueError("triangle parity failure")
        triangles[vertices[v][0]].add(twice // 2)
    if triangles["U"] & triangles["W"]:
        raise ValueError("triangle invariant did not separate full vertex orbits")

    full = (1 << n) - 1
    hubs = sum(1 << i for i, v in enumerate(vertices) if v[0] == "W")
    upper_components = components(adj, full ^ hubs)
    if hubs.bit_count() != target or len(upper_components) < 2:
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
        "construction": kind,
        "parameter": parameter,
        "vertices": n,
        "edges": len(edges),
        "degree": degree,
        "connectivity": target,
        "generator_count": len(generators),
        "subgroup_vertex_orbit_sizes": vertex_orbits.sizes(),
        "subgroup_edge_orbit_sizes": edge_orbits.sizes(),
        "triangles_at_U": sorted(triangles["U"]),
        "triangles_at_W": sorted(triangles["W"]),
        "hub_deletion_component_sizes": upper_components,
        "checked_cuts_by_size": cut_counts,
        "total_checked_cuts": sum(cut_counts),
        "elapsed_seconds": round(perf_counter() - start, 3),
        "result": "PASS",
    }


if __name__ == "__main__":
    results = []
    for q in (3, 4, 5, 6):
        results.append(verify("two-line-graphs", q, build_line))
    results.append(verify("categorical-product-blocks", 3, build_product))
    results.append(verify("two-four-partite-blocks", 12, build_degree_twelve))
    print(json.dumps({"cases": results, "all_cases_pass": True}, indent=2))
