#!/usr/bin/env python3
"""Exact finite diagnostics for cubic-parity-lp-agent26.md; proof is analytic."""
from fractions import Fraction as Q
from math import comb

def C(n,k):
    return comb(n,k) if 0 <= k <= n else 0

def P(n,k,e,j):
    return sum((-1)**(e-q)*C(e,q)*C(k-q,j-q)*C(n-k+q-e,k-j+q-e)
               for q in range(max(0,e+j-k),min(e,j)+1))

def solve(D):
    t=len(D)
    a=[[Q(x) for x in row]+[Q(-1)] for row in D]
    for i in range(t):
        p=next(j for j in range(i,t) if a[j][i])
        a[i],a[p]=a[p],a[i]
        z=a[i][i]
        a[i]=[x/z for x in a[i]]
        for j in range(t):
            if j!=i and a[j][i]:
                z=a[j][i]
                a[j]=[x-z*y for x,y in zip(a[j],a[i])]
    return [row[-1] for row in a]

def check(n,k):
    t=k//2
    D=[[P(n,k,2*u,2*v-1) for v in range(1,t+1)]
       for u in range(1,t+1)]
    a=solve(D)
    assert min(a)>0
    eig=[sum(a[v-1]*P(n,k,e,2*v-1) for v in range(1,t+1))
         for e in range(k+1)]
    assert all(eig[e]==-1 for e in range(2,k+1,2))
    assert all(eig[e]>0 for e in range(1,k+1,2))
    if n%2==0:
        assert eig[0]+1==Q(C(n,k),C(n//2,t))
    if k>=4:
        b=[None]*(t+1)
        b[t]=Q(1,k)
        for u in range(t-1,0,-1):
            b[u]=Q((k-2*u)**2,2*u*n)*b[u+1]
        x=[a[u-1]/b[u] for u in range(1,t+1)]
        assert all(Q(1,2)<x[i]/x[i+1]<2 for i in range(t-1))

if __name__=="__main__":
    total=0
    for k in range(2,34,2):
        for n in (k**3,k**3+1,k**3+2,2*k**3,3*k**3+1):
            check(n,k)
            total+=1
    print(f"PASS: {total} exact rational systems")
