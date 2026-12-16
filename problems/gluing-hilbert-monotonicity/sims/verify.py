#!/usr/bin/env python3
"""Exact all-degree certificates; no search or external dependencies."""
from collections import Counter
from math import gcd

def certify(g, p):
    m, l = min(g), max(g)
    f = [1]
    for n in range(1, p+l+m):
        f.append(max([0]+[f[n-a]+1 for a in g if a<=n and f[n-a]>0]))
    assert all(f[p+r]>0 for r in range(m))
    assert all(f[n+m]==f[n]+1 for n in range(p,p+l))
    pre = Counter(s-1 for s in f[:p] if s)
    tail = [f[p+r]-1 for r in range(m)]
    J = max(max(f[:p], default=0),max(tail))
    H = [pre[j]+sum(j>=t for t in tail) for j in range(J+1)]
    assert H[-1]==m
    print("G",g,"P",p,"L",l,"J",J,"H",H,"then constant",m)
    return H

A=[40,41,64,67,72,75]
q,p=3,113
B=sorted([q*a for a in A]+[p])
assert p==41+72 and gcd(p,q)==1 and gcd(40,41)==1
assert all(a<2*min(A) for a in A) and all(b<2*min(B) for b in B)
h=certify(A,904)
assert h==[1,6,18,30,36,38]+[39]*17+[40]
assert all(a<=b for a,b in zip(h,h[1:]))
k=certify(B,1355)
assert k==[1,7,24,50,76,94,101,104,103,106,109,112,113]
assert k[7]>k[8]
print("PASS: genuine gluing, monotone factors at every degree, strict drop in degree 8")
