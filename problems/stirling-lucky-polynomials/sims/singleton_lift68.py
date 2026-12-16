#!/usr/bin/env python3
"""Literal test of parameter-preserving pure-state lift."""
from itertools import product
import random

def carries(c):
    q=0;z=[]
    for x in c:q=max(0,q+x-1);z.append(q)
    return z

def compact(c):
    q=0;z=[]
    for x in c:
        if q+x:z.append(x)
        q=max(0,q+x-1)
    return tuple(z)

def move(c,j):
    h=max((i for i,x in enumerate(c) if x==1),default=-1)
    assert c[j] and (j==h or c[j]==2 and j>h)
    q=carries(c);e=q[-1] if q else 0
    q+=list(range(e-1,-1,-1))
    b=next(i for i in range(j,len(q)) if q[i]==0)
    return c[:j]+(c[j]-1,)+c[j+1:],b-j,b

def lift(c):
    c=compact(c);p=len(c);q=carries(c);e=q[-1] if q else 0
    inds=[i for i,x in enumerate(c) if x==1];r=len(inds)
    pure=tuple(2 if x==1 else x for x in c)
    assert sum(c)-e==p and compact(pure)==pure
    s=pure;pref=[];B=0
    for k,j in enumerate(inds):
        qq=carries(s);assert qq[j]==q[j]+1
        B+=qq[j]>1
        s,d,b=move(s,j);pref.append(d)
        assert b==p+e+r-1-k and d>0
    assert s==c and B==sum(q[j]>0 for j in inds)
    assert (carries(pure)[-1] if pure else 0)==e+r
    return p,r,B

if __name__=='__main__':
    count=events=pos=0
    for n in range(12):
        for c in product(range(3),repeat=n):
            p,r,B=lift(c);count+=1;events+=r;pos+=B
    print('exhaustive states',count,'lift events',events,'positive-singleton lifts',pos)
    rng=random.Random(684168)
    for k in range(10000):lift(tuple(rng.randrange(3) for _ in range(rng.randrange(1,151))))
    print('10000 seeded wider states PASS')
