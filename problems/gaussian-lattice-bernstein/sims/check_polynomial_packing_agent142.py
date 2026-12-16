#!/usr/bin/env python3
"""Exact finite regression for Agent142's integer-polynomial lattice packing divisor.

All divisions are Fraction-exact; this tests 369000 finite cases and does not
replace the all-degree prime-adic proof in im-results/parabolic-lattice-packing-agent142.md.
Python >=3.9, no third-party dependencies.
"""
from fractions import Fraction
from math import gcd
from random import Random

rng = Random(142)
checks = 0

def required_stride(D: int, degree: int) -> int:
    result, remainder, p = 1, D, 2
    while p * p <= remainder:
        if remainder % p == 0:
            e = 0
            while remainder % p == 0:
                remainder //= p
                e += 1
            result *= p ** ((e * (degree - 1) + degree - 1) // degree)
        p += 1
    if remainder > 1:
        result *= remainder ** ((degree - 1 + degree - 1) // degree)
    return result

for degree in range(2, 7):
    for D in range(1, 151):
        S = required_stride(D, degree)
        for _ in range(12):
            coeff = [rng.randint(-5, 5) for _ in range(degree)]
            coeff.append(rng.choice([-5, -4, -3, -2, -1, 1, 2, 3, 4, 5]))
            leading = coeff[-1]
            required_divisor = S // gcd(S, abs(leading))
            for b in range(-20, 21):
                value = Fraction(D) * sum(
                    Fraction(c) * Fraction(b, D) ** j
                    for j, c in enumerate(coeff)
                )
                if value.denominator == 1:
                    assert b % required_divisor == 0, (degree, D, coeff, b)
                checks += 1
assert checks == 369000
print(f"PASS: {checks} exact polynomial lattice cases")
