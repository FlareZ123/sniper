#!/usr/bin/env python3
"""Exact finite regression for the signed comparison-grid family."""
from itertools import product
from math import prod

def val(x,y):
    s=[(b>a)-(b<a) for a,b in zip(x,y)]
    if not any(s): return 1
    if s[0] and all(t<0 for t in s[1:]):return (-1)**(len(s)-1)
    if s[0]:return 0
    for j in range(1,len(s)):
        if s[j]>0 and all(t<0 for t in s[1:j]) and all(t==0 for t in s[j+1:]):
            return (-1)**(j-1)
    return 0

def factor(x,y):
    L=len(x)
    a=(-1)**(L-1)*prod(y[i]<x[i] for i in range(1,L))
    if x[0]==y[0]:
        a+=sum((-1)**(j-1)*prod(y[i]<x[i] for i in range(1,j))*prod(x[i]==y[i] for i in range(j+1,L)) for j in range(1,L))
    return a

def rk(A,p):
    a=[[x%p for x in row] for row in A];n=len(a);r=0
    for j in range(n):
        k=next((k for k in range(r,n) if a[k][j]),None)
        if k is None:continue
        a[r],a[k]=a[k],a[r]
        inv=pow(a[r][j],-1,p)
        row=[v*inv%p for v in a[r][j:]]
        for k in range(r+1,n):
            c=a[k][j]
            if c:a[k][j:]=[(u-c*v)%p for u,v in zip(a[k][j:],row)]
        r+=1
    return r

for qs in [(2,2),(3,4),(4,5),(2,2,2),(3,3,3),(4,4,4),(2,3,5),(3,2,4),(2,2,2,2),(3,3,3,3),(2,3,2,3),(2,)*5,(2,)*6,(2,)*7]:
    vs=list(product(*(range(q) for q in qs)));n=len(vs);L=len(qs)
    A=[[val(x,y) for y in vs] for x in vs]
    assert all(A[i][i]==1 for i in range(n))
    assert all(A[i][j]==factor(x,y) and A[i][j] in {-1,0,1} for i,x in enumerate(vs) for j,y in enumerate(vs))
    out=[sum(1<<j for j in range(n) if i!=j and A[i][j]) for i in range(n)]
    reach=out
    for l in range(1,L+1):
        assert all(not (reach[i]>>i&1) for i in range(n)),(qs,l)
        nxt=[]
        for s in reach:
            v=0
            while s:
                b=s&-s;s^=b;v|=out[b.bit_length()-1]
            nxt.append(v)
        reach=nxt
    want=n-prod(q-1 for q in qs)
    for p in (2,3,5,7,1000003):
        assert rk(A,p)==want,(qs,p,want)
    print("PASS",qs,"n",n,"exact rank",want,"modular fields 2,3,5,7,1000003",flush=True)
