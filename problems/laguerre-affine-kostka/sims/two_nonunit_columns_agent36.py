#!/usr/bin/env python3
"""Exact diagnostics of the two-nonunit-column all-factor theorem."""
from collections import Counter
from functools import lru_cache
from itertools import combinations
from math import prod

@lru_cache(None)
def partitions(n, cap=None):
    if n==0:return ((),)
    return tuple((i,)+p for i in range(min(n,n if cap is None else cap),0,-1) for p in partitions(n-i,i))

@lru_cache(None)
def h(n):
    if n==0:return {():1}
    ans=Counter()
    for i in range(1,n+1):
        for p,c in h(n-i).items():
            ans[tuple(sorted(p+(i,),reverse=True))]+=(-1)**(i-1)*c
    return {p:c for p,c in ans.items() if c}

@lru_cache(None)
def hook(a,b):
    ans=Counter()
    for j in range(b+1):
        for p,c in h(a+1+j).items():
            p=tuple(sorted(p+((b-j,) if b>j else ()),reverse=True))
            ans[p]+=(-1)**j*c
    return {p:c for p,c in ans.items() if c}

@lru_cache(None)
def schur(a,b,c):
    # Frobenius coordinates (a,0 | b,c), a>=1, b>c>=0.
    ans=Counter()
    for j,k,sgn in [(b,c,1),(c,b,-1)]:
        for p,z in hook(a,j).items():
            ans[tuple(sorted(p+(k+1,),reverse=True))]+=sgn*z
    return {p:z for p,z in ans.items() if z}

@lru_cache(maxsize=400000)
def count(mu,k):
    if not mu:return int(not any(k))
    if mu[0]>len(k) or max(k,default=0)>len(mu):return 0
    ans=0
    for S in combinations(range(len(k)),mu[0]):
        new=tuple(sorted((v-(j in S) for j,v in enumerate(k)),reverse=True))
        ans+=count(mu[1:],tuple(v for v in new if v))
    return ans

@lru_cache(None)
def el(k,r):return sum(prod(v) for v in combinations(k,r))

def check(nmax=14):
    ns=nm=np=0
    for n in range(4,nmax+1):
        for a in range(1,n-2):
            for b in range(1,n-a-1):
                c=n-a-b-2
                if not 0<=c<b:continue
                ts=schur(a,b,c)
                ns+=1
                w=a+1
                for mu in partitions(n):
                    if len(mu)<b+1 or mu[0]>w:continue
                    cs=[(k,z*count(mu,k)) for k,z in ts.items()]
                    if not any(z for _,z in cs):continue
                    nm+=1
                    for rs in [(),(2,),(3,3),(3,4),(w,w),(w-1,w-1,w-1),(2,3,w),tuple(range(3,w+1))]:
                        v=sum(z*prod(el(k,r) for r in rs) for k,z in cs)
                        assert v>=0,(a,b,c,mu,rs,v)
                        np+=1
        print(n,ns,nm,np,flush=True)
    print('PASS',ns,nm,np)

if __name__=='__main__':
    import sys
    check(int(sys.argv[1]) if len(sys.argv)>1 else 14)
