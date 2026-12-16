#!/usr/bin/env python3
"""Independent exact subset-split checks for 23-1-4 threshold and recurrence.
F(m,r), H(a,b,c) count permutations with m low restricted ascent tops,
or a low restricted run starts and a+b restricted ascent tops. Counter keys
(k,asc) track right-to-left minima and ascents. All labels standardized.
"""
from collections import Counter
from functools import lru_cache
from math import comb
import sys

ONE=Counter({(0,0):1})

def add(dst,A,B=None,m=1):
    if B is None:
        for (k,q),v in A.items():dst[1,q]+=m*v
    else:
        for (_,qa),va in A.items():
            for (kb,qb),vb in B.items():dst[kb+1,qa+qb+1]+=m*va*vb

@lru_cache(None)
def F(m,r):
    if m==0:
        if r==0:return ONE
        return F(1,r-1)
    m-=1
    out=Counter();add(out,F(m,r))
    for j in range(1,r+1):
        for lo in range(m+1):
            for hi in range(j):
                add(out,F(m-lo+j-1-hi,r-j),G(lo,hi+1),comb(m,lo)*comb(j-1,hi))
    return out

@lru_cache(None)
def G(m,r):return H(m,0,r)

@lru_cache(None)
def H(a,b,c):
    if a==0:return F(b,c)
    a-=1
    out=Counter(); A=H(a,b,c)
    if a+b+c:add(out,A)
    for j in range(1,c+1):
        for al in range(a+1):
            for bl in range(b+1):
                for hi in range(j):
                    if a-al+b-bl+j-1-hi+c-j==0:continue
                    add(out,H(a-al,b-bl+j-1-hi,c-j),G(al+bl,hi+1),comb(a,al)*comb(b,bl)*comb(j-1,hi))
    return out

def recurrence(parent):
    out=Counter()
    for (h,q),v in parent.items():
        out[h+1,q+1]+=v
        for k in range(1,h+1):out[k,q]+=k*v
    return out

if __name__=='__main__':
    N=int(sys.argv[1]) if len(sys.argv)>1 else 12
    p=Counter({(1,0):1})
    for n in range(1,N+1):
        assert F(0,n)==p,(n,'recurrence')
        for m in range(1,n+1):
            assert F(m,n-m)==G(m-1,n-m+1),(n,m,'threshold')
        print(n,sum(p.values()),'PASS',flush=True)
        p=recurrence(p)
