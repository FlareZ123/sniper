#!/usr/bin/env python3
"""Verify the explicit cyclic double-difference covers; no search needed."""
from collections import Counter
from itertools import permutations

for r,m,D,excess in [
    (7,21,(0,1,2,4,8,11,16),{7,14}),
    (8,27,(0,1,2,3,6,10,16,21),{1,6,21,26}),
]:
    assert len(D)==r and len(set(D))==r and all(0<=a<m for a in D)
    c=Counter((a-b)%m for a,b in permutations(D,2))
    assert set(c)==set(range(1,m))
    assert all(c[t]==2+int(t in excess) for t in range(1,m))
    N=[{(x+a)%m for a in D} for x in range(m)]
    assert all(len(s)==r for s in N)
    assert all(sum(x in s for s in N)==r for x in range(m))
    assert min(len(N[i]&N[j]) for i in range(m) for j in range(i))>=2
    print(f"PASS r={r} m={m}, obstruction order={2*m}, threshold>={2*m+1}")
