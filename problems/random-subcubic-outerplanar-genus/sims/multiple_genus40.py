#!/usr/bin/env python3
"""Exact integer diagnostics for scale-separated subforest matching polynomials."""
from math import comb
from fractions import Fraction
import argparse


def mul(a,b,cap=None):
    n=len(a)+len(b)-1 if cap is None else min(len(a)+len(b)-1,cap+1)
    c=[0]*n
    for i,x in enumerate(a[:n]):
        if x:
            for j,y in enumerate(b[:n-i]):
                c[i+j]+=x*y
    return c


def plus(a,b):
    return [(a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0) for i in range(max(len(a),len(b)))]


def states(children):
    # Exact A, B where B marks root increment one.
    a=[1]; tot=[1]
    for u,v in children:
        a=mul(a,plus(u,[2*x for x in v]))
        tot=mul(tot,[2*x for x in plus(u,v)])
    delta=[(tot[i] if i<len(tot) else 0)-(a[i] if i<len(a) else 0) for i in range(max(len(a),len(tot)))]
    assert min(delta)>=0
    b=[0]+delta
    while len(b)>1 and not b[-1]: b.pop()
    return a,b


def module(r):
    s=3*r-2; q=2**r-1
    a=[comb(s,j)*(2*q)**j for j in range(s+1)]
    b=[0]+[comb(s,j-1)*(2**s-2**(j-1))*q**(j-1) for j in range(1,s+1)]
    return a,b


def path(m):
    assert m>=1
    a,b=[1],[0]
    for _ in range(m-1):
        a,b=plus(a,[2*x for x in b]),[0]+a
    # Remove trailing structural zeros.
    while len(a)>1 and a[-1]==0:a.pop()
    while len(b)>1 and b[-1]==0:b.pop()
    return a,b


def hub(rs,m):
    modules=[module(r) for r in rs]
    if m:modules.append(path(m))
    p=[1]; a=[1]; L=2*max(rs)
    for u,v in modules:
        p=mul(p,plus(u,v));a=mul(a,plus(u,[2*x for x in v]))
    w=2**(L+len(modules))
    z=plus(a,[0]+[w*x for x in p])
    for j,c in enumerate(a):z[j+1]-=c
    assert min(z)>=0
    while len(z)>1 and z[-1]==0:z.pop()
    ss=[3*r-2 for r in rs]
    idx=[sum(ss[i+1:])+2*r for i,r in enumerate(rs)]
    k=L+len(rs)+sum(s*(r+1) for s,r in zip(ss,rs))+m
    leaves=L+sum(s*r for s,r in zip(ss,rs))+int(m>0)
    assert sum(z)==2**k
    return z,idx,k,leaves


def ratio(p,j):return Fraction(p[j-1]*p[j+1],p[j]**2)


def test():
    # Independently test closed formula against literal recurrence for small r.
    for r in range(1,7):
        child=states([([1],[0])]*r)
        assert module(r)==states([child]*(3*r-2))
    for r in range(1,40):
        a,b=module(r);f=plus(a,b);s=3*r-2;q=2**r-1
        for h in range(1,s+1):
            assert 2*q*f[h-1]<=3*s*f[h]
            if h<s:assert f[h+1]<=2*q*s*f[h]
    for rs,m in [([17,68],0),([20,80],300),([30,120],500),([24,96],2000)]:
        z,idx,k,l=hub(rs,m)
        vals=[ratio(z,j) for j in idx]
        assert all(v>1 for v in vals)
        print(f'r={rs}, filler={m}, k={k}, leaves={l}, min_n={2*k+l}, indices={idx}, ratios={[float(v) for v in vals]}',flush=True)
    print('PASS: module formula, coefficient bounds, literal hub counts and simultaneous strict violations')


if __name__=='__main__':
    test()
