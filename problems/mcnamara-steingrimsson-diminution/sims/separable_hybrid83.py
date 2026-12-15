#!/usr/bin/env python3
"""Monotone occurrence switches: pairwise precedence versus separating tree."""
from bisect import bisect_right
from collections import defaultdict
from functools import lru_cache
from itertools import combinations
import argparse
from separable_interval_obstructions83 import standardize, separating_cut, sep, downset, direct_dup_lowers, actual_disconnected


def valid(t, p, a):
    return all(x<y for x,y in zip(a,a[1:])) and standardize(tuple(t[i] for i in a))==p


def precedence(t,p,a,b):
    """Edges j -> i: j must switch before or together with i."""
    d=tuple(i for i in range(len(p)) if a[i]!=b[i])
    def good(i,j,x,y):
        return x!=y and ((i<j)==(x<y)) and ((p[i]<p[j])==(t[x]<t[y]))
    return {i:{j for j in d if j!=i and not good(i,j,b[i],a[j])} for i in d}


def scc_order(pred):
    """Topological SCC order via reachability; for small exact census."""
    reach={i:{i}|p for i,p in pred.items()}
    for k in pred:
        for i in pred:
            if k in reach[i]:reach[i].update(reach[k])
    left=set(pred); out=[]
    while left:
        i=min(left,key=lambda j:len(reach[j]&left))
        c=frozenset(j for j in left if j in reach[i] and i in reach[j])
        assert reach[i]&left==c
        out.append(c);left.difference_update(c)
    return out


def boundaries(p,sg):
    n=len(p)
    return (0,)+tuple(k for k in range(1,n) if (max(p[:k])==k-1 if sg=='+' else min(p[:k])==n-k))+(n,)


def tree_blocks(t,p,a,b,offset=0):
    """Atomic blocks: moving indecomposable factors and recursive common slices."""
    if a==b:return []
    k,sg=separating_cut(t)
    tb=boundaries(t,sg);pb=boundaries(p,sg)
    common=defaultdict(list);out=[]
    for l,r in zip(pb,pb[1:]):
        x=bisect_right(tb,a[l])-1;y=bisect_right(tb,b[l])-1
        assert a[r-1]<tb[x+1] and b[r-1]<tb[y+1]
        if x!=y:out.append(frozenset(range(offset+l,offset+r)))
        else:common[x].append((l,r))
    for x,ls in common.items():
        l=ls[0][0];r=ls[-1][1];o=tb[x]
        assert sum(v-u for u,v in ls)==r-l
        out.extend(tree_blocks(standardize(t[o:tb[x+1]]),standardize(p[l:r]),
                    tuple(i-o for i in a[l:r]),tuple(i-o for i in b[l:r]),offset+l))
    return out


@lru_cache(None)
def obstruction_ranks(t,exact):
    D={s:2 for s in downset(t)}
    direct=({s for s in D if len(t)-len(s)>=3 and actual_disconnected(s,t)}
            if exact else direct_dup_lowers(t))
    for a in direct:
        for s in downset(a):D[s]=max(D[s],len(t)-len(a))
    for i in range(len(t)):
        for s,d in obstruction_ranks(standardize(t[:i]+t[i+1:]),exact).items():D[s]=max(D[s],d)
    return D


def census(maxn=7,exactn=7):
    total=0
    for n in range(1,maxn+1):
        pairs=big=0;worst=0
        for t in sep(n):
            D=obstruction_ranks(t,n<=exactn);occ=defaultdict(list)
            for k in range(1,n+1):
                for a in combinations(range(n),k):occ[standardize(tuple(t[i] for i in a))].append(a)
            for p,aa in occ.items():
                for a,b in combinations(aa,2):
                    blocks=scc_order(precedence(t,p,a,b))
                    assert set(blocks)==set(tree_blocks(t,p,a,b)),(t,p,a,b,blocks)
                    x=list(a);mx=0;switched=set()
                    for block in blocks:
                        old=set(x);assert not switched&block
                        switched.update(block)
                        for i in block:x[i]=b[i]
                        assert valid(t,p,x),(t,p,a,b,block,x)
                        assert len(old-set(x))==len(block)
                        mx=max(mx,len(block))
                    assert tuple(x)==b and mx<=D[p]
                    # Even stronger pair-local bound, inside union of endpoints.
                    union=standardize(tuple(t[i] for i in sorted(set(a)|set(b))))
                    assert mx<=obstruction_ranks(union,n<=exactn)[p]
                    pairs+=1;big+=mx>=3;worst=max(worst,mx)
        total+=pairs
        print(f'n={n} tops={len(sep(n))} pairs={pairs} large={big} maxSCC={worst}',flush=True)
    print(f'PASS total={total}',flush=True)


if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--maxn',type=int,default=7)
    ap.add_argument('--exactn',type=int,default=7);a=ap.parse_args();census(a.maxn,a.exactn)
