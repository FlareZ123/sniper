#!/usr/bin/env python3
"""Independent exact scalar checks for mixed-support restoration costs.

Agent 101, 2026-12-14. Python standard library only. This does not enumerate
mixed support families or claim an exhaustive literal-table exclusion.
"""

import itertools
import json
import math


def choose2(n):
    return n * (n - 1) // 2


def restoration_cost(e, f, rescue):
    return sum(k * (6 - d + r) + choose2(k)
               for d, k, r in zip(e, f, rescue))


def allocations(capacities):
    return itertools.product(*(range(c + 1) for c in capacities))


def main():
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")

    # Literal AA signed-slot allocation, loops once and edges twice.
    edge_checks = 0
    for r in range(11):
        assert max(r - 1, 0) >= max(r - 5, 0)
        for s in range(r + 1, 11):
            assert max(r + s - 5, 0) >= max(r - 5, 0) + max(s - 5, 0)
            edge_checks += 1
    assert sum(max(1-r, 0) for r in range(11)) == 1
    assert sum(max(5-r-s, 0) for r in range(11) for s in range(r+1, 11)) == 13

    # The strengthened star reserve: nonroot incidences pay one extra unit
    # per restored high rank; root edges displace strictly negative slots.
    star_checks = 0
    for r in range(1, 11):
        assert max(r-1, 0) >= max(r-4, 0)
        for s in range(r+1, 11):
            assert max(r+s-5, 0) >= max(r-4, 0)+max(s-4, 0)
            star_checks += 1
    for f in range(12):
        for q in range(f+1):
            for m in range(7):
                for u_max in range(max(1, m), 7):
                    extra = (f-q + (4 if m == 0 else 0)
                             + max(q+m-1, 0) + u_max-max(m, 1))
                    assert extra >= f+u_max-1
                    star_checks += 1
    root_negative_weights = (1, 4, 3, 2, 1)
    for bits in itertools.product(range(2), repeat=5):
        selected = sum(bits)
        omitted_cost = sum(w for w, b in zip(root_negative_weights, bits) if not b)
        for m in range(7):
            for q in range(7):
                if selected+q+m <= 6:
                    assert omitted_cost >= max(q+m-1, 0)
                    star_checks += 1

    # The small incidence lemmas use only edge-disjoint cliques.  They
    # do not regenerate or assume the 1479 owner-indexed support families.
    packing_checks = 0
    seven = set(range(7))
    triples7 = list(map(set, itertools.combinations(range(7), 3)))
    fours7 = list(map(set, itertools.combinations(range(7), 4)))
    for a, b in itertools.combinations(fours7, 2):
        if len(a & b) <= 1:
            assert len(a & b) == 1 and a | b == seven
            for t in triples7:
                assert len(t & a) >= 2 or len(t & b) >= 2
                packing_checks += 1
    for a in fours7:
        outside = seven-a
        assert choose2(len(outside)) == 3
        for t in triples7:
            if len(t & a) <= 1:
                assert choose2(len(t & outside)) >= 1
                packing_checks += 1
    for a0 in itertools.combinations(range(7), 5):
        a = set(a0)
        outside = seven-a
        for t in triples7:
            if len(t & a) <= 1:
                assert outside <= t and choose2(len(outside)) == 1
                packing_checks += 1
    fours8 = list(map(set, itertools.combinations(range(8), 4)))
    for a, b, c in itertools.combinations(fours8, 3):
        assert max(len(a & b), len(a & c), len(b & c)) >= 2
        packing_checks += 1

    # An independent complete three-way assignment: each rank is in the
    # mixed first layer U, the restored set F, or neither.  The proof works
    # for all p, including p<7 where its final bound may be negative.
    rank_checks = 0
    equality_checks = 0
    for kinds in itertools.product(range(3), repeat=11):
        u = [r for r, k in enumerate(kinds) if k == 1]
        f = [r for r, k in enumerate(kinds) if k == 2]
        p, q = len(u), len(f)
        lhs = sum(u) - choose2(p) + sum(max(r-5, 0) for r in f)
        rhs = q * (p-5) + choose2(q)
        assert lhs >= rhs
        if lhs == rhs:
            assert sorted(u + f) == list(range(p + q))
            assert all(r >= 5 for r in f)
            equality_checks += 1
        rank_checks += 1

    # Exhaust all sorted deficits directly from original M and pair budget.
    profiles = []
    profile_checks = 0
    for e in itertools.combinations_with_replacement(range(8), 8):
        profile_checks += 1
        m = sum(choose2(11-d) for d in e)
        q = sum(choose2(d+1) for d in e)
        if m == 309 and q <= 28:
            assert sum(e) == 14 and q == 23 and sum(d*d for d in e) == 32
            profiles.append(e)
    expected_profiles = [
        (0, 1, 1, 2, 2, 2, 3, 3),
        (1, 1, 1, 1, 1, 3, 3, 3),
        (1, 1, 1, 1, 2, 2, 2, 4),
    ]
    assert profiles == expected_profiles

    minima = []
    allocation_checks = 0
    rescue_records = []
    for name, e in zip("ABC", profiles):
        min_cost = {}
        for f in allocations(e):
            cost = restoration_cost(e, f, (0,) * 8)
            count = sum(f)
            min_cost[count] = min(min_cost.get(count, math.inf), cost)
            for c in range(13):
                if c + cost <= 12:
                    assert count <= 3
                    assert c < 4 or count <= 2
                    assert c < 8 or count <= 1
                    assert c < 11 or count == 0
            allocation_checks += 1
        minima.append({"type": name, "e": e,
                       "minima_f_0_to_4": [min_cost[i] for i in range(5)]})

        if name in "AC":
            for f in allocations(e):
                cost = restoration_cost(e, f, (0,) * 8)
                for star in range(8):
                    # The analytic incidence lemma gives incoming star
                    # multiplicity at least one, except possibly type C,e=4.
                    sigma_lower = int(name == "A" or e[star] != 4)
                    for c in range(2, 13):
                        if c+cost+f[star]+sigma_lower <= 12:
                            if name == "A":
                                assert sum(f) <= 2
                            elif sum(f) == 3:
                                assert c == 2 and e[star] in (1, 2)
                                assert f[star] == 0 and cost == 9
                                assert c+cost+1 == 12

        for rescued_e in sorted(set(e) - {0}):
            z = e.index(rescued_e)
            rescue = tuple(int(i == z) for i in range(8))
            capacities = tuple(d-r for d, r in zip(e, rescue))
            h = 11-rescued_e
            minimum_two = math.inf
            for f in allocations(capacities):
                cost = restoration_cost(e, f, rescue)
                if sum(f) == 2:
                    minimum_two = min(minimum_two, cost)
                if h + cost <= 12:
                    assert sum(f) <= 1
                    assert 14 - 1 - sum(f) >= 12
                allocation_checks += 1
            assert h + minimum_two >= 14
            rescue_records.append({"type": name, "rescued_e": rescued_e,
                                   "rescue_charge": h,
                                   "minimum_two_restoration_cost": minimum_two,
                                   "total": h+minimum_two})

    assert [r["minima_f_0_to_4"] for r in minima] == [
        [0, 3, 6, 10, 14], [0, 3, 6, 9, 13], [0, 2, 5, 9, 13]
    ]
    assert [r["total"] for r in rescue_records] == [16, 15, 15, 16, 14, 15, 14, 14]

    print(json.dumps({
        "status": "PASS",
        "edge_allocation_checks": edge_checks,
        "star_root_and_incidence_checks": star_checks,
        "small_clique_packing_checks": packing_checks,
        "disjoint_rank_subset_checks": rank_checks,
        "rank_subset_equalities": equality_checks,
        "sorted_deficit_profiles_examined": profile_checks,
        "restoration_allocations_checked": allocation_checks,
        "profiles": minima,
        "single_rescue_two_restoration_records": rescue_records,
        "scope": "Exact scalar and allocation certificate; not a full table exclusion or Lean theorem."
    }, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
