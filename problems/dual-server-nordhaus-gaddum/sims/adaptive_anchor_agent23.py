#!/usr/bin/env python3
"""A23 adaptive monochromatic anchor bound; exact order-45 residual closure."""
from fractions import Fraction as Q
from itertools import combinations_with_replacement
from colored_domination_frontier import (
    global_pair_lower, global_degree_lower, dense_anchor, greedy_anchor,
)
from stratified_frontier_agent1 import (
    F, dense, low, hybrid, paircase, disjoint, pair_repair2,
    ginterleave, gb3,
)

def adaptive_anchor(M,t,c,l,d,A):
    N=M-d-1
    assert 2<=d<M and 1<=l<d and t>=2
    f=F(d,l,d)[0]
    worst=Q(0)
    for aa in combinations_with_replacement(range(d+1),t):
        best=None
        impossible=False
        for j in range(t+1):
            k=min(j,t-1)
            u=(max(0,sum(max(0,c-a) for a in aa[:j])-k)+k-1)//k if k else 0
            if u>N:
                impossible=True
                break
            v=d+j+(N-u)*f+sum(F(d,a,d)[0] for a in aa[j:])
            best=v if best is None else min(best,v)
        if impossible:
            continue
        assert best<A+1,(M,t,c,l,d,aa,best,A)
        worst=max(worst,best)
    return worst

def residual(n,b):
    A=3*(n-1)//b
    s0=global_pair_lower(n,b,A)
    assert s0==2
    gaps=[]
    for t in range(1,b+1):
        if gb3(n,0,t,b,A) or gb3(n-t,t,b-t,b-t,A):
            continue
        assert t==3
        s=max(s0,t-2);M=n-t;g=b-t;q=max(0,g-2)
        d0=global_degree_lower(n,b,A,s,t)
        assert d0>=9
        c=max(0,d0-t+1)
        for l in range(max(1,q),M-1):
            if ginterleave(M,g,g,l,A-t) is not None or paircase(M,t,0,l,A):
                break
            if disjoint(M,t,l,A) or q>=3 and pair_repair2(M,t,0,q,l,A):
                continue
            for d in range(l+1,M):
                if dense(M,t,0,d,A) or low(M,t,0,d,l,A) or hybrid(M,t,d,l,A):
                    continue
                if dense_anchor(M,t,g,c,s,d,A) or greedy_anchor(M,t,g,c,s,d,l,A):
                    continue
                gaps.append((t,l,d))
                w=adaptive_anchor(M,t,c,l,d,A)
                print("PASS adaptive anchor",n,b,t,l,d,"worst",w,flush=True)
    assert set(gaps)<={(3,3,11),(3,3,12)},gaps
    return gaps

if __name__=="__main__":
    assert adaptive_anchor(42,3,7,3,11,18)==18
    assert adaptive_anchor(42,3,7,3,12,18)==Q(207,11)
    print("PASS n=45 b=7, residual rows",residual(45,7))
