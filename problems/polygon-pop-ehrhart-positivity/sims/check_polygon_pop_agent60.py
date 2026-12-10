#!/usr/bin/env python3
"""Exact finite certificate for the polygon POP positivity threshold."""
from math import comb
from fractions import Fraction as F

def trace_powers(t,N):
    ds=[(-1)**k*comb(t+k,2*k) if k<=t else 0 for k in range(N+1)]
    a=[0]*(N+1)
    for n in range(1,N+1):
        a[n]=-n*ds[n]-sum(ds[k]*a[n-k] for k in range(1,min(n-1,t)+1))
    return a

def all_samples(N):
    a=[[0]*(2*n+3) for n in range(N+1)]
    S=[0]*(N+1); T=[0]*(N+1)
    for t in range(1,2*N+4):
        p=trace_powers(t,N)
        for n in range(1,N+1):
            S[n]+=p[n]; T[n]+=S[n]
            if t<=2*n+3:a[n][t-1]=T[n]
    return a

def diffs(v):
    while v:
        yield v[0]
        v=[b-a for a,b in zip(v,v[1:])]

def coeff12(v):
    l=q=F(0); H=F(0)
    for k,d in enumerate(diffs(v)):
        if k:
            r=F((-1)**(k-1)*d,k)
            l+=r;q-=r*H; H+=F(1,k)
    return l,q

def coeffs(v):
    p=[F(0)]*len(v); b=[F(1)]
    for k,d in enumerate(diffs(v)):
        for i,c in enumerate(b):p[i]+=d*c
        nb=[F(0)]*(len(b)+1)
        for i,c in enumerate(b):nb[i]-=k*c/(k+1);nb[i+1]+=c/(k+1)
        b=nb
    return p

def matmul(a,b):
    n=len(a)
    return [[sum(a[i][k]*b[k][j] for k in range(n)) for j in range(n)] for i in range(n)]

def independent_trace(t,n):
    a=[[min(i+1,j+1) for j in range(t)] for i in range(t)]
    p=[[int(i==j) for j in range(t)] for i in range(t)]
    for _ in range(n):p=matmul(p,a)
    return sum(p[i][i] for i in range(t))

def certify():
    a=all_samples(99)
    for n in range(3,13):
        p=coeffs(a[n]);assert len(p)==2*n+3 and all(c>0 for c in p),(n,p)
        assert (p[1],p[2])==coeff12(a[n])
    for n in range(13,100):
        l,q=coeff12(a[n]);assert (l<0<q if n%2 else q<0<l),(n,l,q)
    assert coeff12(a[13])[0]==F(-298495711,35302608)
    assert coeff12(a[14])[1]==F(-1120562922791524339,1248974278051500)
    for t in range(1,9):
        p=trace_powers(t,12)
        for n in range(1,13):assert p[n]==independent_trace(t,n)
    print('PASS: 10 full positive polynomials; 87 parity-sign pairs; 96 independent matrix traces')

if __name__=='__main__':
    certify()
