#!/usr/bin/env python3
"""Exact replay of critical constants and consecutive-divisor rounding.
The prime-group feasibility method is Agent15's; new rounding and tail
bound are Agent22's. Run with Python 3, no dependencies.
"""
from fractions import Fraction as F
from heapq import heappush, heappop
from math import isqrt, lcm, prod


def prime(p):
    return p >= 2 and all(p % j for j in range(2, isqrt(p)+1))


def critical(n, expected):
    L = lcm(*range(1, n+1))
    groups = []
    for p in range(n, isqrt(n), -1):
        if not prime(p):
            continue
        d = lcm(*range(1, n//p+1))
        if d > n:
            continue
        c = L//(p*d)
        ds = [None]*p
        ds[0] = 0
        heap = [(0, 0)]
        while heap:
            h, a = heappop(heap)
            if ds[a] != h:
                continue
            for j in range(1, n//p+1):
                w = d//j
                b, H = (a+w)%p, h+w
                if ds[b] is None or H < ds[b]:
                    ds[b] = H
                    heappush(heap, (H, b))
        assert all(x is not None for x in ds)
        inv = pow(c, -1, p)
        groups.append((p, tuple(ds[(-r*inv)%p]*c for r in range(p))))
    P = prod(p for p, _ in groups)
    D = L//P
    bits, mask = 1, (1 << D)-1
    for x in range(2, n+1):
        if any(x%p == 0 for p, _ in groups):
            continue
        assert D % x == 0
        w = D//x
        while w < D:
            bits = (bits | (bits << w)) & mask
            w *= 2
    raw = bits.to_bytes((D+7)//8, 'little')
    for r in range(1, expected+1):
        T = L-r
        for p, ds in groups:
            T -= ds[r%p]
            if T < 0:
                break
        if T < 0:
            continue
        q, rem = divmod(T, P)
        assert rem == 0
        if (raw[q>>3] >> (q&7)) & 1:
            assert r == expected, (n, r, expected)
            return F(L, r)
    raise AssertionError((n, expected))


# b=39,...,61; exact positive deficits before reduction, at n=b-1.
EXPECTED = [12052, 3178, 3178, 8375, 8375, 19836, 19836, 19836,
            19836, 760240, 107010, 749070, 749070, 57362, 57362,
            3040186, 3040186, 3040186, 3040186, 567471, 102641,
            1016056, 1016056]
C = {}
for b, d in enumerate(EXPECTED, 39):
    C[b] = critical(b-1, d)
    print(b, C[b], flush=True)
assert {b for b in C if C[b].denominator != 1} == {39,40,41,42,43,58,60,61}
assert C[40] == C[41] and C[42] == C[43]
assert C[59]/61 > 10**16
assert C[61]/900 > 10**16
assert F((900-24)**9, 40320*2**8*900) > 10**16

# All nonintegral right endpoints that can be critical below 10**16.
count = 0
for b, v in [(39,122265), (41,122265), (43,589744), (58,5319601)]:
    D, r = C[b].numerator, C[b].denominator
    assert C[b+1] > C[b]
    assert D % (v*(v-1)) == 0 and v > b*r
    g = b*D//v
    for s in range(b*r):
        t = b*r*(v+1)+s
        m, z = divmod(v*t, b*r)
        X = g*m
        Y = v*X//(v-1)
        assert (v-1)*Y == v*X and X%b == Y%b == 0 and 0 <= z < b*r < t
        assert F(t-z, X)+F(z, Y) == F(r,D)
        assert t*C[b]-g < X <= t*C[b] and g < C[b]
        count += 1
    print('rounding pass', b, b*r, 'residues', flush=True)
print('PASS: 23 exact critical constants,', count, 'rounding residues, tail inequalities')
