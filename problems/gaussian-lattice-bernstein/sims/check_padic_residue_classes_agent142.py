#!/usr/bin/env python3
"""Exact Fraction regression for Agent142's p-adic residue-class theorem.

Tests degrees 2..6, reduced nonzero rational leading coefficients u/v for
v=1..150, random rational lower coefficients, and integer arguments -40..40.
This validates finite instances, not the general nonarchimedean proof.
"""
from fractions import Fraction
from math import gcd
from random import Random

rng = Random(142)


def p_adic_mesh(v: int, degree: int):
    remainder, p, modulus, omega = v, 2, 1, 0
    while p * p <= remainder:
        if remainder % p == 0:
            e = 0
            while remainder % p == 0:
                remainder //= p
                e += 1
            modulus *= p ** ((e + degree - 1) // degree)
            omega += 1
        p += 1
    if remainder > 1:
        modulus *= remainder
        omega += 1
    return modulus, omega


trials, sample_values = 0, 0
for degree in range(2, 7):
    for denominator in range(1, 151):
        modulus, prime_count = p_adic_mesh(denominator, degree)
        for _ in range(8):
            numerator = rng.choice(
                [z for z in range(-9, 10) if z and gcd(z, denominator) == 1]
            )
            coefficients = [
                Fraction(rng.randint(-6, 6), rng.randint(1, 12))
                for _ in range(degree)
            ]
            coefficients.append(Fraction(numerator, denominator))
            occupied_classes = set()
            for b in range(-40, 41):
                value = sum(
                    (coefficient * Fraction(b) ** i
                     for i, coefficient in enumerate(coefficients)),
                    Fraction(0),
                )
                if value.denominator == 1:
                    occupied_classes.add(b % modulus)
                    sample_values += 1
            assert len(occupied_classes) <= degree ** prime_count, (
                degree, denominator, numerator, modulus,
                prime_count, coefficients, occupied_classes,
            )
            trials += 1

assert trials == 6000
print(f"PASS: {trials} exact rational polynomial trials; "
      f"{sample_values} integral sample values")
