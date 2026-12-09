#!/usr/bin/env python3
"""Exact certificates for three-marked-root relative shelling obstructions.

Run without arguments for the 13-vertex winding-one example and the 19-vertex
coprime-degree (2,3) example.  The family constructor accepts any p,q >= 2.
Only integer arithmetic, combinatorial link tests, and exact shelling tests
are used.  SymPy supplies an exact Smith form over ZZ.
"""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import combinations
from math import gcd
from pathlib import Path
import json
import sympy as sp
from sympy.matrices.normalforms import smith_normal_form

ROOTS = frozenset((0, 1, 2))


def key(face):
    return tuple(sorted(face))


def orientation(face):
    inversions = sum(face[i] > face[j] for i in range(len(face))
                     for j in range(i + 1, len(face)))
    return -1 if inversions % 2 else 1


def boundary(chain):
    result = defaultdict(int)
    for face, coefficient in chain.items():
        for i in range(len(face)):
            result[face[:i] + face[i + 1:]] += coefficient * (-1) ** i
    return {f: c for f, c in result.items() if c}


def connected(vertices, edges):
    vertices = set(vertices)
    if not vertices:
        return False
    adjacency = {v: set() for v in vertices}
    for u, v in edges:
        adjacency[u].add(v)
        adjacency[v].add(u)
    seen = {next(iter(vertices))}
    queue = list(seen)
    while queue:
        u = queue.pop()
        for v in adjacency[u] - seen:
            seen.add(v)
            queue.append(v)
    return seen == vertices


def check_shelling(order):
    old = {()}
    for index, face in enumerate(order):
        intersection = {s for size in (1, 2, 3)
                        for s in combinations(face, size) if s in old}
        if index:
            maximal = {s for s in intersection
                       if not any(set(s) < set(t) for t in intersection)}
            assert maximal and all(len(s) == 2 for s in maximal)
        for size in (1, 2, 3):
            old.update(combinations(face, size))


def build_mapping_disks(walks, bridges=()):
    """walks are cyclic root-label walks; bridges join initial outside vertices.

    A bridge (j,k,r) adds triangles w z_j,0 z_k,0 and r z_j,0 z_k,0.
    For the displayed family both initial root labels are r=0.
    """
    n = 4 + sum(map(len, walks))
    w, next_vertex = n - 1, 3
    facets, pieces, outside_cycles = set(), [], []
    for walk in walks:
        assert len(walk) >= 3
        zs = tuple(range(next_vertex, next_vertex + len(walk)))
        outside_cycles.append(zs)
        next_vertex += len(walk)
        chain = defaultdict(int)
        for i, z in enumerate(zs):
            z1 = zs[(i + 1) % len(zs)]
            r, r1 = walk[i], walk[(i + 1) % len(walk)]
            assert r in ROOTS and r1 in ROOTS and r != r1
            for f, c in (((w, z, z1), 1), ((r, z, z1), -1),
                         ((r, r1, z1), 1)):
                assert len(set(f)) == 3
                facets.add(key(f))
                chain[key(f)] += c * orientation(f)
        pieces.append(dict(chain))
    for j, k, r in bridges:
        u, v = outside_cycles[j][0], outside_cycles[k][0]
        assert walks[j][0] == walks[k][0] == r
        facets.update((key((w, u, v)), key((r, u, v))))
    facets = sorted(facets)
    # Connected-edge traversal of the graph coned by the root-free block.
    remaining = {f for f in facets if not (set(f) & ROOTS)}
    a_order, known = [], set()
    while remaining:
        choices = [f for f in remaining
                   if not a_order or bool((set(f) - {w}) & known)]
        assert choices, "The root-free base graph is disconnected"
        f = min(choices)
        a_order.append(f)
        known.update(set(f) - {w})
        remaining.remove(f)
    return {"n": n, "w": w, "walks": walks, "facets": facets,
            "pieces": pieces, "outside_cycles": outside_cycles,
            "A_shelling": a_order}


def coprime_family(p, q):
    assert p >= 2 and q >= 2
    return build_mapping_disks([tuple(i % 3 for i in range(3 * p)),
                               tuple(i % 3 for i in range(3 * q))],
                              [(0, 1, 0)])


