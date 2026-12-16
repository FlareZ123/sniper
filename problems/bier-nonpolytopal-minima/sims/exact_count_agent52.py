#!/usr/bin/env python3
"""Exact integer checks for Agent52's principal-minor counting bounds."""
from math import comb

m = 13
N6 = comb(m, 6)
k0 = m * (m-1)
assert N6 == 1716 and k0 == 156
assert 12 * 6 * N6 == 792 * k0
assert 2 * 792**k0 < 2**1561 < 2**N6

k = (m-1)**2
r = 5
def B(N):
    return 2**(m+1) * (2*r)**k * sum(2**j * comb(N,j) for j in range(k+1))
assert k == 144 and comb(m,r) == 1287
N = 1282
assert B(N) < 2**N
assert B(N).bit_length() == 1282
assert B(N-1) >= 2**(N-1)
assert 25 * B(comb(m,r)) < 2**comb(m,r)
assert m + N - 2 == 1293 and 2*(m+N) == 2590
print("PASS: rank-six existential 11 / 26; rank-five explicit 1293 / 2590")
print("N=1282 exact upper bound bit length:", B(N).bit_length())
