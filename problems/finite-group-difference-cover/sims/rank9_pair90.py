#!/usr/bin/env python3
"""Exact scalar replay of the rank-nine L60 quotient-pair reduction.
Run from sims with defect44_141.py present. No LP solver or floating point.
The RM weight gap is proved in the accompanying note; its only arithmetic
subcase is checked by check_gap_arithmetic().
"""
from itertools import product
import defect44_141 as old

P = (19, 1, 3, 2)
T = old.T


def check_gap_arithmetic():
    # Full-affine-span proof of the small-weight gap for RM(r,m), m<=8.
    # Degree 0 and 1 are elementary; degree m is trivial.
    for m in range(2, 9):
        for r in range(2, m):
            d = 2 ** (m-r)
            for k in range(1, d//2):
                assert (d+k)**2 + (2**m-1)*k*k != 2**m*(d+k)


def forbidden_types():
    # u,v,off from the existing complete L60 nonzero-defect table.
    for u,V,o in ((5,6,0),(-7,4,1),(9,4,1)):
        for v in (V,-V):
            for ns in product(*(range(n+1-(i==3)) for i,n in enumerate(P))):
                d = tuple(n-2*x for n,x in zip(P,ns))
                z = sum((i+1)*x for i,x in enumerate(d))
                if z == u*v and (ns[0]+ns[2])%2 == o:
                    assert abs(u*(d[0]+d[2])+v) > 60


def pair_inequality():
    # E-values e,d and B membership b,c at the two points in an s-pair.
    for e,d,b,c in product(range(5),range(5),range(2),range(2)):
        if abs(e-b-d+c) <= 1:
            assert (e-d)**2-(b-c)*(e-d) <= (
                e%2+d%2+2*(int(e==2)-int(d==2))**2)


def base_profiles():
    counts, ps, _ = old.census(60)
    assert counts == (112901,953,746,356)
    ps = [p for p in ps if any(p[3:]) and p[5]==0]
    ps = [p for p in ps if not (sum(n*t[3] for n,t in zip(p,T))<32 and
                               sum(n*t[3]**2 for n,t in zip(p,T))>43)]
    assert len(ps)==310
    return ps


def main():
    check_gap_arithmetic(); forbidden_types(); pair_inequality()
    ps=base_profiles()
    ps=[p for p in ps if p[2]==p[7]==p[8]==0]
    n=len(ps)
    ps=[p for p in ps if sum(k*t[3] for k,t in zip(p,T))>=32 or
        3*p[3]+12*p[4]+5*p[6]<=96]
    assert len(ps)==15
    # Odd off-g support is RM(4,8); weight 20 is forbidden.
    ps=[p for p in ps if p[3]+p[6]!=20]
    expected=(
        (3,1,0,22,2,0,6,0,0), (3,1,0,26,1,0,6,0,0),
        (3,1,0,30,0,0,6,0,0), (4,2,0,22,0,0,6,0,0),
        (6,0,0,22,2,0,6,0,0), (6,0,0,26,1,0,6,0,0),
        (6,0,0,30,0,0,6,0,0), (7,1,0,22,0,0,6,0,0),
        (10,0,0,22,0,0,6,0,0),)
    assert tuple(ps)==expected
    print('PASS: 310 ->',n,'-> 15 -> 9 necessary scalar profiles')
    for p in ps:print(p)

if __name__=='__main__':main()
