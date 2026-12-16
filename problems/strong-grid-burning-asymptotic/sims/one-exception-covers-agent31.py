#!/usr/bin/env python3
"""Exact cell-arrangement and rational incidence checks for one-exception covers."""
from itertools import product, combinations_with_replacement
from fractions import Fraction as F


def cyclic(m, p, a, b, e=0):
    z = []
    for v in product(range(m), repeat=p):
        s = a if sum(v) % m == e else b
        L = []
        for i, t in enumerate(v):
            h = (e - sum(v) + t) % m
            L.append(t * b + (a - b if h < t else 0))
        z.append((tuple(L), s))
    return z


def boxcheck(cubes, widths):
    # Only open cells between consecutive distinct integer face levels need
    # checking; closedness then covers every face. Doubled midpoints avoid floats.
    masks = []
    for i, c in enumerate(widths):
        cuts = sorted({0, c} | {t for L,s in cubes for t in (L[i], L[i]+s) if 0 < t < c})
        ms = []
        for x,y in zip(cuts,cuts[1:]):
            u = x+y
            mask = sum(1 << v for v,(L,s) in enumerate(cubes) if 2*L[i] < u < 2*(L[i]+s))
            assert mask
            ms.append(mask)
        masks.append(set(ms))
    states = {(1 << len(cubes))-1}
    for ms in masks:
        states = {s & m for s in states for m in ms}
        assert 0 not in states


def mixed(p, q, a, b, unit):
    P,Q = cyclic(3,p,a,b,0),cyclic(3,p,a,b,1)
    cubes=[]
    for v in product(range(2),repeat=q):
        for L,s in (P,Q)[sum(v)%2]:
            cubes.append((L+tuple(unit-s if t else 0 for t in v),s))
    boxcheck(cubes,[2*unit]*p+[unit]*q)


def combinatorial_check():
    checks=0
    for m in range(3,10):
        for n in range(1,8):
            for ks in combinations_with_replacement(range(1,m),n):
                for B in range(m):
                    # Small exceptional size: all ambiguous choices allowed in
                    # the interval of upper-response counts [#k>S,#k>=S].
                    assert any(any((B+j-S)%m==0 for j in range(sum(k>S for k in ks),sum(k>=S for k in ks)+1)) for S in range(1,m))
                    # Large exceptional size: S=0 allows any response count.
                    assert any((B+j)%m==0 for j in range(n+1)) or any(S not in ks and (B+sum(k<S for k in ks)-S)%m==0 for S in range(1,m))
                    checks+=2
    return checks


def integral_linear(a,b,lo,hi):
    return a*(hi-lo)+b*(hi*hi-lo*lo)/2


def density_check():
    q1=integral_linear(F(0),F(6),F(0),F(1,5))+integral_linear(F(48,35),-F(6,7),F(1,5),F(1))
    assert q1==F(141,175)
    low=integral_linear(-F(16,35),F(16,7),F(1,5),F(1,2))
    low_used=integral_linear(-F(16,35),F(16,7),F(1,5),F(2,5))
    high=integral_linear(-F(576,35),F(128,7),F(9,10),F(1))
    assert low==F(18,175) and low_used==F(8,175) and high==2*low_used
    assert q1+3*low_used==F(33,35) and low-low_used==F(2,35)


if __name__=='__main__':
    count=0
    for m in range(3,7):
        for p in range(1,5):
            for a,b in product(range(1,5),repeat=2):
                if a>2*b: continue
                C=a+(m-1)*b
                for e in range(m):
                    boxcheck(cyclic(m,p,a,b,e),[C]*p);count+=1
    mix=0
    for unit in range(2,9):
        for a,b in product(range(1,unit+1),repeat=2):
            if a+2*b<2*unit: continue
            for p in range(1,4):
                for q in range(1,4):
                    mixed(p,q,a,b,unit);mix+=1
    print('exact cube arrangements:',count,'mixed:',mix)
    print('exact response patterns:',combinatorial_check())
    density_check();print('rational densities: PASS')
