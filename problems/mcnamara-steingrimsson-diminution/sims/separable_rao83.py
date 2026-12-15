#!/usr/bin/env python3
"""Exact recursive coatom ordering search, with prescribed initial segment.
Works on distinct permutation patterns (not embeddings).
"""
from functools import lru_cache
from separable_interval_obstructions83 import standardize, downset, bad_lowers, sep
import argparse

@lru_cache(None)
def coatoms(t):
    return tuple(sorted({standardize(t[:i]+t[i+1:]) for i in range(len(t))}))

@lru_cache(None)
def rao(s,t,required=frozenset()):
    """Return a coatom ordering witnessing dual CL-shellability, or None.
    'required' is precisely the set required to precede every other coatom.
    """
    if len(t)-len(s)<=1:
        return (s,) if t!=s else ()
    C=tuple(x for x in coatoms(t) if s in downset(x))
    idx={x:i for i,x in enumerate(C)}
    req=sum(1<<idx[x] for x in required)
    U=tuple(x for x in downset(t) if s in downset(x) and len(x)<=len(t)-1)
    ui={x:i for i,x in enumerate(U)}
    def mask(x):return sum(1<<ui[y] for y in downset(x) if y in ui)
    masks=tuple(mask(x) for x in C)
    ch=tuple(tuple(x for x in coatoms(c) if s in downset(x)) for c in C)
    chm=tuple(tuple(mask(x) for x in xs) for xs in ch)
    allm=(1<<len(C))-1
    @lru_cache(None)
    def below(A):
        if not A:return 0
        z=A&-A
        return masks[z.bit_length()-1]|below(A^z)
    @lru_cache(None)
    def search(A):
        if A==allm:return ()
        allowed=(req&~A) or (allm&~A)
        earlier=below(A)
        for j,c in enumerate(C):
            if not (allowed>>j)&1:continue
            pref=frozenset(x for x in ch[j] if (earlier>>ui[x])&1)
            cover=0
            for x,m in zip(ch[j],chm[j]):
                if x in pref:cover|=m
            if (masks[j]&earlier)&~cover:continue
            if rao(s,c,pref) is None:continue
            tail=search(A|(1<<j))
            if tail is not None:return (c,)+tail
        return None
    return search(0)

def census(maxn, minrank=3):
    for n in range(3,maxn+1):
        tested=bad=0
        for t in sep(n):
            unsafe=bad_lowers(t,False)
            for s in downset(t)-unsafe:
                if not s or n-len(s)<minrank:continue
                tested+=1
                if rao(s,t) is None:
                    bad+=1
                    raise AssertionError(('NO RAO',s,t))
        print(n,tested,bad,rao.cache_info(),flush=True)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--maxn',type=int,default=8);p.add_argument('--minrank',type=int,default=3);a=p.parse_args();census(a.maxn,a.minrank)
