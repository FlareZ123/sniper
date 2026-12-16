#!/usr/bin/env python3
"""Exact spider construction and bounded independent minimum-pattern search.

Usage: python3 spider-exact.py 8 10
Enumerates sorted arm lengths 1..8, arm count 3..10; no graph-isomorphism duplicates.
"""
from itertools import combinations_with_replacement
from collections import Counter
from functools import lru_cache

@lru_cache(None)
def pats(L):
    return sorted(range(1<<L),key=lambda p:(p.bit_count(),p))

def depths(m):
    return [d+1 for d in range(m.bit_length()) if m>>d&1]

def greedy(ls):
    S=set(); out=[]
    for L in ls:
        x=next((x for x in pats(L) if x not in S),None)
        if x is None:return None
        S.add(x);out.append(x)
    return out

def resolves(ls,ms,hub=False):
    ds=[depths(m) for m in ms]
    marks=[(i,d) for i,dd in enumerate(ds) for d in dd]
    if hub:marks.append((-1,0))
    used=set()
    for i,q in [(-1,0)]+[(i,q) for i,L in enumerate(ls) for q in range(1,L+1)]:
        sig=tuple(sorted(abs(q-d) if i==j else q+d for j,d in marks))
        if sig in used:return False
        used.add(sig)
    return True

def opt(ls):
    g=greedy(ls)
    if g is None:return None
    W=sum(m.bit_count() for m in g)
    if resolves(ls,g):return (W,W,g,0)
    used=set(); ms=[];count=0
    # Lower bound for remaining assignment via greedy, excluding used.
    def rec(i,left):
        nonlocal count
        if i==len(ls):
            count+=1
            return list(ms) if resolves(ls,ms) else None
        L=ls[i];low=ms[-1]+1 if i and ls[i-1]==L else 0
        temp=used.copy();lb=0
        for l in ls[i+1:]:
            u=next((x for x in pats(l) if x not in temp),None)
            if u is None:return None
            temp.add(u);lb+=u.bit_count()
        for x in pats(L):
            c=x.bit_count()
            if c+lb>left:break
            if x<low or x in used:continue
            used.add(x);ms.append(x)
            y=rec(i+1,left-c)
            if y is not None:return y
            ms.pop();used.remove(x)
        return None
    s=rec(0,W)
    # W+1 candidate always explicitly checked by construction below.
    return W,W+(s is None),s or g,count

def construct(ls):
    k=len(ls);g=greedy(ls)
    if g is None:return None,None
    W=sum(m.bit_count() for m in g);m=k-1
    if W>m or m%2:return W,(g,False)
    if k==3:return 3,(g,True)
    if ls[-1]>m:
        # Greedy singleton assignment consecutive, replace depth m by m+1.
        assert g[-1]==1<<(m-1)
        g[-1]=1<<m
        return m,(g,False)
    if ls[0]<=m//2-2 and ls[1]<=m//2-1:return m,(g,False)
    return m+1,(g,True)

if __name__=='__main__':
    import sys,time
    H,K=map(int,sys.argv[1:]);stats=Counter();start=time.time()
    for k in range(3,K+1):
        for ls in combinations_with_replacement(range(1,H+1),k):
            v,cert=construct(ls);stats['all']+=1
            if v is None:
                assert any(sum(x<=L for x in ls)>2**L for L in ls);continue
            stats['finite']+=1;g,hub=cert
            assert len(set(g))==k and all(m.bit_length()<=L for m,L in zip(g,ls))
            assert sum(m.bit_count() for m in g)+hub==v
            assert resolves(ls,g,hub),(ls,g,hub,v)
            w,md,ms,c=opt(ls)
            assert md==v,(ls,w,md,v)
            stats['extra']+=v>w
        print('k',k,'stats',dict(stats),'sec',round(time.time()-start,2),flush=True)
