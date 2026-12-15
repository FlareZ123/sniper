#!/usr/bin/env python3
"""Finite boundary signatures for a matching cut.
A symbol M represents one nonempty contracted path of arbitrary interior length.
No bound on graph order. Python 3.10+ standard library.
"""
from functools import lru_cache
from itertools import permutations, product, combinations
import sys

M = int(sys.argv[1]) if len(sys.argv)>1 else 5
FULL = (1 << M)-1
PORTS = tuple(range(M))

def matchings(p):
    if not p:
        yield ()
        return
    a, *q = p
    yield from matchings(q)
    for i,b in enumerate(q):
        for P in matchings(q[:i]+q[i+1:]):
            yield ((a,b),)+P

SIGS = tuple((mask,P) for mask in range(1,FULL+1) for P in matchings([i for i in PORTS if mask>>i&1]))
SI = {p:i for i,p in enumerate(SIGS)}
COMPAT=[]
for m,P in SIGS:
    c=0
    for j,(n,Q) in enumerate(SIGS):
        if m!=n or len(P)+len(Q)<m.bit_count()-1:
            continue
        reached=m&-m
        while True:
            r=reached
            for a,b in P+Q:
                x=(1<<a)|(1<<b)
                if r&x: r|=x
            if r==reached:break
            reached=r
        if reached==m:c|=1<<j
    COMPAT.append(c)

@lru_cache(None)
def cm(mask):
    out=0
    while mask:
        low=mask&-mask;mask-=low
        out|=COMPAT[low.bit_length()-1]
    return out

@lru_cache(None)
def wordsigs(w):
    """All signature choices of a spanning subforest of the word-path.
    Interior runs are kept intact; cut only between consecutive symbols.
    Each subpath must use at least one distinct boundary port at an endpoint.
    """
    if not w:return ((0,()),)
    ans=set()
    for t in range(1,len(w)+1):
        ends=tuple(sorted(set(x for x in (w[0],w[t-1]) if x<M)))
        if not ends:continue
        options=[(1<<a,()) for a in ends]
        if len(ends)==2: options.append(((1<<ends[0])|(1<<ends[1]),(ends,)))
        for (u,p),(v,q) in product(options,wordsigs(w[t:])):
            assert not u&v
            ans.add((u|v,tuple(sorted(p+q))))
    return tuple(ans)

@lru_cache(None)
def forestsig(words):
    out=0
    for t in product(*(wordsigs(w) for w in words)):
        mask=0; pairs=[]
        for u,p in t:
            assert not u&mask
            mask|=u;pairs+=p
        if mask.bit_count()-2*len(pairs)>2:continue
        out |= 1<<SI[(mask,tuple(sorted(pairs)))]
    return out

def canonical(words):return tuple(sorted(min(w,w[::-1]) for w in words))

def comps(n,k):
    if k==1:
        yield (n,);return
    for a in range(n+1):
        for b in comps(n-a,k-1):yield (a,)+b

def write_cnf(path,cnf):
    nv,clauses=cnf
    with open(path,'w') as f:
        f.write(f'p cnf {nv} {len(clauses)}\n')
        for c in clauses:f.write(' '.join(map(str,c))+' 0\n')
    print(path,nv,len(clauses),flush=True)
