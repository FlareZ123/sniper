#!/usr/bin/env python3
"""Exact terminal-polynomial transfers for Dyck height <=4, Agent 106."""
from collections import defaultdict
from itertools import groupby
from functools import lru_cache


def add(a,b):
    z=[0]*max(len(a),len(b))
    for i,x in enumerate(a): z[i]+=x
    for i,x in enumerate(b): z[i]+=x
    return tuple(z)


def mul(a,b):
    z=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): z[i+j]+=x*y
    return tuple(z)


def scale(a,k): return tuple(k*x for x in a)


def trim(a):
    i=len(a)
    while i and not a[i-1]:i-=1
    return a[:i] or (0,)


@lru_cache(None)
def local(a,c):
    if c==0:return (1,)
    if c==1:return (0,1)
    return add(mul((c-1,1),local(a,c-1)),scale(mul((0,1),local(a,c-2)),(c-1)*(a+c-2)))


def transfer(H):
    F,U=(1,),(0,)
    i=0
    for v,it in groupby(H):
        c=len(list(it));a=i+1-v
        assert 0<=a<=a+c-1<=3
        if a<=1:
            G=mul(local(a,c),F)
            V=scale(mul(local(a,c-2),F),c-1) if c>=2 else (0,)
        elif c==1:
            C=(1,2) if a==2 else (2,3)
            G=mul((0,1),add(F,mul(C,U)));V=mul((0,1),U)
        else:
            assert a==2 and c==2
            G=add(mul((0,3,1),F),mul((0,3,10,5),U))
            V=add(F,mul((0,1,1),U))
        F,U=trim(G),trim(V);i+=c
    return F


@lru_cache(None)
def factor_height3(H):
    n=len(H)
    if n==0:return (1,)
    M=H[-1];r=n-M;c=H.count(M)
    assert 0<=r<=2 and c<=r+1
    if r<=1:return mul((c-1,1),factor_height3(H[:-1]))
    s=0
    while s<n-1 and H[n-2-s]==H[n-1-s]-1:s+=1
    c=H.count(H[n-1-s]);assert c in (2,3)
    P=H[:n-s-c];qpow=s+c-2
    fac=(s,2+2*s,1) if c==2 else (2+2*s,5+4*s,1)
    return mul((0,)*qpow+fac,factor_height3(P))


def literal(N):
    """Independent physical binary-gap insertion, no deficit reverse recurrence."""
    D={():[1]}
    for m in range(N):
        E=defaultdict(lambda:[0]*(m+2))
        for S,p in D.items():
            for g in range(2*m+1):
                T=tuple(sorted([x+2*(x>g) for x in S]+[g+1,g+2])[1:])
                lucky=not S or g<S[0]
                out=E[T]
                for i,x in enumerate(p):out[i+lucky]+=x
        D=dict(E)
        yield m+1,D


def deficit(S):
    n=len(S)
    return tuple(n+1-(p-j) for j,p in reversed(list(enumerate(S,1))))


def strip(p):return tuple(p[next(i for i,v in enumerate(p) if v):])


@lru_cache(None)
def rr(p):
    import sympy as sp
    q=sp.Symbol('q');P=sp.Poly.from_list(list(reversed(p)),q)
    return all(f.count_roots(-sp.oo,sp.oo)==f.degree() for f,e in P.sqf_list()[1])


def main():
    import math
    counts=[0,0];counterexamples=[]
    H0=(1,1,2,2,2,3,5,5,6,7,8)
    for n,D in literal(11):
        assert len(D)==math.comb(2*n,n)//(n+1)
        c3=c4=0
        for S,p in D.items():
            H=deficit(S);h=max(i+1-v for i,v in enumerate(H))
            assert min(H)>=1 and max(H)<=n and all(v<=i+1 for i,v in enumerate(H))
            if h<=3:
                assert transfer(H)==tuple(p),(H,transfer(H),p)
                c4+=1
                if h<=2:
                    assert factor_height3(H)==tuple(p);c3+=1
                if n<=10:assert rr(strip(p)),(H,p)
            if H==H0:
                assert n==11 and tuple(p)==(0,0,0,0,0,0,48,246,430,286,55,1)
                assert not rr(strip(p));counterexamples.append(H)
        counts[0]+=c3;counts[1]+=c4
        print(n,c3,c4,flush=True)
    assert counterexamples==[H0]
    print('PASS: height<=3 factorization, height<=4 transfer; cumulative counts',counts)
    print('All height<=4 through n=10 real-rooted by exact squarefree Sturm; n=11 witness nonreal.')


if __name__=='__main__':main()
