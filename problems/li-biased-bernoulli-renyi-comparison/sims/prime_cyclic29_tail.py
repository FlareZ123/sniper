#!/usr/bin/env python3
"""Exact rational Fourier-tail certificate for cyclic prime groups p<=29.

Use classical Archimedes 223/71 < pi < 22/7 and the alternating cosine
Taylor polynomial on [0,pi/2].
"""
from fractions import Fraction as Q
from math import isqrt, comb
PI_LO=Q(223,71)
PI_HI=Q(22,7)
THRESHOLDS={5:3,7:4,11:7,13:8,17:11,19:12,23:15,29:18}
for p,m in THRESHOLDS.items():
    root_lower=Q(isqrt(1000000*p),1000)
    assert root_lower*root_lower<=p
    cos_upper=[]
    for j in range(1,(p-1)//2+1):
        lo=PI_LO*j/p
        hi=PI_HI*j/p
        c=1-lo**2/2+hi**4/24-lo**6/720+hi**8/40320
        assert Q(0)<c<Q(1),(p,j,c)
        cos_upper.append(c)
    bound=2*sum(c**m for c in cos_upper)
    assert bound<=root_lower-1,(p,m,bound,root_lower)
    print(f"p={p}: m>={m} certified by exact Fourier/Taylor bound")
print("PASS: all prime cyclic orders 5,7,11,13,17,19,23,29 with exact short certificate")
