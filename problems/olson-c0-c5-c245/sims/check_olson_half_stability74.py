#!/usr/bin/env python3
"""Finite diagnostics for the analytic half-deficit stability extension.
The universal arithmetic is separately checked by Lean; these are not a proof.
"""
from itertools import combinations


def parameters():
    ncases = 0
    for p in range(5, 1002, 2):
        lam = (p - 3) // 2
        for kap in range(lam + 1):
            k = p - 1 - kap
            N, M = 2*p - 2 - lam, k - 2
            t = max(0, kap + 1 - p//3)
            u = (k - 3*t)//2
            assert t >= 0 and u >= 0 and 3*t+2*u <= k
            assert 3*t+u >= kap+1
            if t:
                assert N >= 3*t and N-M >= 2*t and N-2*M >= t
            assert N-3*t >= 2*u and N-3*t-M >= u
            ncases += 1
    return ncases


def triple_cases():
    ncases = 0
    # Odd cyclic groups, including composite orders. No need for aperiodicity
    # in the three-distinct-class collision argument itself.
    for mod in range(7, 62, 2):
        for a,b,c in combinations(range(1, (mod+1)//2), 3):
            sums = {(i*a+j*b+k*c)%mod for i in (0,1) for j in (0,1) for k in (0,1)}
            assert len(sums) >= 7
            ncases += 1
    return ncases


def cyclic_intervals():
    ncases = 0
    for mod in range(5, 102, 2):
        for k in range(1, mod):
            A = set(range(k))
            for j in range(mod):
                size = len(A | {(a+j)%mod for a in A})
                assert size == k+min(j,mod-j,k,mod-k)
                ncases += 1
    return ncases


if __name__ == '__main__':
    print('packing boundary tuples:', parameters())
    print('odd cyclic distinct antipodal triples:', triple_cases())
    print('cyclic interval union instances:', cyclic_intervals())
