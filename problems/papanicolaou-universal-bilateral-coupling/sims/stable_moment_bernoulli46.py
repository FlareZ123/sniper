#!/usr/bin/env python3
"""Exact independent checks for the all-order stable tree moment theorem.
Standard library only. Finite checks are not a proof of the analytic theorem.
"""
from collections import defaultdict
from fractions import Fraction as Q
from functools import lru_cache
from math import comb, prod
import random

def uniform_polynomials(N):
    # F_0=(1-v)/2, v=sqrt(1-4X).  F_n is a Laurent polynomial.
    F=[{0:Q(1,2),1:Q(-1,2)}]
    for n in range(1,N+1):
        a=defaultdict(Q)
        for e,c in F[n-1].items():
            a[e-1]+=e*c/2
            a[e-3]-=e*c/2
        for i in range(1,n):
            for e,c in F[i].items():
                for j,b in F[n-i].items():
                    a[e+j-1]+=c*b
        a={e:c for e,c in a.items() if c}
        assert sum(a.values())==0
        assert all(1-3*n<=e<=1-n and (e-(1-n))%2==0 for e in a)
        F.append(a)
    return F

def bernoulli(N):
    b=[Q(1)]
    for n in range(1,N+1):
        b.append(-sum(comb(n+1,k)*b[k] for k in range(n))/(n+1))
    return b

def odd_df(n):
    return prod(range(1,n+1,2))

def verify_pure(H):
    b=bernoulli(2*H)
    F=uniform_polynomials(2*H)
    for h in range(1,H+1):
        a=F[2*h]
        q=sum(c*sum(Q(2,2*j-1) for j in range((1-e)//2)) for e,c in a.items())
        pure=2*q/odd_df(2*h-3)
        assert pure==b[2*h]/(h*odd_df(2*h-1))!=0
        print("pure",2*h,pure)
    print("PASS pure coefficients:",H)

def tree_moments(x,N):
    # Independently sum every ordered full binary tree, via labeled subsets.
    d=len(x)
    @lru_cache(None)
    def F(mask):
        s=sum(x[i] for i in range(d) if mask>>i&1)
        if mask&(mask-1)==0:
            return tuple(s**j for j in range(N+1))
        a=[0]*(N+1)
        t=(mask-1)&mask
        while t:
            y,z=F(t),F(mask^t)
            for i in range(N+1):
                a[i]+=sum(y[j]*z[i-j] for j in range(i+1))
            t=(t-1)&mask
        for i in range(1,N+1):
            a[i]+=s*a[i-1]
        return tuple(a)
    return F((1<<d)-1)

def partitions(n,m=2):
    if n==0:
        yield ()
    for i in range(m,n+1):
        for p in partitions(n-i,i):
            yield (i,)+p

COEFFICIENTS={
    8:(5443200,[1143,-2412,352,1440,-384,468,-432]),
    10:(359251200,[7665,-28668,5264,27696,-11904,17244,-18576,-1504,6144,-12192,3456,5760])
}
SAMPLES={
    8:[[1,-1],[-2,5,3,-3,4,-7],[-5,-5,-4,0,5,9],[-5,-5,-3,3,-1,3,0,8],
       [-4,1,2,0,-3,2,2],[-4,2,3,4,-5],[1,3,-1,5,2,1,-3,-8]],
    10:[[1,-5,4],[5,3,-3,4,-9],[-5,-5,-4,0,5,-5,-5,-3,3,19],[3,0,-4,1,2,-2],
        [-3,2,2,-4,2,3,-2],[1,-2,1],[3,2,-1,-3,-4,4,-1],[-4,4,0,2,1,-3,0],
        [-1,0,-2,-4,4,-2,4,1],[-4,-1,-4,0,3,-3,9],[3,5,4,5,4,-3,-18],
        [3,1,-1,2,4,-1,-1,-5,1,-3]]
}

def rank(rows):
    a=[[Q(x) for x in row] for row in rows]
    p=0
    for j in range(len(a[0])):
        k=next((k for k in range(p,len(a)) if a[k][j]),None)
        if k is None: continue
        a[p],a[k]=a[k],a[p]
        z=a[p][j]
        a[p]=[x/z for x in a[p]]
        for k in range(p+1,len(a)):
            z=a[k][j]
            if z: a[k]=[x-z*y for x,y in zip(a[k],a[p])]
        p+=1
        if p==len(a): break
    return p

def verify_moments(n):
    denom,coeff=COEFFICIENTS[n]
    ps=list(partitions(n))
    rng=random.Random(46+n)
    rows=[]
    samples=SAMPLES[n]+[[1,-1,0,0],[2,-3,1],[-3,-2,1,4]]
    for d in range(3,9):
        x=[rng.randrange(-5,6) for _ in range(d-1)]
        samples.append(x+[-sum(x)])
    for k,x in enumerate(samples):
        assert sum(x)==0
        p={j:sum(a**j for a in x) for j in range(2,n+1)}
        row=[prod(p[i] for i in part) for part in ps]
        if k<len(SAMPLES[n]): rows.append(row)
        F=tree_moments(x,n)
        normal=prod(2*len(x)-1+2*j for j in range(n//2))
        assert F[n]*denom==F[0]*normal*sum(c*r for c,r in zip(coeff,row)),(n,x)
        assert all(F[j]==0 for j in range(1,n+1,2))
    assert rank(rows)==len(ps)==len(rows)
    print("PASS moment",n,"independent calibration rank",len(ps),"rows",len(samples))

if __name__=="__main__":
    verify_pure(20)
    verify_moments(8)
    verify_moments(10)
