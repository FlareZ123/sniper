#!/usr/bin/env python3
"""Exact trace-form certificate; input is stdout of stable-four-pencil-agent25.cpp."""
import itertools
import sys
from functools import lru_cache

def det(a):
    n=len(a)
    if n==0: return 1
    a=[list(r) for r in a]; prev=1; sign=1
    for k in range(n-1):
        if a[k][k]==0:
            j=next((j for j in range(k+1,n) if a[j][k]),None)
            if j is None: return 0
            a[k],a[j]=a[j],a[k]; sign=-sign
        pivot=a[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                v=a[i][j]*pivot-a[i][k]*a[k][j]
                assert v%prev==0
                a[i][j]=v//prev
        for i in range(k+1,n): a[i][k]=0
        prev=pivot
    return sign*a[-1][-1]

def power(q,k):
    d=len(q)-1; s=[d]
    for i in range(1,k+1):
        v=-sum(q[j]*s[i-j] for j in range(1,min(i-1,d)+1))
        if i<=d: v-=i*q[i]
        s.append(v)
    return s

def rem(a,q):
    a=list(a)
    for i in range(len(a)-1,len(q)-2,-1):
        c=a[i]
        for j in range(len(q)): a[i-len(q)+1+j]-=c*q[j]
    assert all(v==0 for v in a[len(q)-1:])
    return a[:len(q)-1]

@lru_cache(None)
def base(q):
    s=power(q,9)
    H=[[s[i+j] for j in range(4)] for i in range(4)]
    assert all(det([r[:k] for r in H[:k]])>0 for k in range(1,5)),q
    return s

SETS=[s for k in range(1,5) for s in itertools.combinations(range(4),k)]
counts=[0]*3
minors=0; zero=0
for line in sys.stdin:
    r=list(map(int,line.split())); q=tuple(r[:5]); p=r[6:12]
    assert r[5]==0 and q[0]==p[0]==1 and len(r)==14+r[12]
    if q==(1,10,35,50,25):
        assert r[12]==10
        counts[2]+=1;continue
    s=base(q); qa=q[::-1]; pa=p[::-1]; h=[0]*9
    for i,a in enumerate(pa):
        for j in range(1,5): h[i+j-1]-=a*j*qa[j]
    h=rem(h,qa)
    t=[sum(h[j]*s[i+j] for j in range(4)) for i in range(7)]
    for idx in SETS:
        v=det([[t[i+j] for j in idx] for i in idx])
        assert v>=0,(q,p,idx,v)
        minors+=1;zero+=v==0
    counts[0]+=1
counts[1]=base.cache_info().currsize
print('simple-quartic pencil pairs, distinct quartics, double-C5 pairs:',counts)
print('principal minors, zero minors:',minors,zero)
assert counts==[41077,156,26]
