#!/usr/bin/env python3
"""Exact literal replay of the 128-vertex, degree-15 eight-route certificate.

Reads the six finite path packs from ShapeL128Witness91.lean, verifies their
meaning, then transports them to every unordered nonadjacent vertex pair.
Every pair receives eight paths with pairwise disjoint interiors.  Thus seven
arbitrary deleted vertices cannot block all paths if the endpoints survive.
No random search, graph library, connectivity oracle, or floating point.
"""
from __future__ import annotations

import hashlib
import json
from pathlib import Path
import re
from collections import Counter, deque

HERE = Path(__file__).resolve().parent
SOURCE = HERE / "ShapeL128Witness91.lean"
N = 128
BASE_PAIRS = [(0, 1), (0, 3), (0, 24), (0, 27), (0, 121), (120, 121)]


def decode(v: int):
    return (v // 24, v % 24 // 3, v % 3) if v < 120 else (v - 120,)


def core(c: int, r: int, j: int) -> int:
    assert 0 <= c < 5 and 0 <= r < 8 and 0 <= j < 3
    return 24 * c + 3 * r + j


def adjacent(x: int, y: int) -> bool:
    if x < 120 and y < 120:
        c, r, j = decode(x)
        d, s, k = decode(y)
        return c == d and r != s and j != k
    if x < 120 <= y:
        return decode(x)[1] == y - 120
    if y < 120 <= x:
        return decode(y)[1] == x - 120
    return False


def read_packs():
    text = SOURCE.read_text()
    result = []
    for number in range(6):
        section = text.split(f"def base{number} : Fin 8 → List Vertex\n", 1)[1]
        section = section.split(f"theorem base{number}_certificate", 1)[0]
        rows = re.findall(r"\| ⟨(\d+), _⟩ => \[(.*?)\]", section)
        assert [int(i) for i, _ in rows] == list(range(8))
        paths = []
        for _, body in rows:
            entries = re.findall(r"\(Vertex\.(core|hub) ([0-9 ]+)\)", body)
            path = []
            for kind, args in entries:
                args = [int(x) for x in args.split()]
                path.append(core(*args) if kind == "core" else 120 + args[0])
            # Refuse silently skipped non-vertex syntax in the literal list.
            residue = re.sub(r"\(Vertex\.(?:core|hub) [0-9 ]+\)", "", body)
            assert set(residue) <= {",", " "}, (number, residue)
            paths.append(path)
        result.append(paths)
    return result


def swap(a, b):
    return lambda x: b if x == a else a if x == b else x


def two_points(p, q, a, b):
    assert p != q and a != b
    g = swap(p, a)
    h = swap(g(q), b)
    return lambda x: h(g(x))


def lift(sigma, tau, rho, v):
    if v >= 120:
        return 120 + tau(v - 120)
    c, r, j = decode(v)
    return core(sigma(c), tau(r), rho(c)(j))


def transported_pack(x, y, packs):
    assert x < y and not adjacent(x, y)
    if x >= 120:
        kind = 5
        sigma = lambda c: c
        tau = two_points(0, 1, x - 120, y - 120)
        rho = lambda c: lambda j: j
    elif y >= 120:
        kind = 4
        c, r, j = decode(x)
        sigma = swap(0, c)
        tau = two_points(0, 1, r, y - 120)
        rho = lambda e: swap(0, j)
    else:
        c, r, j = decode(x)
        d, s, k = decode(y)
        if c == d:
            sigma = swap(0, c)
            if r == s:
                kind = 0
                tau = swap(0, r)
                rho = lambda e: two_points(0, 1, j, k)
            else:
                assert j == k
                kind = 1
                tau = two_points(0, 1, r, s)
                rho = lambda e: swap(0, j)
        else:
            kind = 2 if r == s else 3
            sigma = two_points(0, 1, c, d)
            tau = swap(0, r) if r == s else two_points(0, 1, r, s)
            rho = lambda e: swap(0, j) if e == 0 else swap(0, k)
    f = lambda v: lift(sigma, tau, rho, v)
    assert f(BASE_PAIRS[kind][0]) == x and f(BASE_PAIRS[kind][1]) == y
    return kind, [[f(v) for v in p] for p in packs[kind]]


def check_pack(x, y, paths):
    assert len(paths) == 8
    used = set()
    for p in paths:
        assert all(0 <= v < N and v not in (x, y) for v in p)
        assert len(set(p)) == len(p)
        assert not used.intersection(p)
        used.update(p)
        whole = [x] + p + [y]
        assert all(adjacent(a, b) for a, b in zip(whole, whole[1:]))


def generators():
    result = []
    for c in range(4):
        result.append([lift(swap(c, c + 1), lambda r: r, lambda e: lambda j: j, v) for v in range(N)])
    for r in range(7):
        result.append([lift(lambda c: c, swap(r, r + 1), lambda e: lambda j: j, v) for v in range(N)])
    for c in range(5):
        for j in range(2):
            result.append([lift(lambda e: e, lambda r: r, lambda e: swap(j, j + 1) if e == c else lambda k: k, v) for v in range(N)])
    return result


def orbits(items, perms, action):
    unseen = set(items)
    sizes = []
    while unseen:
        first = min(unseen)
        unseen.remove(first)
        q = deque([first])
        size = 0
        while q:
            a = q.popleft()
            size += 1
            for perm in perms:
                b = action(perm, a)
                if b in unseen:
                    unseen.remove(b)
                    q.append(b)
        sizes.append(size)
    return sorted(sizes)


def main():
    packs = read_packs()
    for (x, y), paths in zip(BASE_PAIRS, packs):
        check_pack(x, y, paths)
    vertices = list(range(N))
    assert all(not adjacent(v, v) for v in vertices)
    assert all(adjacent(x, y) == adjacent(y, x) for x in vertices for y in vertices)
    degrees = Counter(sum(adjacent(x, y) for y in vertices) for x in vertices)
    assert degrees == Counter({15: 128})
    edges = [(x, y) for x in vertices for y in range(x + 1, N) if adjacent(x, y)]
    triangles = [sum(adjacent(x, y) and adjacent(x, z) and adjacent(y, z)
                     for y in vertices for z in range(y + 1, N)) for x in vertices]
    assert triangles == [42] * 120 + [0] * 8
    digest = hashlib.sha256()
    kinds = Counter()
    paths_checked = 0
    max_edges = 0
    for x in vertices:
        for y in range(x + 1, N):
            if adjacent(x, y):
                continue
            kind, paths = transported_pack(x, y, packs)
            check_pack(x, y, paths)
            kinds[kind] += 1
            paths_checked += 8
            max_edges = max(max_edges, *(len(p) + 1 for p in paths))
            digest.update((json.dumps([x, y, paths], separators=(",", ":")) + "\n").encode())
    assert sum(kinds.values()) == 7168 and paths_checked == 57344
    # The eight deleted hubs leave exactly the five original core copies.
    unseen = set(range(120))
    sizes = []
    while unseen:
        first = min(unseen)
        unseen.remove(first)
        q = deque([first])
        size = 0
        while q:
            x = q.popleft()
            size += 1
            for y in list(unseen):
                if adjacent(x, y):
                    unseen.remove(y)
                    q.append(y)
        sizes.append(size)
    assert sorted(sizes) == [24] * 5
    perms = generators()
    for perm in perms:
        assert sorted(perm) == vertices
        assert all(adjacent(perm[x], perm[y]) for x, y in edges)
    vertex_orbits = orbits(vertices, perms, lambda p, x: p[x])
    edge_orbits = orbits(edges, perms, lambda p, e: tuple(sorted((p[e[0]], p[e[1]]))))
    assert vertex_orbits == [8, 120] and edge_orbits == [120, 840]
    # Full automorphisms preserve triangle counts, so the two vertex classes
    # cannot merge. This subgroup's two edge orbits have different endpoint
    # classes, so the full automorphism group also has exactly these two.
    result = {
        "status": "pass",
        "source": SOURCE.name,
        "source_sha256": hashlib.sha256(SOURCE.read_bytes()).hexdigest(),
        "vertices": 128,
        "degree": 15,
        "edges": len(edges),
        "base_packs": 6,
        "nonadjacent_unordered_pairs": sum(kinds.values()),
        "paths_checked": paths_checked,
        "paths_per_pair": 8,
        "max_path_edges": max_edges,
        "pair_type_counts": dict(sorted(kinds.items())),
        "stream_sha256": digest.hexdigest(),
        "deleted_hubs": list(range(120, 128)),
        "remaining_component_sizes": sorted(sizes),
        "automorphism_generators": len(perms),
        "subgroup_vertex_orbit_sizes": vertex_orbits,
        "subgroup_edge_orbit_sizes": edge_orbits,
        "core_triangle_count": 42,
        "hub_triangle_count": 0,
        "scope": "Literal 128-vertex witness. Universal atom/lower-bound theorem remains analytic.",
    }
    print(json.dumps(result, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
