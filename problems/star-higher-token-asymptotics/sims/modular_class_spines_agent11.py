#!/usr/bin/env python3
"""Exact counts and finite graph checks for modular-class independent domination."""
from collections import defaultdict
from fractions import Fraction
from itertools import combinations
from math import comb

def coefficient(r,q):
    assert r>=3 and q>=2
    n=r+1
    dp={(0,0):(1,0)}
    for i in range(q):
        nd=defaultdict(lambda:[0,0])
        for (used,s),(cnt,mass) in dp.items():
            for k in range(2,n-used-2*(q-i-1)+1):
                b=comb(n-used,k)
                key=(used+k,(s+i*k)%q)
                nd[key][0]+=cnt*b
                nd[key][1]+=(mass+(k*cnt if i==0 else 0))*b
        dp=nd
    cnt,mass=dp.get((n,0),(0,0))
    return Fraction(r*cnt-mass,(r+1)*q**r)

def check(r,q,m):
    n=q*m
    masks=list(combinations(range(n),r))
    def data(e):
        parts=[x//m for x in e]
        return len(set(parts)),sum(parts)%q,sum(x%m for x in e if x//m!=0)%m
    H0=set()
    for e in masks:
        classes,s,t=data(e)
        if classes==q and (s!=0 or t==0):H0.add(e)
    C=set()
    for c in combinations(range(n),r+1):
        allfaces=all(c[:j]+c[j+1:] in H0 for j in range(r+1))
        classes,s,t=data(c)
        predicted=(s==0 and t==0 and all(sum(x//m==i for x in c)>=2 for i in range(q)))
        assert allfaces==predicted,(r,q,m,c)
        if allfaces:C.add(c)
    H={c[:j]+c[j+1:] for c in C for j in range(r+1)}
    for e in masks:
        classes,s,t=data(e)
        if classes!=q or s==0:continue
        i=(-s)%q
        x=i*m+(-t)%m
        predicted=(x not in e and all(sum(y//m==j for y in e)+(j==i)>=2 for j in range(q)))
        assert (e in H)==predicted
        if predicted:assert tuple(sorted(e+(x,))) in C
    assert all(c in C or any(c[:j]+c[j+1:] not in H for j in range(r+1)) for c in combinations(range(n),r+1))
    return len(H),len(C)

if __name__=='__main__':
    for r,q,m in [(3,2,4),(4,2,5),(5,2,7),(6,2,7),(7,2,8),(5,3,4),(6,3,4),(7,3,4),(8,3,4),(9,4,3)]:
        print('finite',r,q,m,check(r,q,m))
    for r in range(3,41):
        best,q=max((coefficient(r,q),q) for q in range(2,(r+1)//2+1))
        print(r,q,float(1-best),1-best)
