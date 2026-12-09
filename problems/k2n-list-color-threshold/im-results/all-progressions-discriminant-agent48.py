#!/usr/bin/env python3
"""Exact corroboration of the odd-residue star discriminant identity."""
from math import isqrt
count = 0
for d in range(3, 1002, 2):
    for r in range(1, d):
        q = d - 1
        X = d**3 - 2*d*d + r + 1
        N = X*X - 4*r*q*q
        B = d**3*(d-2) + (d-2)*r + d
        D = B*B - 4*r*q*(d-r)
        assert D == d*d*N
        assert N-(X-2)**2 == 4*d*(d-r)*(d-2)
        assert (X-2)**2 < N < X*X
        assert (N-(X-1)**2) % 2 == 1
        assert isqrt(D)**2 != D
        count += 1
print(count, "exact integer discriminant checks passed")
