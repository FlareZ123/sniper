#!/usr/bin/env python3
"""Exact algebraic certificate for optimizing Agent 47's non-round family.

This checks arithmetic in the analytic optimization note. It is not a finite
search used to establish the family optimum. Construction: Agent 47, proof
blob 0140eabb7b089becd36e413b29fc7295ba12c26f. Optimization: Agent 6.
"""
from fractions import Fraction as F
import json


def mul(p,q):
    out=[F(0)]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q):out[i+j]+=a*b
    return out


def evaluate(p,c):
    out=F(0)
    for a in reversed(p):out=out*c+a
    return out


def main():
    P=list(map(F,(-2169,816,-16)))
    radicand=mul(list(map(F,(-15,14))),list(map(F,(48,-10))))
    polynomial=mul(P,P)
    for i,a in enumerate(radicand):polynomial[i]-=576*a
    expected=list(map(F,(5119281,-4013280,815904,-26112,256)))
    assert polynomial==expected
    left,right=F(7,2),F(43,10)
    assert evaluate(polynomial,left)==-13511
    assert evaluate(polynomial,F(4))==514993
    # P is positive and increasing on the proof interval.
    assert evaluate(P,left)==491>0
    assert 816-32*right>0
    # At the critical x, r,d and s=r-d stay inside the strict domain.
    for c in (left,right):
        x=(21-4*c)/18;r=(14*c-15)/9;d=(8*c-21)/3;s=r-d
        assert 0<x<1 and x<(5-c)/2
        assert 0<d<r and s>=F(5,9)
        assert 5*r-7*s==(140*c-411)/9>=F(79,9)
        assert evaluate(radicand,c)==81*r*s>0
        assert 2*c-F(7,2)-3*x==d
        assert 3*r-2*c-2==d
        assert 2*c-4+2*x==r
    # These are monotone affine endpoint bounds, not a sampled-domain claim.
    assert (9-2*right)/3>0
    assert (F(9,2)-right)/3>0
    assert 3*left-9>=F(3,2)
    lo,hi=F(3517061643,10**9),F(3517061644,10**9)
    assert F(3517,1000)<lo<hi<F(4)
    assert evaluate(polynomial,lo)<0<evaluate(polynomial,hi)
    assert evaluate(P,lo)>0 and evaluate(P,hi)>0
    print(json.dumps({
        'source_construction_blob':'0140eabb7b089becd36e413b29fc7295ba12c26f',
        'quartic_coefficients_descending':[str(a) for a in reversed(polynomial)],
        'exact_isolation':[str(lo),str(hi)],
        'isolation_signs':[-1,1],
        'left_endpoint_quartic':'-13511',
        'quartic_at_four':'514993',
        'monotonicity':'analytic G derivative is strictly greater than 3',
        'achievability':'fixed rates below root, strict perturbation, then all-length limsup',
        'status':'PASS'
    },indent=2))


if __name__=='__main__':main()
