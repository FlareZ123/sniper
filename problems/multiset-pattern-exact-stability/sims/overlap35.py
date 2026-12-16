#!/usr/bin/env python3
"""Exact overlap kernel for full-rank permutation-block vincular patterns."""
from itertools import permutations, product, combinations
from math import comb, prod
from collections import Counter
from functools import lru_cache
from random import Random

def standard(w):
    p={x:j for j,x in enumerate(sorted(w))};return tuple(p[x] for x in w)

def gap_vector(shared,m):
    x=(-1,)+tuple(sorted(shared))+(m,)
    return tuple(b-a-1 for a,b in zip(x,x[1:]))

@lru_cache(None)
def edge(A,B):
    m=len(A)
    for s in range(1,m):
        if standard(A[s:])==standard(B[:-s]):
            a=gap_vector(A[s:],m);b=gap_vector(B[:-s],m)
            q=tuple(x+y for x,y in zip(a,b))
            return s,q,prod(comb(x+y,x) for x,y in zip(a,b))
    raise AssertionError

@lru_cache(None)
def W(d):
    return tuple(tuple(comb(j+l,j)*comb(2*d-2-j-l,d-1-j) for l in range(d)) for j in range(d))

@lru_cache(None)
def comps(n,k):
    if k==1:return ((n,),)
    return tuple((j,)+r for j in range(n+1) for r in comps(n-j,k-1))

def kernel(bs):
    d=len(bs);m=len(bs[0]);s=m;ret=Counter();w=W(d)
    for j,A in enumerate(bs):
        for l,B in enumerate(bs):
            t,q,c=edge(A,B)
            if t>s: continue
            if t<s:s=t;ret=Counter()
            ret[q]+=w[j][l]*c
    return s,ret

def elevated(K,N,h):
    return {n:sum(v*prod(comb(x,y) for x,y in zip(n,q)) for q,v in K.items())
            for n in comps(N,h+1)}

def run():
    rng=Random(35351210);checked=full=0;least={};constant=[]
    for m,maxd in [(2,11),(3,6),(4,3),(5,2)]:
        ps=tuple(permutations(range(m)))
        for d in range(2,maxd+1):
            for bs in product(ps,repeat=d):
                s,K=kernel(bs);h=m-s;checked+=1
                vals=[K[q] for q in comps(2*s,h+1)]
                if min(vals)>0:
                    full+=1
                    if (m,d) not in least:least[m,d]=(bs,s,vals)
                if len(set(vals))==1:
                    constant.append((bs,s,vals));print('CONSTANT',bs,s,vals)
                    if len(constant)>=5: return
    for _ in range(10000):
        m=rng.randrange(3,9);d=rng.randrange(2,20)
        bs=tuple(tuple(rng.sample(range(m),m)) for _ in range(d))
        s,K=kernel(bs);h=m-s;checked+=1
        vals=[K[q] for q in comps(2*s,h+1)]
        if min(vals)>0:full+=1
        if len(set(vals))==1:
            constant.append((bs,s,vals));print('CONSTANT',bs,s,vals)
            if len(constant)>=5:return
    print('checked',checked,'full-support',full,'constant',len(constant))
    for k,v in sorted(least.items())[:12]: print('full support',k,v)
    for bs in [((0,1),(1,0)),((0,1,2),(1,2,0),(2,0,1)),((0,1),(0,1),(1,0))]:
        s,K=kernel(bs);m=len(bs[0]);h=m-s
        for M in range(3):
            vals=elevated(K,2*s+m*M,h)
            assert len(set(vals.values()))>1
    print('degree elevation samples PASS')
if __name__=='__main__':run()
