#!/usr/bin/env python3
"""Exact finite diagnostics for A76's primitive point/covector theorem.
Analytic proof treats every prime power, dimension >=4, and finite list.
"""
from itertools import product
from math import gcd
from random import Random

def eye(d):return tuple(tuple(int(i==j) for j in range(d)) for i in range(d))
def trans(a,i,j,x,n):
    # left multiply by E_ij(x)
    return tuple(tuple((a[k][l]+(x*a[j][l] if k==i else 0))%n for l in range(len(a))) for k in range(len(a)))
def elem(d,i,j,x,n):return trans(eye(d),i,j,x,n)
def apply(a,v,n):return tuple(sum(x*y for x,y in zip(row,v))%n for row in a)
def transpose(a):return tuple(zip(*a))
def comm(d,i,j,k,a,b,n):
    m=eye(d)
    for r,s,x in [(j,k,-b),(i,j,-a),(j,k,b),(i,j,a)]:m=trans(m,r,s,x,n)
    assert m==elem(d,i,k,a*b,n)

def check(n,d,rounds):
    rng=Random(n*100+d)
    vecs=[v for v in product(range(n),repeat=d) if gcd(n,*v)==1]
    for _ in range(rounds):
        a=eye(d)
        for _ in range(2*d*d):
            i,j=rng.sample(range(d),2); a=trans(a,i,j,rng.randrange(n),n)
        at=transpose(a)
        assert sum(apply(a,v,n)==v for v in vecs)==sum(apply(at,v,n)==v for v in vecs)
    # Check every stabilizer elementary generator has explicit commutator
    # witnesses inside H (point stabilizer of e0) when d>=4.
    if d>=4:
        for i,j in product(range(d),repeat=2):
            if i==j or j==0:continue
            k=next(k for k in range(1,d) if k not in (i,j))
            for x in range(n):comm(d,i,k,j,x,1,n)
        # H-action differences on basis generate all V; K-action differences
        # generate ker(e0^*) and never leave it.
        basis=eye(d)
        for i in range(d):
            j=next(j for j in range(1,d) if j!=i)
            v=apply(elem(d,i,j,1,n),basis[j],n)
            assert tuple((v[k]-basis[j][k])%n for k in range(d))==basis[i]
        for i in range(1,d):
            v=apply(elem(d,i,0,1,n),basis[0],n)
            assert tuple((v[k]-basis[0][k])%n for k in range(d))==basis[i]
    print('n=%d d=%d primitive count=%d fixed-count pairs=%d PASS'%(n,d,len(vecs),rounds))

# Exhaust all determinant-one 2x2 matrices in small rings for the character
# equality, not just transvection-generated samples.
for n in (2,3,4,5,6,8,9):
    vecs=[v for v in product(range(n),repeat=2) if gcd(n,*v)==1]
    count=0
    for a,b,c,d in product(range(n),repeat=4):
        if (a*d-b*c)%n!=1:continue
        g=((a,b),(c,d)); gt=transpose(g)
        assert sum(apply(g,v,n)==v for v in vecs)==sum(apply(gt,v,n)==v for v in vecs)
        count+=1
    print('n=%d exhaustive SL2 fixed primitive counts: %d PASS'%(n,count))
for n,d,rounds in [(2,4,64),(3,4,64),(4,4,64),(5,4,64),(8,4,32),(9,4,32),(12,3,32)]:check(n,d,rounds)
