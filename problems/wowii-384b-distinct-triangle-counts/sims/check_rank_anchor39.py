#!/usr/bin/env python3
"""Exact scalar certificate for the odd high core h=37 of WOWII 384b.
See ../im-results/rank-anchor-39-agent21.md. No third-party dependencies.
"""
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations
from math import comb

H=37
TARGET=19
RANKS=tuple(range(2,H+2))

def C(n,k):return comb(n,k) if 0<=k<=n else 0

def deg(t,a=0,g=0,v=0):
    d=max(3,a+g)
    while C(d-g,2)-(d-g-a if a else 0)+v<t:d+=1
    return d

def p2(n,r):return F((n-r)*(n-r-1),n*(n-1))

def ptypes(n,r,a,s):
    return (p2(n,r),F(a-s,a)*F(n-r,n),p2(a,s),F(n-r,n),F(a-s,a))

@lru_cache(None)
def loss(n,r,a,s,d,q,b):
    return F(r,n)*sum((F(C(q,i)*C(a-q,s-i)*C(d-q,j)*C(n-1-d+q,r-1-j),C(a,s)*C(n-1,r-1))
        for i in range(min(q,s)+1) for j in range(max(0,b-i),min(d-q,r-1)+1)),F(0))

def profile(up):return {t:max(deg(t),up.get(t,0)) for t in RANKS}

def safe_anchor(a,up,r=20):
    n=H-a-1;s=a-2;ds=profile(up);del ds[C(a,2)]
    L={d:max(loss(n,r,a,s,d,q,d-1) for q in range(min(a,d)+1)) for d in range(3,max(ds.values())+1)}
    assert all(L[d]>=L[d+1] for d in range(3,max(ds.values())))
    out=sorted(ds.values())[:n]
    margin=F(a-1+r)+min(ptypes(n,r,a,s))-sum(L[d] for d in out)-TARGET
    assert margin>0,(a,margin)
    print('safe anchor',a,'margin',margin)


def k4():
    n=33;rA=21;rB=20;w=F(3,10);ds=profile({6:5});del ds[3]
    L={d:max((1-w)*loss(n,rA,3,1,d,q,d-1)+w*loss(n,rB,3,3,d,q,d-1) for q in range(min(3,d)+1)) for d in set(ds.values())}
    p=min((1-w)*x+w*y for x,y in zip(ptypes(n,rA,3,1),ptypes(n,rB,3,3)))
    worst=None;count=0
    for cl in combinations(range(4,H+2),3):
        b=min(F(1),sum(F(C(n-(max(deg(t,3),ds[t])-3),rB-(max(deg(t,3),ds[t])-3)),C(n,rB)) for t in cl))
        margin=(1-w)*(2+rA)+w*(3+rB-b)+p-sum(L[d] for t,d in ds.items() if t not in cl)-TARGET
        assert margin>0,(cl,margin)
        worst=margin if worst is None else min(worst,margin);count+=1
    print('K4 rank triples',count,'margin',worst)


def plain():
    ds=profile({3:4,6:5,10:6,15:7});s=23
    @lru_cache(None)
    def l(t,g=0,v=0):
        d=max(ds[t],deg(t,0,g,v));return loss(H,s,0,0,d-g,0,d-1)
    base=F(s)-sum(l(t) for t in RANKS)-TARGET
    # U = triangle vertex with two distinct high neighbours; each receives (g,v)=(1,1).
    # P = petal triangle: sole high neighbour receives two guaranteed outside neighbours.
    # Z = degree-two count-zero witness: independent of the chosen count-one witness.
    two=min(l(x)+l(y)-l(x,1,1)-l(y,1,1) for x,y in combinations(RANKS,2))
    pet=min(l(t)-l(t,2,1) for t in RANKS)
    a=base+2*p2(H,s)+two
    b=base+F(H-s,H)+pet # petal, ignore the count-zero witness entirely
    assert a>0 and b>0,(a,b)
    print('plain zero-degree-two and petal margins',a,b)


def low_pair():
    n=35;rA=23;rB=21;w=F(1,2);ds=profile({3:4,6:5,10:6,15:7})
    @lru_cache(None)
    def L(d,g=0):
        return max((1-w)*loss(n,rA,2,0,d-g,q,d-1)+w*loss(n,rB,2,2,d-g,q,d-1) for q in range(min(2,d-g)+1))
    def event(t):
        d=max(ds[t],deg(t,0,1,1));return F(C(n-(d-2),rB-(d-2)),C(n,rB))
    gains={t:L(ds[t])-L(max(ds[t],deg(t,0,1,0)),1) for t in RANKS}
    worst=None;count=0
    for x,y in combinations(RANKS,2):
        out=[t for t in RANKS if t not in (x,y)]
        base=(1-w)*(rA+1)+w*(rB+2)-sum(L(ds[t]) for t in out)-TARGET
        margins=(base-w*min(F(1),event(x)+event(y))+min(gains[t] for t in out),base-w*event(x),base-w*event(y))
        assert min(margins)>0,(x,y,margins)
        worst=min(margins) if worst is None else min(worst,*margins);count+=len(margins)
    print('low triangle + leaf cases',count,'margin',worst)

if __name__=='__main__':
    safe_anchor(4,{})
    k4()
    safe_anchor(5,{3:4,6:5})
    safe_anchor(6,{3:4,6:5,10:6})
    plain()
    low_pair()
    print('PASS all odd h=37 branches')
