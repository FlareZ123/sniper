#!/usr/bin/env python3
"""Exact diagnostics for heterogeneous strong-grid critical-window lemmas.

Checks finite mixed-even rank pairing and all integer nearest-gap thresholds
via the extremal failure depth, plus mixed-arity level/color discrepancy by
integer dynamic programming. These checks supplement the analytic proof.
"""
from itertools import product
from math import comb, prod
from random import Random


def rank_pair_check(ks):
    d=len(ks); M=prod(ks); D=(M//(2**d))*comb(d,d//2)
    cells=list(product(*(range(k) for k in ks)))
    ranks={}
    for p in (0,1):
        seq=sorted((v for v in cells if sum(x%2 for x in v)%2==p),
                   key=lambda v:(sum(x%2 for x in v),v))
        assert len(seq)==M//2
        for i,v in enumerate(seq):ranks[v]=i if p==0 else M-1-i
    assert len(set(ranks.values()))==M
    G=2*M+4*D+2
    checked=repairs=0
    for v in cells:
        j=ranks[v]; parity=sum(x%2 for x in v)%2
        if parity==0:
            assert G-2*j >= (G+1)//2
        for i in range(d):
            w=v[:i]+(v[i]^1,)+v[i+1:]
            jw=ranks[w]
            assert j+jw <= M-1+2*D
            checked+=1
            if parity==1:
                a=max(1,G-2*j+1)
                if a<=(G+1)//2:
                    assert G+1-a <= G-2*jw
                    repairs+=1
    return M,checked,repairs


def level_color_check(ks):
    dp={(0,0,0):1}
    for k in ks:
        q=k//2 if k%2==0 else (k-3)//2
        symbols=[(0,0,0)]*q+[(0,1,0)]*q
        if k%2:symbols += [(0,0,0),(1,0,1),(0,0,2)]
        assert len(symbols)==k
        nxt={}
        for (m,b,c),v in dp.items():
            for mi,bi,ci in symbols:
                key=(m+mi,(b+bi)%2,(c+ci)%3)
                nxt[key]=nxt.get(key,0)+v
        dp=nxt
    M=prod(ks); E=prod(k if k%2==0 else k-1 for k in ks)
    assert sum(dp.values())==M
    odds=sum(k%2 for k in ks)
    levels=[sum(dp.get((m,b,c),0) for b in range(2) for c in range(3))
            for m in range(odds+1)]
    assert any(k%2==0 for k in ks)
    checked=0
    for b in range(2):
        for c in range(3):
            dev=0
            for m,total in enumerate(levels):
                n=dp.get((m,b,c),0)
                assert n==dp.get((m,1-b,c),0)
                dev+=abs(6*n-total);checked+=1
            assert dev<=2*E
    return checked


def main():
    rng=Random(20261201)
    vecs=[ks for d in range(1,6) for ks in product((2,4,6),repeat=d)]
    vecs += [tuple(rng.choice((2,4,6,8)) for _ in range(d))
             for d in (6,7,8,9) for _ in range(8)]
    vecs=[ks for ks in vecs if prod(ks)<=50000]
    counts=[0,0,0]
    for ks in vecs:
        for i,v in enumerate(rank_pair_check(ks)):counts[i]+=v
    mixed=[(2,)+(tuple(rng.choice((2,3,4,5,6,7,8,9)) for _ in range(d-1)))
           for d in range(2,101)]
    c=sum(level_color_check(ks) for ks in mixed)
    print('mixed-even arity vectors:',len(vecs))
    print('anchor ranks, directed flips, nontrivial integer repairs:',*counts)
    print('heterogeneous mixed-color vectors:',len(mixed))
    print('exact level-color discrepancy checks:',c)


if __name__=='__main__':main()
