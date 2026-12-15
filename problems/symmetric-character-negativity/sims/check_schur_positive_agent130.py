#!/usr/bin/env python3
"""Exact checks of the growing-tail Schur-positive criterion."""
from collections import Counter
from fractions import Fraction as F
from itertools import product
from math import comb
from random import Random
from check_growing_tail_agent130 import partitions, stable

def criterion(m, counts, k):
    if m == 0:
        return False
    h = F(2*k, m)
    if not 0 < h < F(1,2):
        return False
    return h/(1-h)+sum(F(j*c,m)*h**(j-1)/(1-h**j)
                         for j,c in counts.items() if 2<=j<=k) <= F(1,2)

def coeffs(m,counts,k):
    a=[comb(m,d) if d<=m else 0 for d in range(k+1)]
    for j,c in counts.items():
        if j<2 or j>k:
            continue
        for _ in range(c):
            for d in range(k,j-1,-1):
                a[d]-=a[d-j]
    return a

def verify(m,counts,k,check_chars=True):
    assert criterion(m,counts,k)
    h=F(2*k,m)
    checked=0
    js=sorted(j for j in counts if 2<=j<=k)
    for b in product(*(range(min(counts[j],k//j)+1) for j in js)):
        ell=sum(j*x for j,x in zip(js,b))
        if ell>k:
            continue
        a=coeffs(m,{j:counts[j]-x for j,x in zip(js,b)},k)
        for d in range(1,k+1):
            assert a[d]>0 and 2*d*a[d]>=m*a[d-1]
        d=k-ell
        assert a[d]>sum(a[:d])
        for i in range(1,d+1):
            assert a[d-i]<=h**i*a[d]
        checked+=1
    count=0
    if check_chars:
        mu=tuple(sorted((1,)*m+tuple(j for j,c in counts.items() for _ in range(c)),reverse=True))
        n=sum(mu)
        for nu in partitions(k):
            assert n-k>=nu[0]
            assert stable(nu,mu)>0,(m,counts,k,nu,mu)
            count+=1
    return checked,count

def main():
    profiles=coefs=chars=0
    for n in range(2,27):
        for mu in partitions(n):
            m=mu.count(1)
            counts=Counter(j for j in mu if j>=2)
            for k in range(1,n//2+1):
                if criterion(m,counts,k):
                    c,d=verify(m,counts,k)
                    profiles+=1; coefs+=c; chars+=d
    rng=Random(130038)
    for _ in range(360):
        k=rng.randrange(1,13)
        m=rng.randrange(6*k,40*k+1)
        counts={j:rng.randrange(0, 3*k+1) for j in range(2,k+1)}
        counts={j:c for j,c in counts.items() if c}
        if criterion(m,counts,k):
            c,d=verify(m,counts,k)
            profiles+=1;coefs+=c;chars+=d
    print('positive criterion profiles:',profiles,'residual polynomials:',coefs,'tail character values:',chars)

if __name__=='__main__':
    main()
