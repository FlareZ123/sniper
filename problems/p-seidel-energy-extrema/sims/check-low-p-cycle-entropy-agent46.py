#!/usr/bin/env python3
"""Exact rational entropy separation for C5 against every other cycle."""
from fractions import Fraction as F

D = 80
P = [1]
a = [F(0) for _ in range(2*D+2)]
for k in range(1, D+1):
    Q = [0]*(len(P)+4)
    for i, v in enumerate(P):
        for j, w in enumerate((-4,-4,16,-4,-4)):
            Q[i+j] += v*w
    P = Q
    if k < 2:
        continue
    den = 25**k*k*(k-1)
    for l in range(3, 2*D+2):
        a[l] += F(sum(P[i] for i in range(2*k % l, len(P), l)), den)
gap, length = min((a[l]-a[5], l) for l in range(3, 2*D+2) if l != 5)
assert gap > F(3066,100000)
assert gap-F(1,D) > F(18,1000)
assert length == 6
print("PASS: all lengths 3..160 except 5 and common tail l>=161; min at 6")
print("exact minimum truncated entropy gap:", gap)
