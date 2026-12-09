#!/usr/bin/env python3
"""Finite diagnostic for the arithmetic exclusions in odd-graph theorem.

This is not the analytic proof. No third-party dependencies.
"""
import math

qs = []
for r in range(2, 80):
    if any(r % d == 0 for d in range(2, math.isqrt(r) + 1)):
        continue
    q, f = r, 1
    while q <= 500:
        qs.append((q, r, f))
        q *= r
        f += 1
count, exceptions = 0, []
for q, r, f in qs:
    for n in range(3, 42, 2):
        T = (q**n - 1) // (q - 1)
        d = math.gcd(n, q - 1)
        for c in range(1, d + 1):
            if d % c:
                continue
            M = T // c
            pairs = [
                (s, i, sign)
                for s in range(f)
                for i in range(n)
                for sign in (-1, 1)
                if (pow(r, s, M) - sign * pow(q, i, M)) % M == 0
                and (s, i, sign) != (0, 0, 1)
            ]
            if pairs:
                exceptions.append((q, n, c, pairs))
            count += 1
assert count == 1069
assert exceptions == [(4, 3, 3, [(1, 2, 1)])]
print("arithmetic witness cases:", count, "exceptions:", exceptions)
