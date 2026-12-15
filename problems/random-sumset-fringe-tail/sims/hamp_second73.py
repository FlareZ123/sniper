#!/usr/bin/env python3
"""Finite diagnostics of the full-star decomposition and second-maximal loss.
All relation ranks are over Q (integer elimination), no sampling in the
bounded exhaustive subset test. The theorems themselves are proved in prose.
"""
from collections import Counter, defaultdict
from itertools import combinations
from math import comb
from hamp_rank73 import loss_rank, symmetric, representations, loss_vectors, project


def full_star_groups(A):
    """Return number of distinct addends and counts of actual positive triples."""
    assert A and A[0] == 0
    S = set(A)
    addends = set()
    groups = defaultdict(list)
    for i, x in enumerate(A[1:], 1):
        for y in A[i:]:
            if x+y in S:
                addends.update((x, y))
                groups[x+y].append((x,y))
    return len(addends), groups


def midpoint(q, free=0):
    return symmetric(q, free) + [(0,)*(q+free)]


def main():
    hist=Counter(); full=Counter(); second=Counter()
    # All normalized subsets through span 15.
    for mask in range(1<<15):
        A=[0]+[i+1 for i in range(15) if mask>>i&1]
        L,r=loss_rank(A)
        assert L<=r*(r+1)
        if r>=3 and L!=r*(r+1):
            assert L<=r*r,(A,L,r)
            if L==r*r: second[r]+=1
        ell,groups=full_star_groups(A)
        if ell==2*r:
            pairs=[p for g in groups.values() for p in g]
            assert len(pairs)==r and all(x!=y for x,y in pairs)
            assert len({x for p in pairs for x in p})==2*r
            assert L==sum(len(g)*(len(g)+1) for g in groups.values()),(A,L,r,groups)
            full[r,len(groups)]+=1
        hist[r,L]+=1
    reps=0
    for q in range(2,10):
        for f in range(5):
            A=midpoint(q,f); rep=representations(A)
            assert loss_vectors(A)==q*q
            assert loss_rank(project(A))==(q*q,q)
            exceptional={tuple(-int(j==i) for j in range(q+f)) for i in range(q,q+f)}
            assert all(len(s)==2*q+1 if v in exceptional else len(s)<=3 for v,s in rep.items())
            assert exceptional<=rep.keys()
            reps+=len(rep)
    print('Normalized subsets:',sum(hist.values()),'rank-loss classes:',len(hist))
    print('Full-star cases:',sum(full.values()),'by rank and output groups:',sorted(full.items()))
    print('Second-maximum cases:',sorted(second.items()))
    print('Midpoint model representations:',reps)
    print('PASS (finite diagnostics; no all-rank claim from enumeration)')

if __name__=='__main__': main()
