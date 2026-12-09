#!/usr/bin/env python3
from itertools import product,combinations
from math import prod

def fib_centers(limit):
    a,b=1,2; out=[]
    while a<=limit:
        out.append(a);a,b=b,a+b+1
    return out

def four_partition(t):
    assert t>=2
    L=4*t-1
    cs=fib_centers((t-2)//2)
    col=[None]*(2*t)
    for c in cs:
        for x in range(c):
            y=2*c-x
            if col[x] is None and col[y] is None: col[x],col[y]=0,1
            elif col[x] is None: col[x]=1-col[y]
            elif col[y] is None: col[y]=1-col[x]
            else: assert col[x]!=col[y]
    for p in (0,1):
        ix=list(range(p,2*t,2));zero=sum(col[x]==0 for x in ix)
        target=t//2
        for x in ix:
            if col[x] is None:
                col[x]=0 if zero<target else 1
                zero+=col[x]==0
        assert zero==target
    col=col+[1-x for x in reversed(col)]
    A=[{x for x in range(L+1) if x%2==p and col[x]==b} for p in (0,1) for b in (0,1)]
    assert all(len(a)==t for a in A)
    low={0,*cs}; miss=low|{L-c for c in low}
    return A,low,miss

def tensor_partition(factors,pad=0):
    dims=[four_partition(t) for t in factors]
    widths=[4*t for t in factors]
    strides=[prod(widths[:i]) for i in range(len(factors))]
    encode=lambda tup:sum(x*s for x,s in zip(tup,strides))
    A=[{encode(tup) for tup in product(*cells)} for cells in product(*(a for a,lo,ms in dims))]
    oldsize=prod(widths); T0=prod(factors); n=4**len(factors)
    miss={encode(tup) for tup in product(*(x[2] for x in dims[:-1]),dims[-1][1])}
    assert all(2*c<oldsize for c in miss)
    for parity in (0,1):
        extra=iter(range(oldsize+parity,oldsize+n*pad,2))
        for a in A:
            if min(a)%2==parity:
                a.update(next(extra) for _ in range(pad))
        assert next(extra,None) is None
    assert len(A)==n and all(len(a)==T0+pad for a in A)
    return A,miss

def general(n,t,d):
    assert n>=4**d
    m=1
    while (m+1)**d<=t: m+=1
    assert m>=2
    factors=[m]*(d-1)+[t//m**(d-1)]
    A,miss=tensor_partition(factors,t-prod(factors))
    N=len(A)*t
    allowed=set(range(N))-miss
    assert N-1 not in miss
    allowed.discard(N-1)
    while len(A)<n:
        u=next(x for x in sorted(allowed) if all(x+j in allowed for j in range(t-1)))
        A=[{2*x for x in a} for a in A]
        A.append(set(range(2*u-1,2*u+2*t-1,2)))
        old=len(allowed)
        allowed={2*x for x in allowed}|set(range(2*u,2*u+2*t-3))
        assert len(allowed)==old+t-2
    return A,allowed,len(miss)

def palette(A):
    assert all(len({x%2 for x in a})==1 for a in A)
    return {(x+y)//2 for a in A for x,y in combinations(a,2)}

if __name__=='__main__':
    tests=0;sums=0
    for t in range(2,501):
        A,lo,miss=four_partition(t)
        assert set.union(*A)==set(range(4*t))
        P=palette(A)
        assert not P&miss
        assert len(P)<=4*t-2*len(lo)
        tests+=1;sums+=4*t*(t-1)//2
    for d,ts in [(1,range(2,101)),(2,range(4,101)),(3,range(8,51))]:
        for t in ts:
            for n in (4**d,4**d+1,4**d+3):
                A,allowed,miss=general(n,t,d)
                assert len(set.union(*A))==n*t
                P=palette(A)
                assert P<=allowed,(d,t,n,P-allowed)
                assert len(P)<=n*t-2*(n-4**d)-miss-1
                tests+=1;sums+=n*t*(t-1)//2
    print('PASS',tests,'labelings;',sums,'restricted sums')
