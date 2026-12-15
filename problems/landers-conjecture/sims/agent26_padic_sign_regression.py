#!/usr/bin/env python3
"""Exhaustive bounded regression for the elementary p-adic valuation step.

This is finite corroboration, not a proof of the algebraic-number-theory theorem.
"""
from math import gcd


def primes_upto(limit):
    return [p for p in range(2, limit + 1)
            if all(p % d for d in range(2, int(p**0.5) + 1))]


def vp(n, p):
    if n == 0:
        return 10**9
    e = 0
    while n % p == 0:
        n //= p
        e += 1
    return e


def inv_mod(a, m):
    return pow(a, -1, m)


cases = 0
for p in primes_upto(13):
    for e in range(2, 7):
        pe = p**e
        for a in range(1, e):
            for k in range(1, 200):
                residue = (k * k) % pe
                for multiplier in range(0, 4):
                    n = residue + multiplier * pe
                    if n == 0 or vp(n, p) != a:
                        continue
                    assert (k * k - n) % pe == 0
                    assert a % 2 == 0, (p, e, a, k, n)
                    b = a // 2
                    assert vp(k, p) == b, (p, e, a, k, n)
                    modulus = p ** (e - a)
                    k0 = k // (p**b)
                    n0 = n // (p**a)
                    assert gcd(k0, p) == 1 and gcd(n0, p) == 1
                    assert (n0 * inv_mod(k0 * k0, modulus)) % modulus == 1
                    cases += 1

print(f"p-adic congruence regression passed: {cases} cases")
