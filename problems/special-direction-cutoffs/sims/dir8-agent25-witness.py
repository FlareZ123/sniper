#!/usr/bin/env python3
"""Exact independent line-count certificate for the explicit F_37 witness."""
from collections import Counter
p, n = 37, 13
polys = [(37,35,25),(0,7,13),(1,4,13),(2,7,13),
         (5,30,13),(8,34,13),(12,22,25),(21,7,13)]
def ell(t,x,y):
    return y if t == p else (x+t*y)%p
def R(a,c,u):
    return (a*pow(u,6,p)+c)%p
profiles = {t:(a,c) for t,a,c in polys}
hist, S = Counter(), []
for x in range(p):
    for y in range(p):
        w = sum(R(a,c,ell(t,x,y)) for t,a,c in polys)
        hist[w] += 1
        if w == 7*n+p:
            S.append((x,y))
assert hist == {91:888,128:481} and len(S) == p*n
special = []
for t in range(p+1):
    count = [0]*p
    for x,y in S:
        count[ell(t,x,y)] += 1
    if len(set(count)) > 1:
        special.append(t)
    if t in profiles:
        a,c = profiles[t]
        assert count == [R(a,c,u) for u in range(p)]
    else:
        assert count == [n]*p
assert set(special) == set(profiles) and len(special) == 8
print("PASS: |S|=481; W histogram", dict(sorted(hist.items())))
print("PASS: 8 special directions", special, "; 30 constant directions")
