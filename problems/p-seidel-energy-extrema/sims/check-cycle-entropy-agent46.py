#!/usr/bin/env python3
"""Exact rational entropy comparison for all cycle lengths."""
from fractions import Fraction as F

D = 20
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
    for l in range(4, 2*D+2):
        a[l] += F(sum(P[i] for i in range(2*k % l, len(P), l)), den)
gap, length = min((a[4]-a[l], l) for l in range(5, 2*D+2))
assert gap > F(1,D)
assert gap > F(5463,100000)
assert length == 7
print("PASS: 36 finite lengths, common tail l>=41; min at l=7")
print("exact minimum truncated entropy gap:", gap)
