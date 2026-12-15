"""Exact diagnostics for all-parameter complete-bipartite-union theorem.
Uses literal independent sets and stable partitions, not the proof's formulas.
"""
from check_partition_initial import (multipartite, union, partitions, independent_sets,
                                      bell, diff, mod_bell, graph)
from itertools import combinations, combinations_with_replacement
from math import comb


def test(groups):
    D=union(*(multipartite(p) for p in groups)); N=len(D)
    ell=sum(a for a,b in groups); d=sum(b for a,b in groups)
    m=sum(a==b for a,b in groups); gap=d-ell
    assert gap>0
    blocks=independent_sets(D); top=[s for s in blocks if s.bit_count()==d]
    assert len(top)==2**m and all(s&t for s in top for t in top)
    assert all(not any(D[v]&(((1<<N)-1)^s) for v in range(N) if not (s>>v&1)) for s in top)
    if gap>=2:
        near=[s for s in blocks if s.bit_count()==d-1]
        for s in near:
            pairs=sum(t.bit_count()==2 and not (s&t) for t in blocks)
            assert pairs>comb(ell,2)
    else:
        unbalanced=next(a for a,b in groups if a<b)
        h=sum(a==b==1 for a,b in groups); T=2**m
        near=[s for s in blocks if s.bit_count()==ell]
        n=len(near);p=sum(not (s&t) for s,t in combinations(near,2))
        assert 2*n==T*(2*(ell+2)-h)
        assert p==T*(d+(unbalanced==1))
        val=1-n+p
        if not val:
            assert len(groups)==2 and h==1 and unbalanced>=2
            E=sum(t.bit_count()==2 for t in blocks)
            sum_residual_pairs=sum(sum(t.bit_count()==2 and not (s&t) for t in blocks) for s in near)
            derivative=E-sum_residual_pairs-comb(ell,2)*(n-2*p)
            assert derivative==-2*(unbalanced+1)
    # Full exact Bell remainder on a smaller-order subset of the diagnostics.
    if N<=10:
        d0,_,P=partitions(D); assert d0==d
        expected={p:c*2**m for p,c in bell(ell,d).items()}
        assert diff(P,d-1)==expected
        A={p:c for p,c in P.items() if not p[-1]}
        assert mod_bell(A,ell,d),groups


if __name__=='__main__':
    pairs=[(a,b) for a in range(1,5) for b in range(a,6)]
    count=0
    for q in (2,3,4):
        for groups in combinations_with_replacement(pairs,q):
            if sum(a+b for a,b in groups)>15 or all(a==b for a,b in groups):continue
            test(groups);count+=1
    print('PASS: literal mixed bipartite counts, derivatives and small exact Bell remainders:',count)
