#!/usr/bin/env python3
"""Exact local-support exclusions for strict-quarter antichain degeneracy.

No numerical solver, no external packages. The global charging proof is in
quarter-antichain-degeneracy-agent29.md.
"""
from itertools import combinations


def project(support, indices):
    return {sum(((s >> v) & 1) << j for j, v in enumerate(indices))
            for s in support}


def triangle_ok(support, indices):
    missing = set(range(8)) - project(support, indices)
    return ((len(missing) == 3 and
             len({s.bit_count() % 2 for s in missing}) == 1) or
            (len(missing) == 2 and sum(missing) == 7))


def mst(support, w):
    parent = {s: s for s in support}

    def root(s):
        while s != parent[s]:
            s = parent[s]
        return s

    edges = sorted((sum(w[i] for i in range(len(w)) if ((s ^ t) >> i) & 1), s, t)
                   for s, t in combinations(support, 2))
    cost = used = 0
    for c, s, t in edges:
        a, b = root(s), root(t)
        if a != b:
            parent[a] = b
            cost += c
            used += 1
    assert used == len(support) - 1
    return cost


# Vertex 0 is the central shore. All vertices 1,...,n-1 cross it.
# For a listed excluded support S, weights w certify
# min_tree sum(w_i*c_i) >= (7/4)*sum(w_i), impossible for eps > 1/4.
# The other listed supports are retained as possibilities, without claiming
# global extension or feasibility of any particular distribution.
CASES = [
    ("edge+isolated", 4, [(1, 2)],
     [(0, 3, 4, 6, 7, 8, 9), (0, 2, 5, 6, 7, 8, 9), (0, 2, 4, 7, 8, 9)],
     {(0, 3, 5, 6, 8, 9): (1, 1, 1, 1)}),
    ("P3", 4, [(1, 2), (2, 3)],
     [(0, 2, 7, 8, 9, 12), (0, 2, 6, 7, 8, 9, 13),
      (0, 2, 3, 7, 8, 12, 13), (0, 2, 3, 6, 8, 13)],
     {(0, 2, 5, 6, 7, 8, 9, 13): (1, 1, 1, 1),
      (0, 2, 3, 5, 7, 8, 12, 13): (1, 1, 1, 1),
      (0, 3, 4, 6, 8, 13): (2, 1, 1, 1),
      (0, 2, 4, 7, 9, 12): (2, 1, 1, 1)}),
    ("2K2", 5, [(1, 2), (3, 4)],
     [(0, 2, 4, 7, 8, 16, 25)], {}),
    ("P4", 5, [(1, 2), (2, 3), (3, 4)],
     [(0, 2, 6, 7, 13, 16, 24, 25)],
     {(0, 2, 7, 8, 12, 16, 25): (2, 0, 1, 1, 1),
      (0, 2, 4, 7, 12, 16, 25): (2, 1, 1, 1, 0)}),
    ("C4", 5, [(1, 2), (2, 3), (3, 4), (1, 4)], [],
     {(0, 4, 7, 12, 16, 18, 25): (2, 1, 0, 1, 1),
      (0, 4, 6, 13, 16, 19, 24): (2, 1, 1, 1, 0),
      (0, 2, 7, 8, 12, 18, 25): (2, 1, 1, 0, 1),
      (0, 2, 6, 8, 13, 19, 24): (2, 1, 1, 0, 1),
      (0, 7, 8, 12, 16, 18, 25): (2, 1, 1, 1, 1),
      (0, 4, 6, 8, 13, 19, 24): (2, 1, 1, 1, 1),
      (0, 2, 6, 13, 16, 19, 24): (2, 1, 1, 1, 1),
      (0, 2, 4, 7, 12, 18, 25): (2, 1, 1, 1, 1)})
]


def verify():
    total = retained = 0
    for name, n, edges, keep, exclude in CASES:
        E = set(edges) | {(0, i) for i in range(1, n)}
        triangles = [a for a in combinations(range(n), 3)
                     if all(e in E for e in combinations(a, 2))]
        candidates = [s for s in range(1, 1 << n)
                      if s.bit_count() <= 3
                      and all(e in E for e in combinations(
                          [i for i in range(n) if (s >> i) & 1], 2))
                      and (not (s & 1) or s.bit_count() in
                           ({3} if n == 5 else {2, 3}))]
        actual = set()
        for mask in range(1 << len(candidates)):
            s = (0,) + tuple(x for i, x in enumerate(candidates) if (mask >> i) & 1)
            if any(len(project(s, e)) != 4 for e in E):
                continue
            if not all(triangle_ok(s, t) for t in triangles):
                continue
            actual.add(s)
        assert actual == set(keep) | set(exclude), (name, actual)
        assert not set(keep) & set(exclude)
        for s, w in exclude.items():
            assert all(x >= 0 for x in w) and sum(w) > 0
            assert 4 * mst(s, w) >= 7 * sum(w), (name, s, w)
        for s in keep:
            inside = [x for x in s if x & 1]
            # Global atoms containing the center have no memberships outside
            # its closed neighborhood, so these assertions lift without loss.
            assert 2 <= len(inside) <= 3
            assert all(sum((x >> i) & 1 for x in inside) <= 2 for i in range(1, n))
            overlap_edges = [(x, y) for x, y in combinations(inside, 2)
                             if (x & y).bit_count() >= 2]
            if overlap_edges:
                assert len(inside) == 3
            assert len(overlap_edges) <= 2
        total += len(actual)
        retained += len(keep)
        print(f"{name}: {len(actual)} signature supports; {len(exclude)} excluded; {len(keep)} retained")
    assert (total, retained) == (24, 9)
    print("PASS: all 24 supports accounted for, 15 exact exclusions, 9 retained; incidence lemmas checked")


if __name__ == '__main__':
    verify()
