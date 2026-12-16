#!/usr/bin/env python3
"""Exact finite diagnostics for fixed-side Gram fluctuation law."""
from fractions import Fraction
from itertools import combinations
from math import comb

for n in (4, 6, 8, 10, 12):
    values = []
    for plus in combinations(range(n), n // 2):
        x = [1 if j in plus else -1 for j in range(n)]
        values.append(Fraction(2 * (x[0]*x[1] - x[1]*x[2]
                                   + x[2]*x[3] - x[3]*x[0]), n))
    sigma2 = Fraction(2*(n-2), n*(n-1)*(n-3))
    assert sum(values) == 0
    assert sum(v*v for v in values)/len(values) == 8*sigma2
    print("n", n, "isotropy test", sigma2)

# Three orthogonal antipodal types for n=4; multiplicities a,b,c.
for r in (5, 10, 25, 50, 100, 200, 400):
    W = S = T = 0
    for a in range(r+1):
        A = comb(r, a)**2
        for b in range(r-a+1):
            c = r-a-b
            w = A * comb(r-a, b)**2
            f = (r+a)*(r+b)*(r+c)
            W += w
            S += w*f
            T += w*f*f
    var = Fraction(T*W-S*S, W*W*r**6)
    print("m", 2*r, "m^2 Var(F)", float((2*r)**2*var),
          "target", float(Fraction(16, 81)))
