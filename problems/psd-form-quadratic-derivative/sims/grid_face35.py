#!/usr/bin/env python3
"""Exact finite-field rank diagnostics for bipartite sextic face spans.
Requires numpy; all arithmetic is integer modulo 103, not numerical rank.
The manuscript proves the dimensions for all sizes via free graded modules.
"""
from itertools import combinations,combinations_with_replacement
from math import comb
import numpy as np
P=103

def expected(m,n):
    a=[1,m-1]+[comb(m,2)]*5
    b=[1,n-1]+[comb(n,2)]*5
    dimz=sum(x*y for i,x in enumerate(a) for j,y in enumerate(b) if i+j<=6)
    if m==n==2: codim=10
    elif min(m,n)==2:
        k=max(m,n);codim=3*(k+comb(k,2))
    else:codim=m*n*(m+n)//2
    return dimz,dimz-codim

def points(m,n,face):
    for i,j in combinations(range(m),2):
        for k,l in combinations(range(n),2):
            if face:
                pars=[(0,1,e) for e in range(7)]+[(1,0,e) for e in range(7)]+[(1,d,0) for d in range(7)]
            else:pars=[(1,d,e) for d in range(7) for e in range(7-d)]
            for s,d,e in pars:
                x=[0]*m;y=[0]*n
                x[i]=s+d;x[j]=s-d;y[k]=s+e;y[l]=s-e
                yield tuple(x+y[:-1])

def rank(m,n,face):
    mons=np.array(list(combinations_with_replacement(range(m+n-1),6)),dtype=np.int64)
    rows=[];piv=[]
    for x in points(m,n,face):
        r=np.prod(np.array(x,dtype=np.int64)[mons],axis=1)%P
        for k,a in zip(piv,rows):
            if r[k]:r=(r-r[k]*a)%P
        z=np.flatnonzero(r)
        if len(z):
            k=int(z[0]);r=(r*pow(int(r[k]),-1,P))%P
            piv.append(k);rows.append(r)
    return len(rows)

def main():
    for m,n in [(2,2),(3,2),(3,3),(4,2),(4,4),(3,6)]:
        z,z0=expected(m,n)
        a,b=rank(m,n,False),rank(m,n,True)
        assert (a,b)==(z,z0),(m,n,a,b,z,z0)
        print(m,n,'dim Z',z,'dim Z0',z0,'PASS mod',P,flush=True)
if __name__=='__main__':main()
