#!/usr/bin/env python3
"""Finite exact diagnostics for factorial-Schur multiplier lifting.
The all-d TP3 and d=3 TP5 results are proved analytically in the manuscript.
The d=4 PF4 assertion is a finite 35-flag check (with smaller orders checked too).
"""
from itertools import combinations
from math import comb
from fractions import Fraction

def det(a):
    a=[list(map(Fraction,r)) for r in a]
    sign=1
    p=Fraction(1)
    n=len(a)
    for k in range(n-1):
        if a[k][k] == 0:
            j=next((j for j in range(k+1,n) if a[j][k]),None)
            if j is None:return 0
            a[k],a[j]=a[j],a[k];sign=-sign
        z=a[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                a[i][j]=(a[i][j]*z-a[i][k]*a[k][j])/p
        p=z
    z=sign*a[-1][-1]
    assert z.denominator==1
    return int(z)

def coeff(d,i):return comb(d,i+1) if 0<=i<d else 0

def flags(d,m):
    return [det([[coeff(d,k-i) for k in K] for i in range(m)])
            for K in combinations(range(m+d-1),m)]

# Sharp constant-node multiplier ranks.
for d,r in [(3,5),(4,4)]+[(d,3) for d in range(5,31)]:
    ct=0
    for m in range(1,r+1):
        v=flags(d,m);ct+=len(v)
        assert min(v)>=0,(d,m,min(v))
    z=det([[coeff(d,j-i+1) for j in range(r+1)] for i in range(r+1)])
    assert z<0,(d,r,z)
    if d in (3,4):print('d',d,'flags',ct,'first bad shifted minor',z)

# Exact symbolic formula for the negative order-four shifted minor d>=5.
for d in range(5,101):
    z=det([[coeff(d,j-i+1) for j in range(4)] for i in range(4)])
    assert z*720 == -d**4*(d-1)*(d+1)*(d*d-19)
print('PASS: all tested binomial flags and negative witnesses')
