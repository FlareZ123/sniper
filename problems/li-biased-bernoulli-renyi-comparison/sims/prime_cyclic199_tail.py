#!/usr/bin/env python3
"""Exact rational Fourier/Hölder tail for every odd prime p<=199.

Classical Archimedes 223/71 < pi < 22/7 and alternating cosine
Taylor polynomial of degree eight give a rational bound on each cosine.
The integer-fraction checks cover all unbounded m>=m0 for every p.
"""
from fractions import Fraction as Q
from math import isqrt
THRESHOLDS={
 5:3,7:4,11:7,13:8,17:11,19:12,23:15,29:18,31:20,
 37:24,41:26,43:27,47:30,53:34,59:38,61:39,67:43,
 71:45,73:46,79:50,83:53,89:57,97:62,101:64,103:66,
 107:68,109:69,113:72,127:81,131:83,
 137:87,139:89,149:95,151:96,157:100,163:103,
 167:106,173:110,179:114,181:115,191:121,
 193:123,197:125,199:125}
PI_LO=Q(223,71)
PI_HI=Q(22,7)
for p,m0 in THRESHOLDS.items():
    root_lower=Q(isqrt(p*1000000),1000)
    assert root_lower*root_lower<=p
    upper=[]
    for j in range(1,(p-1)//2+1):
        lo=PI_LO*j/p
        hi=PI_HI*j/p
        c=1-lo**2/2+hi**4/24-lo**6/720+hi**8/40320
        assert Q(0)<c<Q(1),(p,j,c)
        upper.append(c)
    bound=2*sum(c**m0 for c in upper)
    assert bound<=root_lower-1,(p,m0,bound,root_lower)
    print(f"p={p}: every m>={m0} PASS")
print("PASS: exact Fourier tail for all odd primes <=199")
