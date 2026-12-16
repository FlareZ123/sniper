#!/usr/bin/env python3
"""Exhaustive exact six-bit correction table for the fixed-biased local TF theorem."""
from itertools import product
from collections import Counter

rows = list(product((0, 1), repeat=3))
h = lambda a, b: sum(x != y for x, y in zip(a, b))
nonconstant = [(a, b) for a in rows for b in rows
               if sum(a) == sum(b) in (1, 2) and a != b]
assert len(nonconstant) == 12
counts = Counter()
for r in rows:
    for s in rows:
        d = h(r, s)
        c0 = min(sum(r) + sum(s), 6 - sum(r) - sum(s))
        c1 = min(h(r, a) + h(s, b) for a, b in nonconstant)
        assert (c0 - d) % 2 == (c1 - d) % 2 == 0
        g0, g1 = (c0 - d) // 2, (c1 - d) // 2
        expected = 1 if r == s else (-1 if 0 < sum(r) < 3 and
                    0 < sum(s) < 3 and d >= 2 else 0)
        constant = r == s and sum(r) in (0, 3)
        assert g1 == expected
        assert g0 == min(sum(x == y == 1 for x,y in zip(r,s)),
                         sum(x == y == 0 for x,y in zip(r,s)))
        assert min(0, g0 - g1) == -int(constant)
        counts[g0,g1,sum(r)+sum(s)] += 1
assert sum(counts.values()) == 64
expected_table = {(0,-1):[0,0,6,6,6,0,0],(0,0):[0,6,6,2,6,6,0],
                  (0,1):[1,0,0,0,0,0,1],(1,0):[0,0,0,12,0,0,0],
                  (1,1):[0,0,3,0,3,0,0]}
for pair, vals in expected_table.items():
    assert [counts[pair[0],pair[1],k] for k in range(7)] == vals
    print(pair, vals)
print("PASS: all 64 row pairs and all correction identities")
