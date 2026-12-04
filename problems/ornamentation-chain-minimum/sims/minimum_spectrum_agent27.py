#!/usr/bin/env python3
"""Independent exact enumeration of rooted types and maximal-cell DP.
No external packages. Codes are sorted tuples of child-tree codes.
Generate by adding a leaf at every possible vertex, not size partitions.
"""
from functools import cache
from math import factorial, prod
from collections import defaultdict
from fractions import Fraction

LEAF = ()

def canon(children):
    return tuple(sorted(children))

@cache
def insertions(t):
    # Add a new root-child leaf, or recursively add a leaf below a child.
    out = {canon(t+(LEAF,))}
    for i, child in enumerate(t):
        if i and child == t[i-1]:
            continue
        for new in insertions(child):
            out.add(canon(t[:i]+(new,)+t[i+1:]))
    return frozenset(out)

@cache
def rooted(n):
    if n == 1:
        return frozenset([LEAF])
    return frozenset(u for t in rooted(n-1) for u in insertions(t))

@cache
def size(t):
    return 1+sum(size(c) for c in t)

@cache
def height_sum(t):
    return sum(size(c)+height_sum(c) for c in t)

def depth_excess(t):
    return height_sum(t)-(size(t)-1)

@cache
def count(t):
    # Root components have no comparisons across branches.
    if len(t) != 1:
        H = height_sum(t)
        comps = [(c,) for c in t]
        return factorial(H)*prod(count(c) for c in comps)//prod(factorial(height_sum(c)) for c in comps)
    # Unary tree: construct all pairs explicitly; remove one maximal cell.
    # Split induced residual posets into comparability components as possible.
    ancestors=[]
    def walk(v, anc):
        u=len(ancestors)
        ancestors.append(anc)
        for c in v:
            walk(c, anc+(u,))
    walk(t,())
    pairs=[(u,v) for v,aa in enumerate(ancestors) for u in aa]
    h=len(pairs)
    ancsets=[set(aa)|{v} for v,aa in enumerate(ancestors)]
    successors=[0]*h
    neighbours=[0]*h
    for i,(u,v) in enumerate(pairs):
        for j,(w,z) in enumerate(pairs):
            if i!=j and u in ancsets[w] and v in ancsets[z]:
                successors[i]|=1<<j
                neighbours[i]|=1<<j
                neighbours[j]|=1<<i
    @cache
    def dp(mask):
        if not mask or mask&(mask-1)==0:
            return 1
        # Connected components by undirected comparability edges.
        comp=mask&-mask
        frontier=comp
        while frontier:
            bit=frontier&-frontier
            frontier^=bit
            extra=neighbours[bit.bit_length()-1]&mask&~comp
            comp|=extra
            frontier|=extra
        if comp!=mask:
            return dp(comp)*dp(mask^comp)*factorial(mask.bit_count())//(factorial(comp.bit_count())*factorial((mask^comp).bit_count()))
        total=0
        bits=mask
        while bits:
            bit=bits&-bits
            bits^=bit
            if not (successors[bit.bit_length()-1]&mask):
                total+=dp(mask^bit)
        return total
    return dp((1<<h)-1)

def path(n):
    t=LEAF
    for _ in range(n-1): t=(t,)
    return t

def arms(n, lengths):
    assert sum(lengths)==n-1
    return canon(tuple(path(k) for k in lengths))

def census(N=10):
    known_types=[1,1,2,4,9,20,48,115,286,719,1842,4766]
    known_min=[1,1,1,2,12,112,720,5040,40320,362880]
    known_unary=[None,1,1,2,12,286,33592,5250960,681080400,81729648000]
    print('n types min second third fourth fifth unary_min D>=3min')
    for n in range(1,N+1):
        ts=rooted(n)
        by=defaultdict(list)
        unary=[]
        d3=[]
        for t in ts:
            v=count(t)
            by[v].append(t)
            if len(t)==1: unary.append(v)
            if depth_excess(t)>=3:d3.append(v)
        vals=sorted(by)
        if n<=len(known_types): assert len(ts)==known_types[n-1]
        if n<=10:
            assert vals[0]==known_min[n-1]
            assert (min(unary) if unary else None)==known_unary[n-1]
        minimizer=path(n) if n<=5 else arms(6,[3,1,1]) if n==6 else arms(n,[1]*(n-1))
        assert by[vals[0]]==[minimizer]
        if n>=7:
            assert vals[1]==factorial(n)//6
            assert by[vals[1]]==[arms(n,[2]+[1]*(n-3))]
        if n>=9:
            assert vals[2]==factorial(n+1)//36
            assert by[vals[2]]==[arms(n,[2,2]+[1]*(n-5))]
        if n>=6:
            assert min(d3)==factorial(n+2)//360
            assert [t for t in ts if depth_excess(t)>=3 and count(t)==min(d3)]==[arms(n,[3]+[1]*(n-4))]
            if n>=7:
                assert min(unary)>factorial(n+2)//360
        print(n,len(ts),*(vals[:5]+[None]*5)[:5],min(unary) if unary else None,min(d3) if d3 else None,flush=True)

if __name__=='__main__':
    import argparse
    p=argparse.ArgumentParser();p.add_argument('--n',type=int,default=10)
    census(p.parse_args().n)
