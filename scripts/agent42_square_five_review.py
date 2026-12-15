#!/usr/bin/env python3
"""Independent finite regression checks for the ternary square-plus-five proof.

The group-theoretic arguments remain analytic.  This script checks the exact
integer incidence consequences over bounded populations and exhaustively
enumerates small loop/edge support graphs for the cubic-shadow lemma.  The
universal scalar claims are separately kernel-checked by the pinned Lean files.
"""
from itertools import combinations
from math import comb


def incidence_sweep():
    # q is a subset of all nonroots n.  The extra medium capacity is 18*q,
    # not 27*q, because the baseline 9*n already includes q.
    for total in range(1, 61):
        for h in range(total + 1):
            qmax = min(total - h, total // 9 - h)
            if qmax < 0:
                continue
            for m in range(total - h + 1):
                for l in range(total - h - m + 1):
                    n = total - h - m - l
                    if 4 * m <= 9 * n + 18 * qmax:
                        assert 39 * (9 * h + 3 * m + l) <= 111 * total

    # Exceptional identity-fiber case: h is at most N/27 and all other
    # nonmaximal medium roots have coefficient at most B/3.
    for total in range(1, 61):
        for h in range(total // 27 + 1):
            for m in range(total - h + 1):
                for l in range(total - h - m + 1):
                    z = total - h - m - l
                    if 4 * m <= 27 * z:
                        assert 279 * (9 * h + 3 * m + l) <= 795 * total

    # The rejected high-class manuscript used n as low nonroots and n_h as
    # high nonroots.  Its corrected capacity is 27*n_h; keep the two
    # notational regimes explicitly distinct.
    for total in range(1, 61):
        for m in range(total + 1):
            for l in range(total - m + 1):
                for h in range(total - m - l + 1):
                    n = total - m - l - h
                    for nh in range(n + 1):
                        if 81 * (h + nh) <= 7 * total and 4 * m <= 9 * n + 27 * nh:
                            assert 351 * (3 * m + l + 9 * h) <= 939 * total
    print("PASS exact incidence regression (medium, exceptional, corrected high-class)")


def cubic_shadow_sweep():
    # A standard quadratic is a loop (x_i^2) or an edge (x_i*x_j).
    # Supported cubics are loop cubes, loop-edge incidences and triangles.
    for vertices in range(1, 7):
        loops = [(i, i) for i in range(vertices)]
        edges = list(combinations(range(vertices), 2))
        quadrics = loops + edges
        for b in range(1, min(8, len(quadrics)) + 1):
            for chosen in combinations(quadrics, b):
                looped = {i for i, j in chosen if i == j}
                graph = {e for e in chosen if e[0] != e[1]}
                L, E = len(looped), len(graph)
                incidences = sum((i in looped) + (j in looped) for i, j in graph)
                triangles = sum(
                    1 for a, c, d in combinations(range(vertices), 3)
                    if (a, c) in graph and (a, d) in graph and (c, d) in graph
                )
                supported = L + incidences + triangles
                if b >= 7:
                    if L == 0:
                        bound = b * (b - 1) // 6
                    elif L == 1:
                        bound = b + (b - 1) * (b - 2) // 6
                    elif L == 2:
                        bound = b + 1 + (b - 2) * (b - 3) // 6
                    else:
                        bound = 2 * b - 3 + (b - 3) * (b - 4) // 6
                    assert supported <= bound, (vertices, chosen, supported, bound)
                if b == 4:
                    assert supported <= 5, (vertices, chosen, supported)
                    if supported == 5:
                        assert L == 2 and any(
                            i in looped and j in looped for i, j in graph
                        ), (vertices, chosen)
    print("PASS exhaustive small cubic-shadow graph regression")


if __name__ == "__main__":
    incidence_sweep()
    cubic_shadow_sweep()
