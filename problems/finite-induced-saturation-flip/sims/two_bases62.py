#!/usr/bin/env python3
"""Exact combinatorial checks of the two-base witnesses, not extrapolation.
The analytic theorem uses a general binary basis and translation avoidance;
Lean separately checks the arbitrary-field star-minor independence lemma.
"""
from random import Random
S0=(3,7,11,12,13,14)
def bit(x,s): return (x&s).bit_count()&1
def support(x,col):
    s,b=col; return bit(x,s)^b

def basis_without(S, forbidden):
    span={0}; basis=[]
    for s in S:
        if s!=forbidden and s not in span:
            basis.append(s);span |= {x^s for x in span}
    return basis

def construction(t,j):
    d=4*t;N=1<<d
    S=tuple(s<<(4*k) for k in range(t) for s in S0)
    B=basis_without(S,j[0]);assert len(B)==d
    a,b=[s for s in S if s not in B and s!=j[0]][:2]
    inv={sum(bit(x,s)<<i for i,s in enumerate(B)):x for x in range(N)}
    assert len(inv)==N
    dual=[inv[1<<i] for i in range(d)];v=inv[N-1]
    stencil=[0]+dual+[v]+[v^w for w in dual]
    assert len(stencil)==2*(d+1)
    return B,a,b,dual,v,stencil,N

def two_stars(c,j,bad):
    B,a,b,dual,v,T,N=c
    forbidden={x^s for x in bad for s in T}
    assert len(forbidden)<N
    x=next(x for x in range(N) if x not in forbidden)
    A0=[(s,bit(x,s)) for s in B]+[(a,bit(x,a)^1)]
    A1=[(s,bit(x^v,s)) for s in B]+[(b,bit(x^v,b)^1)]
    assert len(set(A0+A1))==len(A0+A1) and j not in A0+A1
    for y,cols in ((x,A0),(x^v,A1)):
        rows=[y^w for w in dual]+[y]
        assert not set(rows)&bad
        for i,z in enumerate(rows):
            for k,col in enumerate(cols):
                if i==k: assert support(z,col)==1
                elif k<len(B): assert support(z,col)==0
    return x

if __name__=='__main__':
    count=0
    for s in [s<<(4*k) for k in range(2) for s in S0]:
        for b in (0,1):
            j=(s,b);c=construction(2,j)
            for bad in range(256): two_stars(c,j,{bad});count+=1
    print('t=2 exhaustive avoided columns and singleton bad rows:',count)
    rng=Random(6202);count=0
    for s in [s<<(4*k) for k in range(3) for s in S0]:
        for b in (0,1):
            j=(s,b);c=construction(3,j)
            k=(4096-1)//len(c[-2]);assert k==157
            for _ in range(8):
                bad=set(rng.sample(range(4096),k))
                two_stars(c,j,bad);count+=1
    print('t=3 maximal allowed corruption, seeded exact stars:',count)
