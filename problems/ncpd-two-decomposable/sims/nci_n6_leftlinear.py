#!/usr/bin/env python3
"""Exact monotone literal left-linear certificate search."""
from ncpd_2decomp_construct_agent16 import mobius,subfaces
from collections import Counter

def solve(I,limit=50000,seed=None,reverse=False,witness=None):
    mu=mobius(I); P=[(y,v) for y,v in mu.items() if v>0]; N=[(y,-v) for y,v in mu.items() if v<0]
    if seed is not None:
        from random import Random
        R=Random(seed);R.shuffle(P);R.shuffle(N)
    L=P+N; np=len(P);A=tuple(sum(1<<x for x in subfaces(y)) for y,v in L);C=tuple(v for y,v in L)
    goal=sum(1<<x for x in I);nodes=0;seen=set();path=[]
    def dfs(x,c):
        nonlocal nodes
        if not any(c):assert x==(0 if reverse else goal);return True
        if c in seen:return False
        seen.add(c);nodes+=1
        if nodes>limit:return False
        ix=range(np,len(L)) if bool(x&1)^reverse else range(np)
        for i in ix:
            if c[i] and (x&A[i]==A[i] if x&1 else not x&A[i]):
                path.append(i)
                if dfs(x^A[i],c[:i]+(c[i]-1,)+c[i+1:]):return True
                path.pop()
                if nodes>limit:return False
        return False
    ans=dfs(goal if reverse else 0,C)
    if ans:
        assert Counter(path)==Counter({i:k for i,k in enumerate(C)})
        x=0
        for i in (reversed(path) if reverse else path):
            assert (x&A[i]==A[i] and i>=np) or (not x&A[i] and i<np)
            x^=A[i]
        assert x==goal
        if witness is not None:witness.extend(L[i][0] for i in (reversed(path) if reverse else path))
    return ans,nodes
