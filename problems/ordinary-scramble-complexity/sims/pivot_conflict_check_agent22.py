#!/usr/bin/env python3
"""Exact certificate for a fixed order-six witness with incompatible pivots.

No SAT solver or search cap is used.  The 19-vertex graph is specified below.
For three explicit cut orientations, every five-vertex deletion is checked by
enumerating the components of the remaining graph.  A component is an egg iff
it meets the exterior and every allowed shore.  This characterizes the
existence of an avoiding egg because these requirements are upward closed.
"""
from itertools import combinations
import json


def mask(vertices):
    return sum(1 << v for v in vertices)


L, M, R, U, V = [list(range(a, b)) for a, b in
                 [(0, 4), (4, 8), (8, 13), (13, 16), (16, 19)]]
BAGS = [L, M, R, U, V]
N = 19
FULL = (1 << N) - 1
EXTERIOR = mask(L + M + R)
T = {0, 8, 9}
EDGES = [(u, v, 6) for bag in BAGS for u, v in combinations(bag, 2)]
EDGES += [(1, 5, 1), (2, 6, 1), (3, 7, 1),
          (4, 10, 1), (5, 11, 1), (6, 12, 1),
          (0, 13, 1), (0, 14, 1),
          (14, 17, 1), (15, 18, 1),
          (16, 8, 1), (17, 9, 1)]
ADJ = [0] * N
for u, v, weight in EDGES:
    ADJ[u] |= 1 << v
    ADJ[v] |= 1 << u


def components(vertices):
    while vertices:
        todo = vertices & -vertices
        comp = 0
        while todo:
            bit = todo & -todo
            todo -= bit
            if comp & bit:
                continue
            comp |= bit
            todo |= ADJ[bit.bit_length() - 1] & vertices & ~comp
        vertices &= ~comp
        yield comp


def cut_capacity(shore):
    return sum(w for u, v, w in EDGES
               if bool(shore & (1 << u)) != bool(shore & (1 << v)))


def allowed_shores(thresholds):
    answer = []
    for a, threshold in enumerate(thresholds):
        for j in range(3):
            left = mask(L + (M if a else []) +
                        (U if j >= 1 else []) + (V if j >= 2 else []))
            answer.append(left if j >= threshold else FULL ^ left)
    return answer


def egg(vertices, allowed):
    return bool(vertices & EXTERIOR) and all(vertices & s for s in allowed)


def verify_orientation(thresholds):
    allowed = allowed_shores(thresholds)
    count = 0
    for deletion in combinations(range(N), 5):
        live = FULL ^ mask(deletion)
        assert any(egg(c, allowed) for c in components(live)), deletion
        count += 1
    # Every <6 cut is monochrome on each heavy clique.  Enumerate all such
    # nontrivial cuts once, retaining the representative containing vertex0.
    cheap_cuts = 0
    for bm in range(1, 1 << len(BAGS)):
        if not bm & 1 or bm == (1 << len(BAGS)) - 1:
            continue
        shore = mask([v for i, bag in enumerate(BAGS) if bm & (1 << i)
                      for v in bag])
        if cut_capacity(shore) >= 6:
            continue
        cheap_cuts += 1
        # If both shores could contain eggs, they each have an egg component.
        left = any(egg(c, allowed) for c in components(shore))
        right = any(egg(c, allowed) for c in components(FULL ^ shore))
        assert not (left and right), (thresholds, shore)
    # The six-vertex hitting set consists of T and the L endpoints of the
    # first exterior matching.  Its deletion leaves no qualifying component.
    hitter = T | {1, 2, 3}
    assert len(hitter) == 6
    assert not any(egg(c, allowed) for c in components(FULL ^ mask(hitter)))
    return {"thresholds": list(thresholds), "five_deletions": count,
            "cheap_cuts": cheap_cuts, "hitting_number": 6,
            "order_at_least": 6}


def main():
    reports = [verify_orientation(t) for t in [(2, 1), (1, 1), (2, 2)]]
    asymmetric = allowed_shores((2, 1))
    # One-sided eggs that prove the forced pivot cells are different.
    right_at_first_cut = mask(M + R + V)
    left_at_second_cut = mask(L + M + U)
    for e in [right_at_first_cut, left_at_second_cut]:
        assert len(list(components(e))) == 1 and egg(e, asymmetric)
    assert not right_at_first_cut & mask(U)
    assert not left_at_second_cut & mask(V)
    # Directly check, for all connected vertex sets, the two implications
    # that force V and U respectively for one-sided eggs.
    one_sided = [0, 0, 0, 0]
    for e in range(1, 1 << N):
        if not egg(e, asymmetric) or len(list(components(e))) != 1:
            continue
        a = e & EXTERIOR
        tests = [(mask(L), mask(V)), (mask(M + R), mask(V)),
                 (mask(L + M), mask(U)), (mask(R), mask(U))]
        for j, (exterior_shore, pivot) in enumerate(tests):
            if a & ~exterior_shore == 0:
                assert e & pivot, (e, j)
                one_sided[j] += 1
    # Union of the two three-edge exterior matchings has cover number four.
    ae = [(u, v) for u, v, w in EDGES if w == 1 and u < 13 and v < 13]
    cover_number = next(k for k in range(14)
                        if any(all(u in c or v in c for u, v in ae)
                               for c in map(set, combinations(range(13), k))))
    assert cover_number == 4
    print(json.dumps({"status": "PASS", "vertices": N,
                      "weighted_edges": len(EDGES), "terminals": sorted(T),
                      "orientations": reports,
                      "one_sided_egg_counts": one_sided,
                      "union_matching_cover_number": cover_number,
                      "scope": "Fixed-witness common-pivot obstruction; "
                               "alternate common-pivot witnesses exist."},
                     sort_keys=True))


if __name__ == "__main__":
    main()