def complete_outside(example):
    result = dict(example)
    outside = sorted(set(range(example["n"])) - ROOTS)
    a_order = list(combinations(outside, 3))
    result["A_shelling"] = a_order
    result["facets"] = sorted(set(example["facets"]) | set(a_order))
    return result


def exact_relative_extension(facets, a_facets, edge_ix):
    """Exact root-introduction search, independent of the graph criterion.

    Once the root set is fixed, every legal facet has at least two old edges.
    Adding all of them is monotone.  Branch only on which legal facet first
    introduces each of at most three roots.  An introducing facet is legal
    exactly when it introduces one root and its opposite edge is old.
    """
    root_masks = [sum(1 << v for v in f if v in ROOTS) for f in facets]
    edge_masks = [sum(1 << edge_ix[e] for e in combinations(f, 2))
                  for f in facets]
    a_used = sum(1 << i for i, f in enumerate(facets) if f in a_facets)
    a_edges = 0
    for i, mask in enumerate(edge_masks):
        if a_used >> i & 1:
            a_edges |= mask
    full = (1 << len(facets)) - 1

    @lru_cache(None)
    def search(roots, old_edges, used):
        changed = True
        while changed:
            changed = False
            for i, mask in enumerate(edge_masks):
                if used >> i & 1 or root_masks[i] & ~roots:
                    continue
                if (mask & old_edges).bit_count() >= 2:
                    used |= 1 << i
                    old_edges |= mask
                    changed = True
        if used == full:
            return True
        for i, f in enumerate(facets):
            if used >> i & 1:
                continue
            new = root_masks[i] & ~roots
            if new.bit_count() != 1:
                continue
            v = new.bit_length() - 1
            opposite = tuple(x for x in f if x != v)
            if old_edges >> edge_ix[opposite] & 1:
                if search(roots | new, old_edges | edge_masks[i], used | (1 << i)):
                    return True
        return False

    return search(0, a_edges, a_used), search.cache_info().currsize


