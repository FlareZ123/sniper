#!/usr/bin/env python3
"""Finite half-private exceptions for the ternary unequal six-block theorem.

Uses all period-box counts, not the irreducible staircase. Exhaustively
checks the finite (P,g) exceptions to the analytic grid bound. Python 3.
"""
from itertools import product
from math import gcd, lcm

EXCEPTIONS = [(7, g) for g in range(2, 6)] + [(8, 2), (9, 2)]


def check(P, g):
    Lu, Lv = P*g, 6*g
    d = lcm(Lu, Lv)
    hu, hv = d//Lu, d//Lv
    k = Lu+5
    ideals = endpoints = residuals = actual_socles = 0
    for a in range(1, Lu):
        if gcd(a, Lu) != 1:
            continue
        u = (a*hu, (Lu-a)*hu, 0)
        for b in range(1, Lv//2):
            v = (b*hv, (Lv//2-b)*hv, d//2)
            if gcd(gcd(b, Lv//2-b), Lv//2) != 1:
                continue
            if lcm(2, hu//gcd(hu, v[0])) != 6:
                continue
            phases = [j for j in range(1, g) if (6*v[0]-P*j*u[0]) % d == 0]
            assert len(phases) == 1 and gcd(phases[0], g) == 1
            lam = phases[0]
            ideals += 1
            S, T, s, t = Lu-3, 9, Lu-P*lam-1, 5
            assert s >= 0 and S-s == P*lam-2
            def z(sh, th):
                return tuple(sh*ui+th*vi for ui, vi in zip(u, v))
            zl, zw = z(s, T), z(S, t)
            for l, w in [(0, 1), (1, 0)]:
                r = [0, 0, d-1]
                r[l], r[w] = (zl[l]-1) % d, (zw[w]-1) % d
                def caps(zz):
                    return tuple((zi-ri+d-1)//d for zi, ri in zip(zz, r))
                cl, cw = caps(zl), caps(zw)
                gamma = s+T-sum(cl)
                if gamma < 0 or S+t-sum(cw) != gamma:
                    continue
                q = tuple(max(cl[i]-(i==l), cw[i]-(i==w)) for i in range(3))
                if min(q) < 0 or sum(q)+gamma+1 != k:
                    continue
                endpoints += 1
                def corrected(zz, j):
                    return all(ci-(i==j) <= q[i] for i, ci in enumerate(caps(zz)))
                if corrected(z(S+2,t-2), l) or corrected(z(s-2,T+2), w):
                    continue
                residuals += 1
                exponent = tuple(d*qi+ri for qi, ri in zip(q, r))
                # Subtracting a period replaces those mixed factors by pure
                # factors without changing total length. The box is exact.
                all_counts = [(sh+th, z(sh,th)) for sh,th in product(range(Lu), range(Lv))]
                def capacity(exps):
                    best = 0
                    for n, zz in all_counts:
                        if all(ai >= zi for ai,zi in zip(exps,zz)):
                            best = max(best, n+sum((ai-zi)//d for ai,zi in zip(exps,zz)))
                    return best
                if capacity(exponent) != k-1:
                    continue
                if all(capacity(tuple(ai+(i==j) for i,ai in enumerate(exponent))) == k for j in range(3)):
                    actual_socles += 1
    assert actual_socles == 0, (P,g,actual_socles)
    return ideals, endpoints, residuals, actual_socles

if __name__ == '__main__':
    print('P g | ordered ideals, endpoint pairs, residuals, socles')
    for P,g in EXCEPTIONS:
        print(P,g,check(P,g))
