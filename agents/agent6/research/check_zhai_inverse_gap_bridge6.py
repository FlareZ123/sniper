#!/usr/bin/env python3
"""Exhaustive small-modulus check of the inverse-gap/d_n bridge."""
from math import gcd

cases = 0
for m in range(2, 61):
    for p in range(1, m):
        if gcd(p, m) != 1:
            continue
        v = pow(p, -1, m)
        for j in range(1, m):
            B = sorted({(i * v) % m for i in range(j)})
            gaps = [b - a for a, b in zip(B, B[1:] + [B[0] + m])]
            H = max(gaps)
            r = [min(((ell - i) * v) % m for i in range(j)) for ell in range(m)]
            assert max(r) == H - 1, (m, p, j, H, r)
            ell = r.index(H - 1)
            for q in range(1, m + 2):
                n = min(q - 1, H - 2)
                d_n = min((ell - t * p) % m for t in range(n + 1))
                assert d_n >= j, (m, p, j, q, H, n, ell, d_n)
                for d in range(2, min(H, q + 1) + 1):
                    assert d - 2 <= n, (m, p, j, q, H, d, n)
                cases += 1
print(f"PASS: {cases} exhaustive (m,p,j,q) bridge checks through m=60")
