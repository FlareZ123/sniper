#!/usr/bin/env python3
"""Finite exact checks for Veronese omega and capacity characterization.
The mathematical proof establishes all-order formulas; these are finite cross-checks.
"""
from itertools import product
from functools import lru_cache

@lru_cache(None)
def compositions(n,d):
    if d==1:
        return ((n,),)
    return tuple((i,)+u for i in range(n+1) for u in compositions(n-i,d-1))

def capacity(x,r,m):
    return sum((a+b)//(b+1) for a,b in zip(x,r) if b<m)

def exact_formula(x,m):
    d=len(x); s=sum(x); assert s%m==0
    b=s-min(x)
    for r in product(range(m),repeat=d):
        u=sum(r)
        if u%m: continue
        L=(s+u)//m
        if capacity(x,r,m)>=L: b=max(b,L)
    return b

def attainable(x,r,m):
    """Independent DP: exact packing of m-atoms tight for residual r."""
    d=len(x); end=tuple(a+b for a,b in zip(x,r))
    atoms=[a for a in compositions(m,d) if any(i>j for i,j in zip(a,r))]
    @lru_cache(None)
    def go(t):
        if not any(t): return True
        for a in atoms:
            if all(i<=j for i,j in zip(a,t)) and go(tuple(j-i for i,j in zip(a,t))):
                return True
        return False
    return go(end)

def exhaustive_omega(x,m):
    # Any bullet with some residual >=m has length <= sum(x)-min(x).
    # That lower bound is attained by the sink construction; all possible
    # larger values are exactly checked by atom DP in the finite residual box.
    b=sum(x)-min(x)
    for r in product(range(m),repeat=len(x)):
        if sum(r)%m: continue
        L=(sum(x)+sum(r))//m
        if L>b and attainable(x,r,m): b=L
    return b

def split_count(x,m):
    """Numerical count of the proposed 2d+1-variable shifted summands."""
    j=min(range(len(x)),key=lambda i:(x[i],i))
    y=sum(x[1:]); extra=0
    if j!=0:
        # Base difference is in 1..m because first index wins ties.
        z=x[0]-x[j]; b=(z-1)%m+1; p=(z-b)//m
        extra=b+m*p
    return y+extra

if __name__=='__main__':
    count=0; exc=[]
    for d,m,limit in [(2,2,12),(2,3,8),(2,4,8),(3,2,6),(3,3,6),(3,4,4),(4,2,4),(4,3,3),(5,2,3)]:
        e=[]
        for x in product(range(limit+1),repeat=d):
            if sum(x)%m: continue
            got=exact_formula(x,m)
            assert got==exhaustive_omega(x,m),(d,m,x,got)
            assert split_count(x,m)==sum(x)-min(x),(d,m,x)
            if got>sum(x)-min(x): e.append((x,got-(sum(x)-min(x))))
            if (d,m)==(2,2):
                assert got==max(x)+(x[0]==x[1] and x[0]%2==1),(x,got)
            else:
                assert got==sum(x)-min(x)+(all(a==1 for a in x)),(d,m,x,got)
            count+=1
        exc.append((d,m,len(e),e[:10]))
    print('checked degrees',count)
    for item in exc: print(item)
