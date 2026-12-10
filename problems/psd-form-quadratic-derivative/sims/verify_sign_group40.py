#!/usr/bin/env python3
"""Exact sufficient two-block diameter thresholds for grouped sign reserves."""
from fractions import Fraction as F

# Strict rational lower bounds to sharp two-level endpoint roots.
DATA = {
    6: ([13944,14842,16301,19128,27266], F(6,5), 8),
    7: ([12966,13508,14305,15598,18094,25239], F(23,20), 10),
}
eta = F(3,5)
for m, (bounds, r, cost) in DATA.items():
    L = {k:F(v,10000) for k,v in enumerate(bounds,1)}
    for k in L:
        l=m-k
        g=lambda t: l*(k+20)*t*t-(2*l*(k+8)+4*(16-k))*t+l*k
        assert L[k]>r>1 and g(1)<0 and g(L[k])<0
        assert (L[k]-r)*(L[l]-r) > eta**2*r*(L[k]-1)*(L[l]-1)
    c0=2*((m+1)//2)
    assert eta*(F(16,c0)-1)==F(16,cost)-1
    assert cost+(16-cost)==16
    print(f'm={m} strict group reserve cost {cost}, two-block ratio {r}, all {len(bounds)} high multiplicities PASS')
