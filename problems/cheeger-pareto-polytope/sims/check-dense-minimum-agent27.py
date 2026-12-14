#!/usr/bin/env python3
"""Exact finite support for the analytic order-60, h=2 minimum theorem.

This verifies the small classification arithmetic, not the universal equality
quotient or the all-cut blowup theorem. Standard library only, no search oracle.
"""
from itertools import combinations
import json


def main():
    cover_cases = []
    for a in range(9):
        for b in range(9 - a):
            if 2*a + b > 6:
                continue
            edge_cap = 8*a - a*(a+1)//2 + b*(b-1)//2
            if edge_cap >= 15:
                cover_cases.append((a,b,edge_cap))
    assert cover_cases == [(0,6,15),(3,0,18)]
    distinct_cover_caps = [k*(8-k)+k*(k-1)//2+(3-k)**2 for k in range(3)]
    assert distinct_cover_caps == [9,11,14]

    # Fix the three-vertex cover A. The analytic lemma proves every possible
    # P15 is isomorphic to one of these labelled local forms. These are allowed
    # forms, not asserted realizable equality graphs.
    A = range(3)
    B = range(3,8)
    inside = list(combinations(A,2))
    cross = [(a,b) for a in A for b in B]
    counts = [0]*4
    parity_excluded = 0
    pigeonhole_excluded = 0
    total = 0
    for t in range(4):
        for added in combinations(inside,t):
            for deleted in combinations(cross,t):
                if len({b for a,b in deleted}) != t:
                    continue
                edges = set(cross).difference(deleted).union(added)
                deg = [sum(v in e for e in edges) for v in range(8)]
                r = [deg[v]-(4 if v<3 else 2) for v in range(8)]
                if min(r) < 0:
                    continue
                assert len(edges) == 15
                assert sum(r) == 8
                assert all(deg[v] in (2,3) for v in B)
                active = [v for v in B if r[v] == 1]
                assert len(active) == 5-t
                assert all((a,v) in edges for a in A for v in active)
                total += 1
                counts[t] += 1

                # The actual tight-star cut gives E <= r_a+1 on C={a,b}.
                # Two independently maximizing Q components give
                # E >= 2*ceil((r_a+1)/2).
                parity_witness = [a for a in A if 2*((r[a]+2)//2) > r[a]+1]
                if parity_witness:
                    a = parity_witness[0]
                    b = active[0]
                    C = {a,b}
                    cut = sum((u in C) != (v in C) for u,v in edges)
                    ports = r[a]+r[b]
                    assert cut == r[a]+5 and ports == r[a]+1
                    assert (cut+ports-4)//2 == r[a]+1
                    parity_excluded += 1
                else:
                    # Then all three A port degrees are odd. t=3 would give
                    # sum_A r=6, impossible, so at least three active B remain.
                    assert all(r[a] % 2 == 1 for a in A)
                    assert len(active) >= 3
                    # Three one-port vertices into two Q components force a
                    # repeated component. An independent second matching
                    # contributes >=1, contradicting E<=2 for the chosen pair.
                    for assignment in range(8):
                        labels = [(assignment >> j)&1 for j in range(3)]
                        assert any(labels[u] == labels[v] for u,v in combinations(range(3),2))
                    C = set(active[:2])
                    cut = sum((u in C) != (v in C) for u,v in edges)
                    assert cut == 6 and sum(r[v] for v in C) == 2
                    assert (cut+2-4)//2 == 2
                    pigeonhole_excluded += 1
    assert counts == [1,45,270,270]
    assert total == 586 == parity_excluded+pigeonhole_excluded

    # Count the K4 incidence condition for every possible set of minimum P
    # cells and every possible set of nonmatching Q cells.
    qlabels = list(combinations(range(4),2))
    incidence_cases = 0
    for p_mask in range(16):
        marked = {v for v in range(4) if (p_mask >> v)&1}
        for q_mask in range(64):
            heavy = [e for j,e in enumerate(qlabels) if (q_mask >> j)&1]
            if not all(sum(v in e for e in heavy) >= 2 for v in marked):
                continue
            d,b = len(marked),len(heavy)
            assert d <= b
            lower = 144+6+15*d+16*(4-d)+2*(6-b)+3*b
            assert lower == 226+b-d >= 226
            incidence_cases += 1

    report = {
        "status":"PASS",
        "cover_budget_survivors":cover_cases,
        "distinct_cover_edge_caps":distinct_cover_caps,
        "P15_forms_by_added_A_edges":counts,
        "P15_forms_total":total,
        "direct_parity_exclusions":parity_excluded,
        "pigeonhole_exclusions":pigeonhole_excluded,
        "K4_incidence_cases":incidence_cases,
        "lower_bound":226,
        "known_blowup_upper_edge_count":4*49+30,
        "scope":"Finite arithmetic/classification support; graph semantics and all-cut attainment are analytic."
    }
    print(json.dumps(report,indent=2,sort_keys=True))


if __name__ == "__main__":
    main()
