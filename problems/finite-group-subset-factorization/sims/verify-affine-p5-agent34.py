#!/usr/bin/env python3
"""Replay exact (5,24,5) factorization, no third-party dependencies."""
from itertools import product
p=5
I=(1,0,0,1)
def mm(a,b):
    return tuple((a[2*i]*b[j]+a[2*i+1]*b[2+j])%p
                 for i in range(2) for j in range(2))
def inv(a):
    return (a[3],-a[1]%p,-a[2]%p,a[0])
def mv(a,v):
    return ((a[0]*v[0]+a[1]*v[1])%p,(a[2]*v[0]+a[3]*v[1])%p)
def subgroup(gens):
    S={I}; todo=[I]
    while todo:
        h=todo.pop()
        for a in gens:
            k=mm(h,a)
            if k not in S:
                S.add(k); todo.append(k)
    return S
Q=subgroup([(0,1,4,0),(0,2,2,0)])
assert len(Q)==8
SL=[a for a in product(range(p),repeat=4)
    if (a[0]*a[3]-a[1]*a[2])%p==1]
H=[I]+sorted(h for h in SL if h!=I and
             {mm(mm(h,q),inv(h)) for q in Q}==Q)
assert len(H)==24
f=[0,1,4,2,0,1,3,2,1,2,1,4,4,3,4,3,2,2,0,1,0,4,3,0]
K=[0,1,2,8,21]
W=[(0,0),(0,3),(3,0),(2,3),(0,0)]
F=dict(zip(H,f))
A=[((0,t),I) for t in range(p)]
B=[((v,0),h) for v,h in zip(f,H)]
C=[(mv(inv(H[k]),w),inv(H[k])) for k,w in zip(K,W)]
for g in H:
    assert sorted((F[mm(g,H[k])]+mv(g,w)[0])%p
                  for k,w in zip(K,W))==list(range(p))
def gm(x,y):
    u,h=x;v,k=y;z=mv(h,v)
    return (((u[0]+z[0])%p,(u[1]+z[1])%p),mm(h,k))
products=[gm(gm(a,b),c) for a,b,c in product(A,B,C)]
expected={(v,h) for v in product(range(p),repeat=2) for h in H}
assert len(products)==len(set(products))==len(expected)==600
assert set(products)==expected
print("24 scalar permutations and 600 distinct products PASS")
