#!/usr/bin/env python3
"""Exact arithmetic replay of shortened-repair theorem examples and Hall obstruction."""
from fractions import Fraction as Q
from itertools import permutations
from math import gcd, prod

def crt_coords(h, xs):
    T = prod(xs)
    assert (h*T).denominator == 1
    N = int(h*T)
    return tuple(Q((N*pow(T//x,-1,x))%x,x) for x in xs)

def low_count(C, vs, ms, i):
    j,k = [t for t in range(3) if t != i]
    bound = C-2*(vs[j]+vs[k])
    count = 0
    for u in range(ms[j]-1):
        for v in range(ms[k]-1):
            z = (bound-2*(u*vs[j]+v*vs[k]))//(2*vs[i])
            count += max(0,min(ms[i]-2,z)+1)
    return count, (ms[j]-1)*(ms[k]-1)

def check(n,xs,ms,expected_deficient):
    assert all(gcd(xs[i],xs[j])==1 for i,j in [(0,1),(0,2),(1,2)])
    T=prod(xs); assert T%n==0
    d=T//n; C=T+d
    assert all(C%m==0 and m>=60 for m in ms)
    aa=tuple(T//x for x in xs)
    vs=tuple(C//m for m in ms)
    ns=tuple(gcd(n,x) for x in xs)
    assert prod(ns)==n and min(ns)>1
    assert all(0<2*w<C for w in (d,*aa,*vs))
    assert all(C%a for a in aa) and all(C%x for x in xs)
    assert all((m-1)%k==0 and k*v%x==0 for m,k,v,x in zip(ms,ns,vs,xs))
    theta=crt_coords(Q(C,T),xs)
    assert sum(theta)==Q(C,T)
    assert all(t>Q(1,x) for t,x in zip(theta,xs))
    for a in aa:
        assert all(crt_coords(Q(C-a,T),xs))
    gaps=[]
    for i,v in enumerate(vs):
        f=crt_coords(Q(C-v,T),xs)
        assert f[i]==0 and all(f[j]>0 for j in range(3) if j!=i)
        gap=sum(f)-Q(C-v,T)
        assert gap in (0,1)
        if gap: gaps.append(i)
    assert gaps==expected_deficient
    B=Q(sum((k-1)*v for k,v in zip(ns,vs)),2*T)
    margin=max(theta)-B
    assert margin>0
    hall=[low_count(C,vs,ms,i) for i in range(3)]
    assert all(l>r for l,r in hall)
    print("C",C,"coordinates",theta,"deficient",gaps,"margin",margin,"Hall",hall)

if __name__=="__main__":
    assert Q(60)*Q(7,15)**3/6>1
    for n,xs,ms,gaps in [
        (73278,(16983,644,5605),(190,185,119),[1,2]),
        (178752,(256,6327,2107),(129,172,148),[0,2]),
    ]:
        check(n,xs,ms,gaps)
        for t in range(1,4):
            check(n,tuple(x*(next(p for p in (2,3,7,17,19,59) if x%p==0)**t) for x in xs),ms,gaps)
