#!/usr/bin/env python3
"""Exact arithmetic for the saturated-complement prime obstruction."""
from math import comb, gcd, isqrt

CASES = ((375, 7, 373), (441, 16, 439))

def prime(p):
    return p >= 2 and all(p % d for d in range(2, isqrt(p) + 1))

def coefficient(r, j, k, p):
    return sum((-1)**i * comb(j, i) * pow(r-i, k-1, p)
               for i in range(j+1)) % p

for m, r, p in CASES:
    q, d = divmod(m, r+1)
    j = m-p
    N = comb(m, r)
    assert r >= 3 and q >= 2 and d == r
    assert gcd(q, N) == 1
    assert prime(p) and 1 <= j < r and p > max(r, m//2)
    assert j+2*r-2 < p-1
    assert N % p == 0 and N % (p*p) != 0
    vals = [coefficient(r,j,k,p) for k in range(j+1,j+2*r-1)]
    assert all(vals)
    print(f'm={m}, r={r}, q={q}, p={p}, j={j}, k={j+1}..{j+2*r-2}')
    print('lambda:', *vals)
    print('N/p mod p:', (N//p)%p)
print('PASS: both saturated matching prime obstructions')
