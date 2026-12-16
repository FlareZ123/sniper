#!/usr/bin/env python3
"""Exact checks for the nonuniform sharp-incidence family; no dependencies."""
from itertools import product
from math import gcd
from functools import reduce


def construct(p, Y):
    assert p >= 3 and Y >= 3
    m = p*(Y-1)
    b = p+1
    B = b**(m-2)
    h = b*B+(B-1)//p
    assert (B-1)%p == 0
    assert all((h+b**j)%p == 0 for j in range(m-1))
    w = [h,B]+[(h+b**j)//p for j in range(m-1)]
    D = [[0]*(m+1) for _ in range(m+1)]
    D[0] = [Y-1]+[-1]*m
    for i in range(1,m+1):
        D[i][0] = D[i][i] = -1
        if i<m:
            D[i][i+1] = b
        else:
            D[i][1] = p
            D[i][2] = 1
    c = [p]+[1]*m
    assert 0 < w[1] < w[2] and all(w[i]<w[i+1] for i in range(1,m)) and w[-1]<w[0]
    assert reduce(gcd,w)==1
    assert sum(w)==Y*h
    assert all(sum(a*t for a,t in zip(row,c))==0 for row in D)
    assert all(sum(w[i]*D[i][j] for i in range(m+1))==0 for j in range(m+1))
    alts = {tuple(1+row[j] for row in D) for j in range(m+1)}
    assert len(alts)==m+1
    assert all(min(y)>=0 for y in alts)
    assert sum(y.count(0) for y in alts)==3*m
    return w,alts


def fiber(w):
    N=sum(w)
    k=len(w)
    order=sorted(range(k),key=lambda j:-w[j])
    d=[w[j] for j in order]
    tailgcd=[0]*(k+1)
    for i in range(k-1,-1,-1):
        tailgcd[i]=gcd(d[i],tailgcd[i+1])
    a=[0]*k
    def rec(i,left):
        if i==k-1:
            if left%d[i]==0:
                a[order[i]]=left//d[i]
                yield tuple(a)
            return
        for q in range(left//d[i]+1):
            v=left-q*d[i]
            if v%tailgcd[i+1]==0:
                a[order[i]]=q
                yield from rec(i+1,v)
    return set(rec(0,N))

if __name__=='__main__':
    for p,Y in [(3,3),(4,3),(3,4),(5,3),(3,5),(4,4)]:
        w,alts=construct(p,Y)
        if len(w)<=11:
            F=fiber(w)
            assert F==alts|{(1,)*len(w)}
            print(f'p={p} Y={Y} k={len(w)} N={sum(w)} fiber={len(F)} exact')
        else:
            print(f'p={p} Y={Y} k={len(w)} N={sum(w)} matrix identities exact')
    for p,Y in product(range(3,14),range(3,11)):
        construct(p,Y)
    print('88 parameter pairs: integrality, distinctness, primitive weights, both kernels, feasibility, and zero incidence verified.')