def verify(example, expected_h2):
    n, facets = example["n"], example["facets"]
    edges = sorted({e for f in facets for e in combinations(f, 2)})
    edge_ix = {e: i for i, e in enumerate(edges)}
    assert set(v for f in facets for v in f) == set(range(n))
    assert connected(range(n), edges)
    assert key(ROOTS) not in facets
    assert all(e in edge_ix for e in combinations(sorted(ROOTS), 2))
    links = {}
    for v in range(n):
        le = sorted({tuple(u for u in f if u != v) for f in facets if v in f})
        lv = {u for e in le for u in e}
        assert connected(lv, le)
        links[v] = {"vertices": len(lv), "edges": len(le), "connected": True}
    edge_degrees = Counter(e for f in facets for e in combinations(f, 2))
    assert min(edge_degrees.values()) >= 2
    a_facets = {f for f in facets if not (set(f) & ROOTS)}
    a_order = example["A_shelling"]
    assert set(a_order) == a_facets and len(a_order) == len(a_facets)
    check_shelling(a_order)
    for f in facets:
        outside = set(f) - ROOTS
        assert any(outside <= set(a) for a in a_facets)

    d2 = sp.zeros(len(edges), len(facets))
    for j, f in enumerate(facets):
        for i in range(3):
            d2[edge_ix[f[:i] + f[i + 1:]], j] = (-1) ** i
    smith = smith_normal_form(d2, domain=sp.ZZ)
    nonzero_diagonal = [int(smith[i, i]) for i in range(min(smith.shape))
                        if smith[i, i]]
    rank = len(nonzero_diagonal)
    assert all(abs(c) == 1 for c in nonzero_diagonal)
    assert len(edges) - n + 1 - rank == 0
    assert len(facets) - rank == expected_h2

    root_boundary = {(0, 1): 1, (1, 2): 1, (0, 2): -1}
    windings = []
    for piece in example["pieces"]:
        image = boundary(piece)
        winding = image.get((0, 1), 0)
        assert image == {e: winding * c for e, c in root_boundary.items()}
        windings.append(winding)
    assert gcd(*windings) == 1

    states, gamma = set(), []
    for f in facets:
        rs, os = sorted(set(f) & ROOTS), sorted(set(f) - ROOTS)
        if len(rs) == 1:
            u, v = (rs[0], os[0]), (rs[0], os[1])
            states.update((u, v))
            gamma.append((u, v, None, f))
        elif len(rs) == 2:
            u, v = (rs[0], os[0]), (rs[1], os[0])
            states.update((u, v))
            gamma.append((u, v, tuple(rs), f))
    assert connected(states, [(u, v) for u, v, _, _ in gamma])
    omitted = {}
    for label in combinations(sorted(ROOTS), 2):
        adjacency = {s: set() for s in states}
        for u, v, color, _ in gamma:
            if color != label:
                adjacency[u].add(v)
                adjacency[v].add(u)
        components, sizes = {}, []
        for s in sorted(states):
            if s in components:
                continue
            k, queue, count = len(sizes), [s], 0
            components[s] = k
            while queue:
                u = queue.pop()
                count += 1
                for v in adjacency[u]:
                    if v not in components:
                        components[v] = k
                        queue.append(v)
            sizes.append(count)
        internal = sum(components[u] == components[v]
                       for u, v, color, _ in gamma if color == label)
        assert internal == 0
        omitted[str(label)] = {"component_sizes": sorted(sizes),
                               "internal_omitted_edges": internal}
    relative_shellable, search_states = exact_relative_extension(facets, a_facets, edge_ix)
    assert relative_shellable is False
    cycle = None
    if expected_h2 and len(example["pieces"]) == 2:
        p, q = windings
        chain0, chain1 = example["pieces"]
        cycle = {f: q * chain0.get(f, 0) - p * chain1.get(f, 0) for f in facets}
        assert not boundary(cycle)
        assert gcd(*cycle.values()) == 1
        assert 1 not in {abs(c) for c in cycle.values()}
    summary = {
        "vertices": n, "edges": len(edges), "facets": len(facets),
        "root_free_facets": len(a_facets), "root_free_shelling_verified": True,
        "all_nonroot_faces_covered": True, "all_vertex_links_connected": True,
        "edge_degree_distribution": dict(sorted(Counter(edge_degrees.values()).items())),
        "boundary2_rank_Z": rank,
        "smith_nonzero_diagonal_absolute_values": sorted({abs(c) for c in nonzero_diagonal}),
        "H1_Z": 0, "H2_Z_rank": expected_h2, "CM_over_every_field": True,
        "incidence_states": len(states), "incidence_edges": len(gamma),
        "cycle_windings": windings, "winding_gcd": gcd(*windings),
        "omitted_color_test": omitted, "exact_A_relative_shellable": False,
        "introduction_search_states": search_states,
        "global_nonshellability_certificate": (
            "H2=0 and no free edge" if not expected_h2 else
            "primitive H2 generator has no triangle coefficient of absolute value 1" if cycle is not None
            else "exact global omitted-color criterion fails"),
    }
    if cycle is not None:
        summary["primitive_H2_absolute_coefficients"] = sorted({abs(c) for c in cycle.values()})
    result = {"summary": summary, "root_walks": example["walks"], "facets": facets,
              "A_shelling": a_order, "vertex_links": links}
    if cycle is not None:
        result["primitive_H2_cycle"] = [[list(f), c] for f, c in cycle.items()]
    return result


if __name__ == "__main__":
    winding_one = build_mapping_disks([(0, 1, 2, 0, 1, 2, 0, 2, 1)])
    examples = {
        "winding_one_13": verify(winding_one, 0),
        "coprime_2_3_19": verify(coprime_family(2, 3), 1),
        "winding_one_13_complete_outside": verify(complete_outside(winding_one), 84),
    }
    report = {"sympy_version": sp.__version__, "examples": examples}
    output = Path(__file__).with_suffix(".json")
    output.write_text(json.dumps(report, indent=2) + "\n")
    print(json.dumps({"sympy_version": sp.__version__,
                      **{k: v["summary"] for k, v in examples.items()}}, indent=2))
