#!/usr/bin/env python3
"""Exact rational circulant fooling-set feasibility by cyclotomic support.

Each allowed divisor d contributes phi(d) Ramanujan-shift basis vectors.
For row functional v_i on coefficient space, f(i)=v_i*x.  Zero constraints
are homogeneous; f(0)=1 is possible iff v_0 is outside their span.
All eliminations are integer (gcd normalization), no numerical rank tests.
"""
from functools import lru_cache
from fractions import Fraction
from math import gcd, isqrt
from itertools import combinations
from time import perf_counter
import argparse

@lru_cache(None)
def divisors(n):
    return tuple(sorted({d for j in range(1,isqrt(n)+1) if n%j==0 for d in (j,n//j)}))
@lru_cache(None)
def phi(n):
    return sum(gcd(n,k)==1 for k in range(n))
@lru_cache(None)
def mu(n):
    if n==1:return 1
    p=next(d for d in range(2,n+1) if n%d==0)
    if n%(p*p)==0:return 0
    return -mu(n//p)
@lru_cache(None)
def ramanujan(d,i):
    return sum(e*mu(d//e) for e in divisors(gcd(d,i))) if i else sum(e*mu(d//e) for e in divisors(d))
@lru_cache(None)
def cols(n,d):
    return tuple(tuple(ramanujan(d,(i-s)%d) for i in range(n)) for s in range(phi(d)))

def primitive(v):
    g=0
    for x in v:g=gcd(g,x)
    if g==0:return v
    if next(x for x in v if x)!=abs(next(x for x in v if x)):g=-g
    return tuple(x//g for x in v)

def reduce_rows(rows,pivot):
    """Project all row vectors modulo one nonzero row; delete its pivot coordinate."""
    v=rows[pivot]; j=next(k for k,x in enumerate(v) if x); s=v[j]
    result=[]
    for w in rows:
        t=w[j]
        if t==0: z=w[:j]+w[j+1:]
        else:z=tuple(s*a-t*b for k,(a,b) in enumerate(zip(w,v)) if k!=j)
        result.append(primitive(z))
    return tuple(result)

def feasible(n,support,cap=None):
    # The zero vector and collinear vectors are invariant under per-row scaling.
    raw=tuple(zip(*(c for d in support for c in cols(n,d))))
    if not raw:return None,0
    rows=tuple(primitive(v) for v in raw)
    pairs=tuple((i,n-i) for i in range(1,(n+1)//2))
    if n%2==0:pairs+=((n//2,n//2),)
    visits=0
    dead=set()
    def dfs(rows, pairs):
        nonlocal visits
        visits+=1
        if cap is not None and visits>cap:raise RuntimeError('visit cap exceeded')
        if not any(rows[0]):return None
        remaining=[]; forced=None
        # Any row identical to normalized row 0 is forbidden as a zero constraint.
        for i,j in pairs:
            vi,vj=rows[i],rows[j]
            if not any(vi) or not any(vj):continue
            fi=vi==rows[0]; fj=vj==rows[0]
            if fi and fj:return None
            if fi:forced=j;break
            if fj or vi==vj:forced=i;break
            remaining.append((i,j))
        if forced is not None:
            ans=dfs(reduce_rows(rows,forced),pairs)
            return None if ans is None else (forced,)+ans
        if not remaining:return ()
        # Prefer row with large equality multiplicity, for maximum constraints removed.
        counts={}
        for i,j in remaining:
            counts[rows[i]]=counts.get(rows[i],0)+1
            counts[rows[j]]=counts.get(rows[j],0)+1
        i,j=max(remaining,key=lambda ij:counts[rows[ij[0]]]+counts[rows[ij[1]]])
        if counts[rows[j]]>counts[rows[i]]:i,j=j,i
        # Two distinct reduced zero rows are the only possible branches.
        for k in (i,j):
            ans=dfs(reduce_rows(rows,k),tuple(remaining))
            if ans is not None:return (k,)+ans
        return None
    zeros=dfs(rows,pairs)
    if zeros is None:return None,visits
    # Recover exact rational coefficient vector by ordinary reduced elimination.
    a=[[Fraction(x) for x in raw[i]]+[Fraction(i==0)] for i in (0,)+zeros]
    r=len(raw[0]); row=0; piv=[]
    for j in range(r):
        k=next((k for k in range(row,len(a)) if a[k][j]),None)
        if k is None:continue
        a[row],a[k]=a[k],a[row]; v=a[row][j];a[row]=[x/v for x in a[row]]
        for k in range(len(a)):
            if k!=row:
                v=a[k][j];a[k]=[x-v*y for x,y in zip(a[k],a[row])]
        piv.append(j);row+=1
    assert all(any(v[:-1]) or not v[-1] for v in a)
    x=[Fraction(0)]*r
    for i,j in enumerate(piv):x[j]=a[i][-1]
    f=[sum(a*b for a,b in zip(v,x)) for v in raw]
    assert f[0]==1 and all(f[i]*f[n-i]==0 for i in range(1,n))
    return f,visits

def max_supports(n,bound):
    ds=divisors(n);w=[phi(d) for d in ds]; L=len(ds)
    # Enumerate maximal subsets under the rank budget; no feasible support
    # can be missed because any smaller one extends to a maximal one.
    def rec(k,s,total):
        if k==L:
            if s and all(total+w[j]>bound for j in range(L) if not (s>>j)&1):
                yield tuple(ds[j] for j in range(L) if (s>>j)&1)
            return
        yield from rec(k+1,s,total)
        if total+w[k]<=bound:yield from rec(k+1,s|(1<<k),total+w[k])
    yield from rec(0,0,0)

def upper(n):
    if n==1:return 1
    u=n
    for d in divisors(n):
        if d>=3 and all(d%k for k in range(2,isqrt(d)+1)):u=min(u,n-n//d)
        if 1<d<n and gcd(d,n//d)==1:u=min(u,d+n//d-1)
    if n&(n-1)==0:u=min(u,n//2+1)
    return u

def solve(n,cap=None):
    lo=0
    while lo*(lo+1)//2<n:lo+=1
    hi=upper(n);start=perf_counter(); total_nodes=total_supports=0; witness=None
    # Start with largest feasible known construction upper bound; descend
    # only when a new witness is found. Binary search exact rank feasibility.
    while lo<hi:
        bound=(lo+hi)//2; ok=False
        for s in max_supports(n,bound):
            f,nodes=feasible(n,s,cap);total_nodes+=nodes;total_supports+=1
            if f is not None:
                ok=True;hi=bound;witness=(s,f);break
        if not ok:lo=bound+1
    return lo,total_supports,total_nodes,perf_counter()-start,witness

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('n',nargs='+',type=int);p.add_argument('--cap',type=int,default=None);a=p.parse_args()
    for n in a.n:
        r,s,v,t,w=solve(n,a.cap)
        print(f'n={n} minrank={r} upper={upper(n)} supports={s} nodes={v} time={t:.3f}s',flush=True)
        if w is not None:
            print('  support',w[0],'f',','.join(str(x) for x in w[1]),flush=True)
