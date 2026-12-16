#!/usr/bin/env python3
"""Exact arithmetic windows for the subgroup-collapse theorem."""
from math import comb

pairs = 0
for r in range(2, 48):
    for u in range(2, r//3 + 1):
        m = 2*r + u
        M = m-2
        N = comb(m,r)
        if N % 2:
            continue
        Q2 = (comb(M,r)-comb(M,r-2))//2
        assert (comb(M,r)-comb(M,r-2)) % 2 == 0
        assert Q2 > ((N & -N)//2)*comb(M,u-2), (r,u)
        pairs += 1
triples = 0
for r in range(3,30):
    for M in range(2*r,3*r):
        assert comb(M,r) != 2*comb(M,r-3), (r,M)
        triples += 1
assert 3**8 > 3*53*52//2
assert 3**5 > 3*35
print("PASS", pairs, "involution arithmetic cases;", triples, "order-three equality cases")
