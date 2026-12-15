#!/usr/bin/env python3
"""Exact finite incidence checks and rational scalar regression for A28's
common-free-contact heptagon reduction. No continuum or geometric global
optimality is claimed by this diagnostic.
"""
from fractions import Fraction as Q
from itertools import combinations, permutations

def incidence():
    labels = frozenset("LCD")
    sets = list(map(frozenset, ("L", "C", "D", "LC", "LD")))
    patterns = [p for p in combinations(sets, 3) if frozenset().union(*p)==labels]
    assert len(patterns) == 8
    # Positive-excess components already used up by the two matched peaks:
    # each remaining connected incidence component has t=e.
    for p in patterns:
        remaining = list(p)
        while remaining:
            comp = [remaining.pop()]
            while True:
                u = frozenset().union(*comp)
                touch = [x for x in remaining if x & u]
                if not touch:
                    break
                comp.extend(touch)
                remaining = [x for x in remaining if x not in touch]
            assert len(comp)==len(frozenset().union(*comp)), p
        # At least one ordering has each used label appearing contiguously;
        # this is only an abstract ordering, not a geometric realization.
        assert any(all(max(ii)-min(ii)+1==len(ii)
                       for k in labels
                       for ii in [[i for i,x in enumerate(order) if k in x]])
                   for order in permutations(p)), p
    print("8 unmatched incidence patterns:", [tuple("".join(sorted(x)) for x in p) for p in patterns])

def scalar():
    count=0
    for p,q in ((Q(i,60),Q(j,60)) for i in range(1,35) for j in range(1,35)):
        U=(1-p*q)/(p+q)
        if U*U<=Q(5,2) or (1+U*U)*(1+p*p)<=4 or (1+U*U)*(1+q*q)<=4:
            continue
        k=2*U*U/(1+U*U)
        assert k*k>2
        for z in (p,q):
            assert 2*(k*z)**3/(1+(k*z)**2)<2*U*z*z/(1+z*z)
        count+=1
    print(count,"exact rational high-high peak scalar cases")
    count=0
    for u,v in ((Q(i,30),Q(j,30)) for i in range(1,61) for j in range(1,61)):
        if u*v>=1 or (1+u*u)*(1+v*v)>=4:
            continue
        H=2*v*u*u/(1+u*u)
        J=2*u*v*v/(1+v*v)
        assert (1+u*u)**3-8*u**3==(u-1)**2*((1+u*u)**2+2*u*(1+u*u)+4*u*u)
        assert H*H<J and J*J<H
        count+=1
    print(count,"exact rational stable singleton height cases")

if __name__=="__main__":
    incidence()
    scalar()
