#!/usr/bin/env python3
"""Exhaustive cyclic-fiber obstruction at n=13, Delta=3.
No external libraries or search cutoffs. See minimal-size-agent28.md.
"""
from itertools import combinations

L = 12
G = set(range(L))

def shift(S, b):
    return {(x + b) % L for x in S}

for j in range(1, L//2 + 1):
    J = {0, j}
    Q = G - J
    tested = 0
    best = L
    for u in combinations(sorted(Q), 3):
        U = set(u)
        # Exactly all three-subsets W with |U & W| >= 2.
        options = [U] + [U - {x} | {y} for x in U for y in Q - U]
        assert len(options) == 22
        for W in options:
            tested += 1
            deficits = [len(J - shift(J,b)) + len(J & shift(U,b))
                        + len(W & shift(U,b)) for b in range(L)]
            assert sum(deficits) == 35
            best = min(best, max(deficits))
            assert max(deficits) >= 4, (J,U,W,deficits)
    assert tested == 2640
    print(j, tested, best)
print('PASS: all 15840 cyclic-fiber patterns excluded')
