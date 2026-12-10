#!/usr/bin/env python3
"""Exact integer profile certificate for C5=3439 and equality (Agent 67).
Uses the Lev--Rudnev shell-order projection bound, Thm 1 and eq (9),
arXiv:1610.02504v2. No floating point, external optimizer, or dependencies.
"""
from math import prod
from functools import lru_cache
from bisect import bisect_right
from itertools import product

@lru_cache(None)
def g(d,n):
    if n==0: return 0
    if d==1: return 1
    k=1
    while (k+1)**d<=n: k+=1
    a=[k]*d
    for i in range(d):
        if prod(a)//k*(k+1)<=n: a[i]+=1
        else: break
    m=prod(a)
    return sum(m//x for x in a)+g(d-1,n-m)

def hulls_of(F,L,upper):
    """Hull for points (x,F[x]), L<=x<=cap, for every cap."""
    hulls=[]; h=[]
    for m in range(len(F)):
        if m>=L:
            while len(h)>1:
                left=(F[h[-1]]-F[h[-2]])*(m-h[-1])
                right=(F[m]-F[h[-1]])*(h[-1]-h[-2])
                if (left<=right if upper else left>=right): h.pop()
                else: break
            h.append(m)
        hulls.append(tuple(h))
    return hulls

def hull_bound(F,H,L,k,e,cap,upper):
    """Integer Jensen bound on sum F[x] for k parts in [L,cap], sum e."""
    bad=-1000000 if upper else 1000000
    if k==0: return 0 if e==0 else bad
    if e<k*L or e>k*cap: return bad
    if e==k*cap: return k*F[cap]
    h=H[cap]; j=bisect_right(h,e//k)-1
    x,y=h[j],h[j+1]
    num=k*F[x]*(y-x)+(e-k*x)*(F[y]-F[x]); den=y-x
    return num//den if upper else -((-num)//den)

N=3429; L=289
assert all(g(4,n)>=n for n in range(1,L)) and g(4,L)==L-1
assert all(g(5,n)>=n for n in range(1,3414)) and g(5,3414)==3413
F=[i-g(4,i) for i in range(N+1)]; H=hulls_of(F,L,True)

def profiles(e,a):
    out=[]
    def go(xs,rem,slack):
        k=a-len(xs)
        if k==0:
            if rem==0 and slack>xs[0]: out.append(tuple(xs))
            return
        cap=xs[-1] if xs else rem
        for x in range(max(L,(rem+k-1)//k),min(cap,rem-L*(k-1))+1):
            new=slack+F[x]
            if new+hull_bound(F,H,L,k-1,rem-x,x,True)<=(xs[0] if xs else x): continue
            go(xs+[x],rem-x,new)
    go([],e,0)
    return out

expected=[1,4,2,2,2,4,16,38,42,35,40,75,230,459,567,527]
for e,num in zip(range(3414,N+1),expected):
    for a in range(7,e//L+1): assert not profiles(e,a)
    ps=profiles(e,6); assert len(ps)==num
    if e==3414: assert ps==[(625,625,625,625,625,289)]
    for p in ps:
        ex=e-1-p[0]-sum(g(4,x) for x in p)
        assert ex>=0
        if e<=3419:
            assert p[4]>=623 and p[0]<=625 and p[0]+ex<=627
            assert all(619<=x<=625 and g(4,x)+ex<=507 for x in p[:5])
        else:
            assert any(619<=x<=625 and g(4,x)+ex<=507 for x in p)

# A 4D slice with no singleton fibers and <=6 colors on each axis:
# each 3D slice is between 2^3 and 6^3 points. Exclude axes 3,4,6.
L3=8; G=[g(3,x) for x in range(217)]; H3=hulls_of(G,L3,False)
@lru_cache(None)
def poss(n,a,p):
    def go(k,rem,cap,budget):
        if k==0: return rem==0 and budget>=0
        if hull_bound(G,H3,L3,k,rem,cap,False)>budget: return False
        for x in range(max(L3,(rem+k-1)//k),min(cap,rem-L3*(k-1))+1):
            if go(k-1,rem-x,x,budget-G[x]): return True
        return False
    return any(go(a-1,n-m,m,p-m-G[m]) for m in range(max(L3,(n+a-1)//a), min(216,n-(a-1)*L3)+1))
for n in range(619,626):
    for a in (3,4,6): assert not poss(n,a,507),(n,a)

# Literal optimal proper witness, borrowed face color, 3414 tuples.
def ordinary(d):
    if d==1: return {(0,),(1,)}
    return set(product(range(d),repeat=d)) | {x+(d,) for x in ordinary(d-1)}
k=5
core=set(product(*(range(k*i,k*(i+1)) for i in range(k))))
face=ordinary(k-1)
assert all(x[0]<k-1 and max(x)<k for x in face)
W=core | {tuple(k*i+v for i,v in enumerate(x))+(k-1,) for x in face}
assert len(W)==3414 and all(len(set(t))==k for t in W)
support=len(set().union(*map(set,W)))
proj=[len({t[:i]+t[i+1:] for t in W}) for i in range(k)]
assert support==25 and sum(proj)==3413
print('PASS: 2044 outer profiles, 21 inner exclusions; literal',len(W),proj,support,'cost',len(W)+support)
