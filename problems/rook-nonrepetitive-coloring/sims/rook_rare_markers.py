#!/usr/bin/env python3
"""Deterministic rare-marker construction; exact palette count and finite state audit."""
from fractions import Fraction
from math import isqrt
from collections import Counter

def local(b):
    all1=(1<<b)-1
    m=isqrt(b)//2
    if not m:
        return {all1:b-1},lambda z: all1 if not(z>>(b-1)&1) else None,Fraction(1,2**b),Fraction(1,2)
    pivots=list(range(b-1,b-m-1,-1))
    qs=[list(range(i*m,(i+1)*m)) for i in range(m)]
    assert m+m*m<=b
    markers={all1^(1<<q):p for p,qq in zip(pivots,qs) for q in qq}
    def target(z):
        for p,qq in zip(pivots,qs):
            if not (z>>p&1):
                for q in qq:
                    if not(z>>q&1):return all1^(1<<q)
                return None
        return None
    return markers,target,Fraction(m*m,2**b),(1-Fraction(1,2**m))**2

def count_ratio(t):
    ratio=Fraction(1)
    for b in range(1,t+1):
        _,_,p,e=local(b)
        q=1-p-e/2
        ratio=p+q*ratio
    return ratio

def construct(t,extra=0):
    blocks=[];off=0
    for b in range(1,t+1):
        M,target,p,e=local(b);mask=(1<<b)-1
        assert len(M)==p*(1<<b)
        assert sum(target(z) is not None for z in range(1<<b))==e*(1<<b)
        for z in range(1<<b):
            w=target(z)
            if w is not None:
                assert z not in M and w in M and z&~w==0 and (z^w).bit_length()-1==M[w]
        blocks.append((off,mask,M,target));off+=b
    k=off+extra; n=1<<k
    labels={}
    for w in range(1,n):
        labels[w]=w.bit_length()-1
        for off,mask,M,target in blocks:
            v=(w>>off)&mask
            if v in M:labels[w]=off+M[v]
    spaces=[]
    for z in range(n):
        gens=[]
        for off,mask,M,target in blocks:
            v=(z>>off)&mask
            if v in M:gens=[]
            else:
                w=target(v)
                if w is not None:gens.append((v^w)<<off)
        W={0}
        for d in gens:W|={d^v for v in W}
        assert all(not(d&z) and labels[z^d]==d.bit_length()-1 for d in W if d)
        spaces.append(W)
    count=sum(n//len(W) for W in spaces)
    assert count==count_ratio(t)*n*n
    return k,spaces,count,Counter(len(W) for W in spaces)

if __name__=='__main__':
    from rook_subspace import coloring,check_stroll
    for t,extra in [(1,0),(2,0),(2,2),(3,0),(4,0),(5,0)]:
        k,spaces,count,hist=construct(t,extra)
        print('finite',t,extra,k,count,dict(sorted(hist.items())),check_stroll(k,coloring(k,spaces)) if k<=6 else None,flush=True)
    for t in (10,20,50,100,200):
        r=count_ratio(t)
        print('ratio',t,t*(t+1)//2,float(r),float(r*2**t/t**2),flush=True)
