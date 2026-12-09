#!/usr/bin/env python3
"""Exact rational diagnostics for A41 harmonic potential and fixed-k bounds.
Uses the prior independent literal binary insertion, not the height update formulas.
"""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from functools import lru_cache
from math import comb, factorial, prod
from reserve_lower_tail41 import moves, states

@lru_cache(None)
def heights(x):
    m=len(x); h=Counter(x); H=0; d=[0]
    for s in range(1,m+1):
        H+=h[s]; d.append(s-H)
    assert all(v>=0 for v in d) and d[-1]==0
    return tuple(d)

@lru_cache(None)
def potential(x,delta):
    d=heights(x)
    return prod(Q(s+delta,d[s]+delta) for s in range(1,len(x)))

def check_local():
    states_checked=a_checks=b_checks=row_checks=0
    for m in range(1,10):
        for x in states(m):
            a=x[0]; h=Counter(x); d=heights(x)
            targets=[s for s in range(a,m+1) for _ in range(h[s]+(s>a))]
            assert len(targets)==len(moves(x,False))
            for delta in (Q(0),Q(1,5),Q(1,2),Q(1),Q(3,2)):
                if delta==0 and 0 in d[1:-1]:continue
                f=potential(x,delta); assert f>=1
                states_checked+=1
                a_sum=b_sum=Q(0)
                for j,y in enumerate(moves(x,True)):
                    if delta==0 and j==0:continue
                    rat=potential(y,delta)/f
                    assert rat==Q(m+delta,j+delta)
                    a_sum+=rat; a_checks+=1
                ps={a:Q(1)}
                for s in range(a,m):ps[s+1]=ps[s]*Q(d[s]+delta,d[s]+delta+2)
                for s,y in zip(targets,moves(x,False)):
                    rat=potential(y,delta)/f
                    assert rat==Q(m+delta,a+delta)*ps[s]
                    b_sum+=rat;b_checks+=1
                expected=sum(Q(1,j+delta) for j in range(0 if delta else 1,a+1))
                assert a_sum==(m+delta)*expected
                assert b_sum==(m+delta)*(1-Q(delta,a+delta)*ps[m])
                assert b_sum<=m+delta
                row_checks+=1
    return states_checked,a_checks,b_checks,row_checks

def first_a_upper(n,r,delta):
    # Exact first-A finite sum prior to the integral estimate.
    H=[Q(0)]*n
    for m in range(1,n):H[m]=sum(Q(1,j+delta) for j in range(m+1))
    E=[Q(1)]+[Q(0)]*(r-1); p=Q(1); ans=Q(0)
    for t in range(n-1,0,-1):
        p*=1+Q(delta,t)
        ans+=p*H[t]*E[r-1]
        for j in range(r-1,0,-1):E[j]+=H[t]*E[j-1]
    return ans

def check_global():
    # dp counts every indexed history, and sep counts completed disjoint
    # strict-A excursions (no boundary A and no A while nonmountain).
    dp={(1,):[1,0]}; sep={(1,):[1,0]}
    upper=lower=0
    for n in range(2,11):
        nd=defaultdict(lambda:[0]*n);ns=defaultdict(lambda:[0]*n)
        for x,row in dp.items():
            for A in (False,True):
                for y in moves(x,A):
                    for r,c in enumerate(row):
                        if c and r+A<n:nd[y][r+A]+=c
        for x,row in sep.items():
            for A in (False,True):
                if A and x!=(n-1,)*(n-1):continue
                for y in moves(x,A):
                    if A and y==(n,)*n:continue
                    for r,c in enumerate(row):
                        if c and r+A<n:ns[y][r+A]+=c
        dp,sep=nd,ns
        a=[sum(row[r] for row in dp.values()) for r in range(n)]
        assert a[0]==factorial(n-1)
        assert sum(a)==prod(range(1,2*n,2))
        for r in range(1,n):
            for delta in (Q(1,5),Q(1,2),Q(4,5)):
                assert Q(a[r],factorial(n-1))<=first_a_upper(n,r,delta)
                upper+=1
            for M in range(1,n):
                for U in range(n):
                    D=2*(U+1);N=n-M-r*D+r
                    if N<r:break
                    H=sum(Q(1,u+1) for u in range(U+1))
                    rhs=comb(N,r)*(Q(M,M+2)**U*H)**r
                    assert Q(sep.get((n,)*n,[0]*n)[r],factorial(n-1))>=rhs
                    lower+=1
    return upper,lower

if __name__=='__main__':
    print('Exact potential states, A gaps, B gaps, row identities:',check_local(),flush=True)
    print('Exact global first-A upper and separated lower checks:',check_global(),flush=True)
