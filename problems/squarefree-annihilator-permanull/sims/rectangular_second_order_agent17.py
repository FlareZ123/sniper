#!/usr/bin/env python3
"""Exact contraction diagnostics for the codimension-two obstruction classification.
No computation is a premise of the analytic second-order expansion.
"""
from itertools import product, combinations, combinations_with_replacement
from rectangular_extension_agent17 import prod, rank


def per(rows, p):
    n=len(rows)
    return prod(rows,p).get((1<<n)-1,0)


def contract_fails(basis, exceptions, p, k):
    # W rows can repeat: a basis replicated k times realizes every test.
    for t in range(min(k,len(exceptions))+1):
        for E in combinations(range(len(exceptions)),t):
            for I in combinations_with_replacement(range(len(basis)),k-t):
                rows=[exceptions[i] for i in E]+[basis[i] for i in I]
                if per(rows,p):
                    return False
    return True


def triple():
    p=3; k=3; W=[(1,1,1)]; pts=list(product(range(p),repeat=k))
    def in_W(v): return v[0]==v[1]==v[2]
    def in_H(v): return sum(v)%p==0
    tests=0
    for a,b in product(pts,repeat=2):
        expect=in_H(a) and in_H(b) and int(not in_W(a))+int(not in_W(b))<=1
        assert contract_fails(W,[a,b],p,k)==expect,(a,b)
        tests+=1
    print('Triple line, all two-exception contractions:',tests,'PASS')


def quad():
    p=3;k=4; W=[(1,0,1,1),(0,1,1,2)]; pts=list(product(range(p),repeat=k))
    def in_W(v): return (v[2]-v[0]-v[1])%p==0 and (v[3]-v[0]+v[1])%p==0
    for v in pts:
        assert contract_fails(W,[v],p,k)==in_W(v),v
    print('Four-point subline, all one-exception contractions:',len(pts),'PASS')


def zero_coordinates():
    tests=0
    for p in (3,5,7):
        # Exactly one zero coordinate and one noncoordinate relation:
        # remaining two coordinates are nonzero proportional forms.
        W=[(0,1,1)]
        for v in product(range(p),repeat=3):
            assert contract_fails(W,[v],p,3)==(v[0]==0)
            tests+=1
        # Two coordinate zeros and one free coordinate.
        W=[(0,0,1)]
        for a,b in product(product(range(p),repeat=2),repeat=2):
            u=a+(0,);v=b+(0,)
            assert contract_fails(W,[u,v],p,3)==((a[0]*b[1]+a[1]*b[0])%p==0)
            tests+=1
    print('Coordinate-zero cases:',tests,'PASS')


def subline_count():
    p=3; k=4; nonzero=[]
    for a,b,c,d in product(range(1,p),repeat=4):
        W=[(1,0,a,c),(0,1,b,d)]
        if contract_fails(W,[],p,k):
            nonzero.append((a,b,c,d))
            assert (a*d+b*c)%p==0
    assert len(nonzero)==(p-1)**3
    print('Four labeled nonzero-direction subline cores:',len(nonzero),'PASS')


def robust_span():
    # Check the elementary robust-selection step in small examples:
    # if deleting <k rows preserves span W, nonzero k-linear contraction
    # on W has a nonzero distinct-row evaluation.
    from random import Random
    rng=Random(20261203); tests=0
    for p in (3,5):
        for k in (2,3,4):
            for _ in range(25):
                d=rng.randrange(1,k+1)
                B=[]
                while len(B)<d:
                    v=tuple(rng.randrange(p) for _ in range(k))
                    if rank(B+[v],p)>len(B): B.append(v)
                rows=[v for v in B for _ in range(k)]
                rows += [tuple(sum(rng.randrange(p)*u[j] for u in B)%p for j in range(k)) for _ in range(0)]
                # repeated basis realizes every multiset of at most k vectors.
                expected=contract_fails(B,[],p,k)
                actual=all(per([rows[i] for i in I],p)==0 for I in combinations(range(len(rows)),k))
                assert expected==actual
                tests+=1
    print('Robust span distinct-index realizations:',tests,'PASS')


if __name__=='__main__':
    triple();quad();zero_coordinates();subline_count();robust_span()
