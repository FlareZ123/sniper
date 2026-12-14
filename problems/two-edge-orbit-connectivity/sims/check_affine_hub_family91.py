#!/usr/bin/env python3
"""Literal F4 affine-hub witness, exact generators, and path orbit certificates.

Imports only the accompanying standard-library graph-checking primitives.
"""

import hashlib
import json
from check_two_matching_families91 import (
    connected_components, internally_disjoint_paths, orbits,
)


def mul(a, b):
    # F2[x]/(x^2+x+1); binary coefficients, x represented by2.
    value = 0
    while b:
        if b & 1:
            value ^= a
        b >>= 1
        a <<= 1
        if a & 4:
            a ^= 7
    assert 0 <= value < 4
    return value


def verify(t=13):
    q, p, c = 4, 3, 12
    assert t > c
    atoms = [1, 2, 3]
    hubs = [(a, b) for a in range(1, q) for b in range(q)]
    core_count = p * q * t
    n = core_count + len(hubs)
    adj = [set() for _ in range(n)]

    def core(i, y, j):
        return (atoms.index(i) * q + y) * t + j

    def hub(a, b):
        return core_count + hubs.index((a, b))

    def edge(u, v):
        assert u != v
        adj[u].add(v)
        adj[v].add(u)

    for i in atoms:
        for y in range(q):
            for j in range(t):
                u = core(i, y, j)
                for yy in range(y + 1, q):
                    for jj in range(t):
                        if j != jj:
                            edge(u, core(i, yy, jj))
                for a in range(1, q):
                    edge(u, hub(a, y ^ mul(a, i)))

    assert all(len(row) == p * t for row in adj)
    triangles = [sum(v in adj[w] for v in adj[u] for w in adj[u] if v < w)
                 for u in range(n)]
    triangle_count = p * (p - 1) * (t - 1) * (t - 2) // 2
    assert triangles[:core_count] == [triangle_count] * core_count
    assert triangles[core_count:] == [0] * c

    gens = []
    # Left translations and left nonzero scaling.
    for scale, shift in ((1, 1), (1, 2), (2, 0)):
        perm = list(range(n))
        for i in atoms:
            for y in range(q):
                for j in range(t):
                    perm[core(i, y, j)] = core(i, mul(scale, y) ^ shift, j)
        for a, b in hubs:
            perm[hub(a, b)] = hub(mul(scale, a), mul(scale, b) ^ shift)
        gens.append(perm)
    # Conjugation by x ->2x, cycling the three nonzero atom indices.
    perm = list(range(n))
    for i in atoms:
        for y in range(q):
            for j in range(t):
                perm[core(i, y, j)] = core(mul(2, i), mul(2, y), j)
    for a, b in hubs:
        perm[hub(a, b)] = hub(a, mul(2, b))
    gens.append(perm)
    # Full column action in one atom; conjugation supplies the others.
    for columns in ([*range(1, t), 0], [1, 0, *range(2, t)]):
        perm = list(range(n))
        for y in range(q):
            for j in range(t):
                perm[core(1, y, j)] = core(1, y, columns[j])
        gens.append(perm)
    for g in gens:
        assert sorted(g) == list(range(n))
        assert all((v in adj[u]) == (g[v] in adj[g[u]])
                   for u in range(n) for v in range(u + 1, n))

    vo = orbits(range(n), gens, lambda g, x: g[x])
    edges = [(u, v) for u in range(n) for v in sorted(adj[u]) if u < v]
    eo = orbits(edges, gens, lambda g, e: tuple(sorted((g[e[0]], g[e[1]]))))
    assert sorted(map(len, vo)) == [c, core_count]
    assert sorted(map(len, eo)) == [p * core_count, p * core_count * (t - 1) // 2]
    cut = list(range(core_count, n))
    components = connected_components(adj, cut)
    assert sorted(map(len, components)) == [q * t] * p
    twins = [(u, v) for u in cut for v in cut if u < v and adj[u] == adj[v]]
    assert not twins

    nonedges = [(u, v) for u in range(n) for v in range(u + 1, n) if v not in adj[u]]
    pair_orbits = orbits(nonedges, gens,
                         lambda g, e: tuple(sorted((g[e[0]], g[e[1]]))))
    stream = hashlib.sha256()
    reports = []
    for orbit in pair_orbits:
        u, v = min(orbit)
        paths = internally_disjoint_paths(adj, u, v, count=c)
        stream.update((json.dumps([u, v, paths], separators=(",", ":")) + "\n").encode())
        reports.append({"representative": [u, v], "orbit_size": len(orbit),
                        "validated_paths": len(paths),
                        "maximum_path_length_edges": max(len(path) - 1 for path in paths)})
    return {"q": q, "p": p, "T": t, "vertices": n, "edges": len(edges),
            "degree": p * t, "connectivity": c,
            "triangle_counts": {"core": triangle_count, "hub": 0},
            "vertex_orbit_sizes": sorted(map(len, vo)),
            "edge_orbit_sizes": sorted(map(len, eo)), "verified_generators": len(gens),
            "hub_twin_pairs": twins, "hub_cut_components": sorted(map(len, components)),
            "nonadjacent_pairs_covered": len(nonedges),
            "nonadjacent_pair_orbit_certificates": reports,
            "path_certificate_stream_sha256": stream.hexdigest()}


if __name__ == "__main__":
    print(json.dumps({"scope": "Literal finite witness; all-pair connectivity via verified group orbits",
                      "result": verify()}, indent=2, sort_keys=True))
