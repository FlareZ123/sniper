#!/usr/bin/env python3
"""Exact classification of pairs of tetrahedral designs on six hubs.

Each minimum-order degree-12, connectivity-six graph has two
K_(3,3,3,3) cores.  A core's four rows carry the four star triples of a
tetrahedral design on the six hubs, with three clones in each row.
The mathematical reduction to this form is separate.  This script
enumerates all 30 labeled designs and all 720 hub permutations, so its
automorphism and compatibility checks have no search truncation.
"""

from collections import Counter
from itertools import combinations, permutations
import json


HUBS = tuple(combinations(range(4), 2))
PERMS = tuple(permutations(range(6)))
BASE = tuple(sorted(sum(1 << i for i, e in enumerate(HUBS) if v in e)
                    for v in range(4)))


def move_mask(mask, perm):
    return sum(1 << perm[i] for i in range(6) if mask & (1 << i))


def move_design(design, perm):
    return tuple(sorted(move_mask(mask, perm) for mask in design))


def orbit_partition(items, actions, move):
    items = set(items)
    answer = []
    while items:
        seed = min(items)
        orbit = {move(seed, action) for action in actions}
        assert seed in orbit and orbit <= items
        answer.append(sorted(orbit))
        items -= orbit
    return answer


def pair_actions(first, second):
    designs = (first, second)
    return tuple((perm, swap) for perm in PERMS for swap in (0, 1)
                 if all(move_design(designs[i], perm) == designs[i ^ swap]
                        for i in (0, 1)))


def pair_profile(second):
    designs = (BASE, second)
    actions = pair_actions(*designs)
    rows = [(i, mask) for i in (0, 1) for mask in designs[i]]
    internal = [(i, a, b) for i in (0, 1)
                for a, b in combinations(designs[i], 2)]
    flags = [(i, mask, h) for i, mask in rows
             for h in range(6) if mask & (1 << h)]
    hub_orbits = orbit_partition(range(6), actions, lambda h, g: g[0][h])
    row_orbits = orbit_partition(rows, actions,
                                lambda row, g: (row[0] ^ g[1], move_mask(row[1], g[0])))

    def move_internal(edge, action):
        i, a, b = edge
        perm, swap = action
        a, b = sorted((move_mask(a, perm), move_mask(b, perm)))
        return (i ^ swap, a, b)

    edge_orbits = orbit_partition(internal, actions, move_internal)
    flag_orbits = orbit_partition(flags, actions,
                                 lambda f, g: (f[0] ^ g[1], move_mask(f[1], g[0]), g[0][f[2]]))
    signature = tuple(tuple(sorted(map(len, x)))
                      for x in (hub_orbits, row_orbits, edge_orbits, flag_orbits))
    return {
        "design": list(second),
        "common_star_labels": len(set(BASE) & set(second)),
        "common_design_stabilizer_order": sum(swap == 0 for _, swap in actions),
        "induced_automorphism_order": len(actions),
        "orbit_sizes_hubs_rows_internal_pairs_flags": signature,
        "full_shape_L": signature == ((6,), (8,), (12,), (24,)),
    }


def literal_graph(first, second):
    rows = [(i, mask, clone) for i, design in enumerate((first, second))
            for mask in design for clone in range(3)]
    vertices = rows + [(2, h, 0) for h in range(6)]
    adjacency = [set() for _ in vertices]
    for x, y in combinations(range(len(vertices)), 2):
        a, b = vertices[x], vertices[y]
        if a[0] < 2 and b[0] < 2:
            joined = a[0] == b[0] and a[1] != b[1]
        elif a[0] < 2 and b[0] == 2:
            joined = bool(a[1] & (1 << b[1]))
        else:
            joined = False
        if joined:
            adjacency[x].add(y)
            adjacency[y].add(x)
    assert len(vertices) == 30
    assert all(len(n) == 12 for n in adjacency)
    triangles = [sum(z in adjacency[y] for y, z in combinations(neighbors, 2))
                 for neighbors in adjacency]
    assert set(triangles[:24]) == {36}
    assert set(triangles[24:]) == {18}
    remaining = set(range(24))
    components = []
    while remaining:
        reached = {min(remaining)}
        frontier = set(reached)
        while frontier:
            frontier = (set.union(*(adjacency[x] for x in frontier)) & remaining) - reached
            reached |= frontier
        components.append(len(reached))
        remaining -= reached
    assert sorted(components) == [12, 12]
    return {
        "vertices": 30,
        "edges": sum(map(len, adjacency)) // 2,
        "degree": 12,
        "core_triangle_count": 36,
        "hub_triangle_count": 18,
        "six_hub_cut_components": sorted(components),
    }


def main():
    designs = sorted({move_design(BASE, perm) for perm in PERMS})
    assert len(designs) == 30
    stabilizer = tuple(p for p in PERMS if move_design(BASE, p) == BASE)
    assert len(stabilizer) == 24
    design_orbits = orbit_partition(designs, stabilizer, move_design)
    profiles = [pair_profile(design) for design in designs]
    valid = [p for p in profiles if p["full_shape_L"]]
    complement = tuple(sorted(63 ^ mask for mask in BASE))
    assert {tuple(p["design"]) for p in valid} == {BASE, complement}
    assert all(p["induced_automorphism_order"] == 48 for p in valid)
    opposite = tuple(HUBS.index(tuple(v for v in range(4) if v not in edge)) for edge in HUBS)
    assert move_design(BASE, opposite) == complement
    assert all(tuple(opposite[p[i]] for i in range(6)) == tuple(p[opposite[i]] for i in range(6))
               for p in stabilizer)

    # The A4 orbit argument: even permutations of the four tetrahedron
    # vertices induce the relevant A4 subgroup on its six edges.
    a4 = []
    for p in permutations(range(4)):
        inversions = sum(p[i] > p[j] for i in range(4) for j in range(i + 1, 4))
        if inversions % 2 == 0:
            a4.append(tuple(HUBS.index(tuple(sorted((p[u], p[v])))) for u, v in HUBS))
    assert len(set(a4)) == 12
    triples = [sum(1 << h for h in triple) for triple in combinations(range(6), 3)]
    a4_orbits = orbit_partition(triples, a4, move_mask)
    assert sorted(map(len, a4_orbits)) == [4, 4, 6, 6]
    a4_designs = [d for d in designs if all(move_design(d, p) == d for p in a4)]
    assert a4_designs == sorted((BASE, complement))

    summary = {
        "status": "PASS",
        "scope": "Complete finite classification after the analytic minimum-order atom reduction",
        "hub_index_edges": HUBS,
        "base_star_masks": BASE,
        "complement_triangle_masks": complement,
        "hub_permutations_checked": len(PERMS),
        "labeled_tetrahedral_designs": len(designs),
        "base_design_automorphism_order": len(stabilizer),
        "orbits_of_second_design_under_base_stabilizer": [
            {"size": len(orbit), "representative_profile": pair_profile(tuple(orbit[0]))}
            for orbit in design_orbits
        ],
        "all_30_pair_profiles": profiles,
        "valid_labeled_second_designs": len(valid),
        "isomorphism_classes_with_full_shape_L": 2,
        "a4_orbit_sizes_on_20_triples": sorted(map(len, a4_orbits)),
        "full_automorphism_order_each": 48 * 6 ** 8,
        "aligned_literal_graph": literal_graph(BASE, BASE),
        "dual_literal_graph": literal_graph(BASE, complement),
        "isomorphism_invariant_common_row_labels": {"aligned": 4, "dual": 0},
    }
    print(json.dumps(summary, indent=2))


if __name__ == "__main__":
    main()
