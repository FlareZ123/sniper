#!/usr/bin/env python3
"""Independent exact rational audit of core inequalities and atom telescoping."""
from fractions import Fraction as F
from itertools import product
from math import gcd

counts = 0
min_exp = None
min_hub = None
for a, z, j in product(range(5), range(2), range(13)):
    u = F(j, 2)
    E = min(3*a, 2*u, u + F(a*(a-1), 2))
    T = 2*a + u + z
    d = 3*a + 3*u + 6*z - 2*E - 2*z*u
    gap = d - min(T, 15-T)
    assert gap >= 0, (a,z,u,gap)
    min_exp = gap if min_exp is None else min(min_exp,gap)
    if z:
        hg = d + max(T-F(15,2), 0)-6
        assert hg >= 0, (a,z,u,hg)
        min_hub = hg if min_hub is None else min(min_hub,hg)
    counts += 1
assert counts == 130
# Intersections of the affine incidence bounds and the median breakpoint.
for a,z in product(range(5),range(2)):
    breaks = [F(3*a,2), F(a*(a-1),2),
              F(3*a-a*(a-1),2), F(15,2)-2*a-z]
    assert all(2*x == int(2*x) for x in breaks)
path_cases = 0
for ell in range(1,11):
    for L in range(ell,20):
        if gcd(ell,L)>1: continue
        t = F(L,ell)
        q = [(j*L)//ell - ((j-1)*L)//ell for j in range(1,ell+1)]
        assert min(q)>=1 and sum(q)==L
        Fs = [F((j*L)//ell)-j*t for j in range(ell+1)]
        assert Fs[0]==Fs[-1]==0 and all(-1<x<=0 for x in Fs)
        for bits in product(range(2),repeat=ell):
            delta = sum(bits[j]*(q[j]-t) for j in range(ell))
            telescoped = sum((bits[j]-bits[j+1])*Fs[j+1] for j in range(ell-1))
            I = sum(bits[j]!=bits[j+1] for j in range(ell-1))
            assert delta==telescoped and abs(delta)<=I
            path_cases += 1
for s in range(1,30):
    for m in range(1,2*s+1):
        g=gcd(m,2*s)
        total=30*s+18*m-6*g-5
        assert total>=30*s+7
        if m==1:assert total==30*s+7
        if m==2:assert total==30*s+19
        if m==3:assert total==30*s+(31 if s%3==0 else 43)
print("PASS continuous-core half-grid points",counts,
      "exp minimum",min_exp,"hub minimum",min_hub)
print("PASS path telescope binary selections",path_cases,
      "and exact special-case arithmetic")
