#!/usr/bin/env python3
"""Exact certificate for simultaneous antipodal cycle-coordinate merges.

Python 3 standard library only.  Enumerate all partitions of the 2k attachment
positions into blocks of size >=2, up to dihedral symmetry; compute T(y,0)
of the source and folded lists by integer deletion-contraction.  No numerical
rank decisions.  For each loopless folded list check coefficientwise
P_source >= (1+y)^d P_folded, d = rank(source)-rank(folded).
"""
from functools import lru_cache
from itertools import zip_longest
from math import gcd
import argparse

def primitive(v):
    g = gcd(*v)
    if not g:
        return tuple(v)
    if next(x for x in v if x) < 0:
        g = -g
    return tuple(x // g for x in v)

def project(vs, a):
    j = next(i for i, x in enumerate(a) if x)
    return [primitive(tuple(a[j]*v[i] - v[j]*a[i]
                            for i in range(len(a)) if i != j)) for v in vs]

def normlist(vs):
    # Repeated nonzero hyperplanes do not change the characteristic polynomial.
    return tuple(sorted(set(primitive(v) for v in vs)))

@lru_cache(maxsize=300000)
def rank(vs):
    if not vs:
        return 0
    nonzero = [v for v in vs if any(v)]
    if not nonzero:
        return 0
    a = nonzero.pop()
    return 1 + rank(normlist(project(nonzero, a)))

def plus(a, b):
    return tuple(x+y for x,y in zip_longest(a,b,fillvalue=0))

@lru_cache(maxsize=300000)
def P(vs):
    if not vs:
        return (1,)
    if not any(vs[0]):
        return (0,)
    a, rest = vs[-1], vs[:-1]
    co = P(normlist(project(rest, a)))
    if rank(vs) > rank(rest):
        return (0,) + co
    return plus(P(rest), co)

def partitions(n):
    blocks = []
    word = []
    def visit(i):
        if i == n:
            if all(s >= 2 for s in blocks):
                yield tuple(word)
            return
        # Number of currently singleton blocks is a necessary lower bound on
        # the remaining positions; pruning cannot remove a valid partition.
        if blocks.count(1) > n-i:
            return
        for j in range(len(blocks)):
            blocks[j] += 1
            word.append(j)
            yield from visit(i+1)
            word.pop()
            blocks[j] -= 1
        blocks.append(1)
        word.append(len(blocks)-1)
        yield from visit(i+1)
        word.pop()
        blocks.pop()
    yield from visit(0)

def relabel(word):
    d = {}
    return tuple(d.setdefault(x, len(d)) for x in word)

def canonical(word):
    n = len(word)
    # Rotation and reversal preserve the antipodal identification i~i+k.
    for sign in (1, -1):
        for start in range(n):
            if relabel(word[(start+sign*i)%n] for i in range(n)) < word:
                return False
    return True

def vectors(word, folded):
    n = len(word)
    m = n//2 if folded else n
    xs = [tuple(int(i==j) for j in range(m)) for i in range(m)]
    zs = [tuple(a-b for a,b in zip(xs[i],xs[(i-1)%m]))
          for i in range(m)]
    # Conservation at the hubs, before or after x_i=x_{i+k}.
    rel = [primitive(tuple(sum(zs[i%m][j] for i,b in enumerate(word) if b==h)
                           for j in range(m))) for h in range(max(word)+1)]
    vs = xs + zs
    while any(any(a) for a in rel):
        a = next(a for a in rel if any(a))
        rel = project(rel,a)
        vs = project(vs,a)
    return normlist(vs)

def check(k):
    total=representatives=loopless=0
    min_d=2*k
    for word in partitions(2*k):
        total+=1
        if not canonical(word):
            continue
        representatives+=1
        N=vectors(word,True)
        pn=P(N)
        if pn==(0,):
            continue
        loopless+=1
        M=vectors(word,False)
        p=P(M)
        d=rank(M)-rank(N)
        min_d=min(min_d,d)
        assert len(p)==rank(M)+1 and len(pn)==rank(N)+1, (k,word,p,pn)
        target=pn
        for _ in range(d):
            target=plus(target,(0,)+target)
        if any(a<b for a,b in zip_longest(p,target,fillvalue=0)):
            raise AssertionError((k,word,p,pn,d,target))
    print(f'k={k} partitions={total} dihedral_reps={representatives} loopless={loopless} min_d={min_d}',flush=True)
    rank.cache_clear()
    P.cache_clear()

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--max-k',type=int,default=5)
    parser.add_argument('--min-k',type=int,default=2)
    args=parser.parse_args()
    for k in range(args.min_k,args.max_k+1):
        check(k)
