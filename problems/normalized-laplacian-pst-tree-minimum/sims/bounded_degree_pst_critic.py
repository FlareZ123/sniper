#!/usr/bin/env python3
"""Exact necessary spectral data for normalized-Laplacian PST.
No graph enumeration, floating point, or third-party dependencies.
"""
from fractions import Fraction as Q
from itertools import combinations, combinations_with_replacement, product
from math import gcd, lcm, prod


def check(D, max_s=None, ordered=True):
    L = lcm(*range(1, D + 1))
    while L % 2 == 0:
        L //= 2
    roots = sorted(((u,v) for v in range(3,L+1,2) if L % v == 0
                    for u in range(1,v,2) if gcd(u,v) == 1), key=lambda r: Q(*r))
    if D == 6:
        assert roots == [(1,15),(1,5),(1,3),(7,15),(3,5),(11,15),(13,15)]
    print(f'D={D}: odd denominator bound={L}, proper fractions={len(roots)}')
    for s in range(1, min(len(roots), max_s or len(roots)) + 1):
        raw = trace = survived = 0
        for S in combinations(roots, s):
            V = prod(v*v for u,v in S)
            U = prod(u*u for u,v in S)
            gap = prod(v*v-u*u for u,v in S)
            for d in range(3, D + 1):
                k = d - 2
                cap = 2 + k*sum((D-1)**j for j in range(2*s))
                for C in range(2, cap//gap + 1, 2):
                    if C*V % d:
                        continue
                    T = C*V//d
                    B = C*U//2
                    m = C*gap
                    degrees = [t for t in range(2,D+1) if T % t == 0]
                    tuples = product(degrees, repeat=k) if ordered else combinations_with_replacement(degrees,k)
                    for ts in tuples:
                        cap2 = 2 + sum(1+(t-1)*sum((D-1)**j for j in range(2*s-1)) for t in ts)
                        if m > cap2:
                            continue
                        raw += 1
                        a = Q(2*T + sum(T//t for t in ts) - C*(V+sum(u*u*(V//(v*v)) for u,v in S)), d)
                        if a.denominator != 1:
                            continue
                        a = int(a)
                        trace += 1
                        if s == 1:
                            if a != -B or T-B != 1:
                                continue
                            coeff = [-B,T]
                        elif s == 2:
                            if T+a+B != 1:
                                continue
                            coeff = [B,a,T]
                        elif s == 3:
                            coeff = [-B,1+B-T-a,a,T]
                        else:
                            raise AssertionError(('unexpected higher-pole candidate', S,d,C,ts))
                        if not all((-1)**(s-j)*sum(c*u**(2*i)*v**(2*(s-i)) for i,c in enumerate(coeff)) > 0
                                   for j,(u,v) in enumerate(S)):
                            continue
                        survived += 1
                        print('SURVIVOR',S,d,C,ts,coeff)
        print(f's={s}: growth/leading={raw}, integral trace={trace}, alternating={survived}')
        assert survived == 0
        if s >= 4:
            assert raw == 0


if __name__ == '__main__':
    check(6)
    check(8, max_s=2, ordered=False)
    print('PASS: degree <=6 impossible; degree <=8 impossible for s<=2')
