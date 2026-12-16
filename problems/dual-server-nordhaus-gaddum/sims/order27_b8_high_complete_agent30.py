#!/usr/bin/env python3
"""Exact profile completion for Agent30's order-27,b8,t3 high rows.

Run beside order27_b8_high_agent30.py and order27_high_agent30.py.
Only Python's standard library is needed. The analytic tail labels refer
to the explicit graph constructions in order27-eight-high-tail-agent30.md;
they do not purport to enumerate graphs or certify those constructions
merely by computation.
"""
from collections import Counter
from fractions import Fraction
import json
import order27_b8_high_agent30 as H

TAIL_PROFILES = {
    (0, 0, 1, 2, 4, 5),
    (0, 0, 1, 3, 3, 5),
    (0, 0, 1, 3, 4, 4),
    (0, 0, 4, 0, 4, 4),
}


def ceildiv(a, b):
    return (a + b - 1) // b


def arithmetic_lemmas():
    # Prescribed-first-blue completions and the last seven-deficit step.
    assert all(x - ceildiv(9*x, 20) <= 6 for x in range(13))
    assert all(x - ceildiv(10*x, 21) <= 6 for x in range(13))
    assert all(x - ceildiv(9*x, 19) <= 3 for x in range(8))
    assert all(5*(12-s) > 2*(22-s) for s in range(5))
    # The concentrated singleton-bin closed-coverage dichotomy.
    assert all(44-3*k > 4*(13-k) for k in range(9, 14))
    # Terminal incidence constants and averaging over the three splits.
    assert (23-11)*11-126 == 6
    assert (23-12)*12-126 == 6
    assert (21-11 + 6//2 + 6)//3 == 6
    assert (21-12 + 6//2 + 6)//3 == 6
    # Exact canonical repair capacities used in the terminal proof.
    assert H.cap((11, 6, 3, 1), 3, 0) == 10
    assert H.cap((11, 6, 3, 1), 3, 1) == 5
    assert H.cap((12, 6, 3, 1), 3, 0) == 11
    assert H.cap((12, 6, 3, 1), 3, 1) == 5
    assert H.cap((13, 6, 3, 1), 3, 0) == 14
    assert H.cap((13, 7, 3, 1), 3, 0) == 14


def main():
    arithmetic_lemmas()
    rows = []
    failures = []
    # u<=10 is settled by small-anchor bins. Degree13 is also settled
    # for larger u by the monochromatic seed. Terminal incidence handles
    # d11,u13 and d12,u12; larger u are monochromatic cases. Only these
    # three actual-order finite scans are needed.
    for L, u in (((11, 6, 3, 1), 11),
                 ((11, 6, 3, 1), 12),
                 ((12, 6, 3, 1), 11)):
        counts = Counter()
        worst = Fraction(0)
        for a in H.profiles(u):
            for D in H.valid_graphs(a):
                direct = H.direct(a)
                if direct:
                    counts[direct] += 1
                    continue
                score, witness = H.solve(a, D, L)
                if score is not None:
                    counts['empty' if witness is None else 'score'] += 1
                    worst = max(worst, score)
                elif L == (11, 6, 3, 1) and u == 12 and a in TAIL_PROFILES:
                    counts['proved-tail-lemma'] += 1
                else:
                    failures.append((L, u, a, D))
                    counts['unclosed'] += 1
        row = dict(L=L, u=u, counts=dict(counts), worst=str(worst))
        rows.append(row)
        print(json.dumps(row, sort_keys=True), flush=True)
        H.lextraces.cache_clear()
        H.prob.cache_clear()
        H.failfront.cache_clear()
        H.B.clear_repairs()
    assert not failures, failures
    assert rows[1]['counts']['proved-tail-lemma'] == 20
    print(json.dumps(dict(status='PASS', scope='n27-b8-t3-high-rows',
                          arithmetic='PASS', rows=rows, failures=failures),
                     sort_keys=True), flush=True)


if __name__ == '__main__':
    main()
