#!/usr/bin/env python3
"""Exact diagnostics of the canonical-path high-transform deformation argument.

Uses direct normal-product determinant expansion from the signed theorem's replay.
Tests the main path, r-divisibility, shape-uniform coefficient domination and
high-level q-divided derivatives at modest translations. No dependencies.
"""
from collections import defaultdict
from itertools import combinations, product
from math import comb
from q_gauss_translation_agent22 import (
    signed_polynomial, addto, mul, divide_binomial, ONE, qbin)


def main_path(A,C,b):
    """q^-binom(b,2) times the forced-normalized (W+tI)(V+tI) additive paths."""
    states={tuple(A):ONE}
    for _ in range(b):
        out=defaultdict(lambda:defaultdict(int))
        for p,poly in states.items():
            for i,a in enumerate(p):
                for down,up in product((0,1),repeat=2):
                    h=a-down
                    c=h+up
                    if (i and c<=p[i-1]) or (i+1<len(p) and c>=p[i+1]):
                        continue
                    new=p[:i]+(c,)+p[i+1:]
                    W={(2*a-1,0):1,(a-1,1):1} if down else {(a,0):1,(0,1):1}
                    V=ONE if up else {(h,0):1,(0,1):1}
                    addto(out[new],mul(poly,mul(W,V)))
        states={p:{k:v for k,v in x.items() if v} for p,x in out.items()}
    ans=states.get(tuple(C),{})
    for a,c in zip(A,C):
        for h in range(c+1,a+1):
            ans=divide_binomial(ans,h)
    return {(q-comb(b,2),t):v for (q,t),v in ans.items()}


def canonical(A,C,b):
    """One minimal-root path weight for each possible rank-slot allocation."""
    minL=[abs(a-c) for a,c in zip(A,C)]
    out=defaultdict(int)
    for L in product(*(range(d,b+1) for d in minL)):
        if sum(L)!=b:
            continue
        exponent=-comb(b,2)
        for a,c,ell,d in zip(A,C,L,minL):
            exponent+=sum(3*h-2 for h in range(c+1,a+1))
            exponent+=sum(h for h in range(a,c))
            exponent+=(ell-d)*(2*c-1)
        out[exponent,0]+=1
    return dict(out)


def rpoly(poly,shift):
    """Sparse Laurent q poly at t=0, shifted before q=1+r."""
    if not poly:
        return [0]
    lo=min(q+shift for q,t in poly)
    assert lo>=0
    out=[0]*(max(q+shift for q,t in poly)+1)
    for (q,t),w in poly.items():
        assert t==0
        for i in range(q+shift+1):
            out[i]+=w*comb(q+shift,i)
    return out


def qderiv(poly,E,k,n):
    out=defaultdict(int)
    for (q,j),w in poly.items():
        d=E-j
        if d>=k:
            addto(out,qbin(d,k),(-1)**j*w,qe=q+(d-k)*n)
    return {k:v for k,v in out.items() if v}


def check(A,C,b):
    delta=sum(abs(a-c) for a,c in zip(A,C))
    if delta>b:
        return 0,0,0
    kappa=sum(max(0,a*a-c*c) for a,c in zip(A,C))
    E=2*b-delta
    Z=signed_polynomial(A,C,b,b)
    M=main_path(A,C,b)
    P=canonical(A,C,b)
    diff=defaultdict(int,Z)
    addto(diff,M,-1)
    shift=b*b-kappa
    # Much smaller envelope than the proof's deliberately generous cutoff.
    # The unbounded proof does not depend on these tested constants.
    exponent=20*(b+1)**2
    constant=2**(20*(b+1)**2)
    bound=rpoly(mul(P,{(exponent+1,0):constant,(exponent,0):-constant}),shift)
    coeff_checks=0
    for j in range(E+1):
        d={(q,0):v for (q,t),v in diff.items() if t==j and v}
        p=rpoly(d,shift)
        assert p[0]==0
        assert len(p)<=len(bound) or not any(p[len(bound):])
        assert all(abs(v)<=bound[i] for i,v in enumerate(p[:len(bound)]))
        if j==0:
            assert min(p)>=0
        coeff_checks+=len(p)
    trans_checks=0
    for k in range(b,E+1):
        for n in (b,2*b+1):
            main=rpoly(qderiv(M,E,k,n),shift)
            assert min(main)>=0
            # Canonical paths supply a term with all roots differentiated.
            low=rpoly(P,shift+(E-k)*n)
            assert len(low)<=len(main) and all(v<=main[i] for i,v in enumerate(low))
            if k<E:
                # They also supply a term with exactly one root left over.
                low=rpoly(mul(P,{((E-k)*n,0):1,((E-k-1)*n+b,0):-1}),shift)
                assert len(low)<=len(main) and all(v<=main[i] for i,v in enumerate(low))
            trans_checks+=len(main)
    return 1,coeff_checks,trans_checks


def run():
    total=[0,0,0]
    for m in (1,2,3):
        lists=list(combinations(range(3),m))
        for A,C in product(lists,repeat=2):
            for b in range(1,5):
                v=check(A,C,b)
                total=[a+c for a,c in zip(total,v)]
    # Large separated heights test the lack of a gap-dependent envelope.
    for A,C in [((0,20),(1,20)),((0,30),(0,31)),((10,20),(10,20)),((0,1,20),(0,2,21)),((0,3,7),(1,2,7))]:
        for b in (3,4,5):
            v=check(A,C,b)
            total=[a+c for a,c in zip(total,v)]
    print('minors, deformation r-coefficients, main derivative r-coefficients:',*total,'PASS')


if __name__=='__main__':
    run()
