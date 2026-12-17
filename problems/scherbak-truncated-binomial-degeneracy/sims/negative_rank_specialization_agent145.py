#!/usr/bin/env python3
"""Exact polynomial checks for the negative-integer higher-rank specialization."""
from itertools import combinations
from math import comb
import sympy as sp
u=sp.Symbol('u')
checks=0
for s in range(2,9):
    for m in range(0,21):
        k=m+s
        tail=sum(comb(k-j-1,s-1)*u**j for j in range(m+1))
        head=sum(comb(k,j)*(u-1)**j for j in range(s))
        assert sp.Poly(u**k-head-(u-1)**s*tail,u).is_zero
        checks+=1
print('PASS exact binomial-tail identities',checks)
checks=0
for s in range(2,6):
    R=[sp.Poly(sum(comb(s+m-j-1,s-1)*u**j for j in range(m+1)),u)/comb(s+m,s) for m in range(10)]
    R=[sp.Poly(x,u,domain=sp.QQ) for x in R]
    for flag in combinations(range(10),s+2):
        F=[(R[i]-R[flag[0]]).exquo(sp.Poly(u-1,u,domain=sp.QQ)) for i in flag[1:]]
        g=F[0]
        for f in F[1:]:
            g=sp.gcd(g,f)
        assert g.degree()==0,(s,flag,g)
        checks+=1
print('PASS exact sample higher-rank negative gcds',checks)
