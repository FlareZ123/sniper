#!/usr/bin/env python3
"""Exact rational-z diagnostic; the analytic theorem does not depend on tests."""
from fractions import Fraction as F
from itertools import product
from random import Random

def q_direct(A,N,z):
    A=sorted(a for a in A if a)
    c=sum(N-a for a in A)
    val=z**c
    for a in A:
        val-=z**(c+a)
        c+=2*a-N
        val+=z**c
    return val/z**sum(min(a,N-a) for a in A)

def coverage_data(N,z):
    h=(N-1)//2
    x=[F(1)]+[z**(N-2*b) for b in range(1,h+1)]
    rho=[F(0)]+[(1-z**b)*x[b]/(1-x[b]) for b in range(1,h+1)]
    alpha=[F(0)]+[rho[b]-rho[b-1] for b in range(1,h+1)]
    P=sum(z**min(b,N-b) for b in range(N)); p=[z**min(b,N-b)/P for b in range(N)]
    S=[F(0)]+[sum(p[b]*(1-x[b]) for b in range(a,h+1)) for a in range(1,h+1)]
    central=(1-z**(N//2)) if N%2==0 else F(0)
    return h,x,alpha,p,S,central

def q_cover(A,N,data):
    h,x,alpha,p,S,C=data
    val=F(1)+C*A.count(N//2)
    for a in range(1,h+1):
        low=high=F(1)
        for b in A:
            if a<=b<=h:low*=x[b]
            if a<=N-b<=h:high*=x[N-b]
        val+=alpha[a]*(2-low-high)
    return val

def J(n,N,data):
    h,x,alpha,p,S,C=data
    return 1+2*sum(alpha[a]*(1-(1-S[a])**n) for a in range(1,h+1))+C*p[N//2]*n

def check(N,k,m,f,z):
    data=coverage_data(N,z)
    h,x,alpha,p,S,C=data
    means=[F(0)]*k; val=F(0)
    for phases in product(range(N),repeat=m):
        A=[[] for _ in range(k)];prob=F(1)
        for l,b in enumerate(phases):
            prob*=p[b]
            if b:A[f[l][b]].append(b)
        q=[q_cover(a,N,data) for a in A]
        mul=F(1)
        for g in range(k):
            means[g]+=prob*q[g];mul*=q[g]
        val+=prob*mul
    q,r=divmod(m,k);mean_bound=(k-r)*J(q,N,data)+r*J(q+1,N,data)
    prod=F(1)
    for u in means:prod*=u
    assert val<=prod<=(sum(means)/k)**k<=(mean_bound/k)**k
    if r==0 and any(len(set(row[1:]))>1 for row in f):assert val<J(q,N,data)**k

if __name__=='__main__':
    rng=Random(38); count=0
    for N in range(2,13):
        for z in [F(1,5),F(2,3),F(9,10)]:
            data=coverage_data(N,z)
            for _ in range(100):
                A=[rng.randrange(N) for _ in range(rng.randrange(9))]
                assert q_direct(A,N,z)==q_cover(A,N,data)
                count+=1
    models=0
    for N,k,m in [(3,2,4),(4,2,4),(5,2,3),(5,3,3),(6,3,3),(7,3,2),(4,3,4),(3,3,6)]:
        for _ in range(5):
            f=[[rng.randrange(k) for b in range(N)] for l in range(m)]
            check(N,k,m,f,F(2,3));models+=1
    print(f'PASS {count} exact coverage identities and {models} phase models at rational z')
