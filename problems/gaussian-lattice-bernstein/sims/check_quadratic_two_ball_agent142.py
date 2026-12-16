#!/usr/bin/env python3
"""Exact rational regression of the Agent142 two-ball quadratic packing lemma.

For 2,000 rational quadratics (leading reduced denominator v=1..500), lists
all integer-value arguments in [-200,200], reconstructs the local p-adic
cover from one base root, checks all class inclusions, and checks the
universal quadratic bound without floating-point arithmetic.
This is a finite regression, not a proof of the all-v nonarchimedean theorem.
"""
from fractions import Fraction
from math import gcd
from random import Random

rng = Random(142)


def prime_powers(n):
    p, result = 2, []
    while p * p <= n:
        if n % p == 0:
            e = 0
            while n % p == 0:
                n //= p
                e += 1
            result.append((p, e))
        p += 1
    if n > 1:
        result.append((n, 1))
    return result


def int_valuation(n, p):
    if n == 0:
        return 10 ** 9  # sentinel used only for the zero rational
    e = 0
    while n % p == 0:
        n //= p
        e += 1
    return e


def fraction_valuation(x, p):
    return int_valuation(x.numerator, p) - int_valuation(x.denominator, p)


trials, root_observations = 0, 0
for denominator in range(1, 501):
    for _ in range(4):
        numerator = rng.choice(
            [z for z in range(-9, 10)
             if z and gcd(z, denominator) == 1]
        )
        t = rng.randint(-30, 30)
        A = Fraction(numerator, denominator)
        B = -A * t + Fraction(
            rng.choice([0, 0, 0, 0, 1, -1]),
            rng.randint(1, 15),
        )
        roots = [
            b for b in range(-200, 201)
            if (A * b * b + B * b).denominator == 1
        ]
        assert roots  # b=0 is always an integral-value point
        base = roots[0]
        theta = -2 * base - B / A

        modulus, covered_classes = 1, 1
        for p, e in prime_powers(denominator):
            h = (e + 1) // 2
            r = fraction_valuation(theta, p)
            if r < 0:
                k, centers = e, {0}
            elif r >= h:
                k, centers = h, {0}
            else:
                k = e - r
                pk = p ** k
                theta_mod = (
                    theta.numerator * pow(theta.denominator, -1, pk)
                ) % pk
                centers = {0, theta_mod}
            pk = p ** k
            assert 1 <= k <= e
            assert all((b - base) % pk in centers for b in roots)
            modulus *= pk
            covered_classes *= len(centers)

        # Exact square comparison: (#classes/modulus) < 2/sqrt(v).
        assert covered_classes ** 2 * denominator < 4 * modulus ** 2
        # Exact square comparison: #roots <= 2*(K/sqrt(v)+sqrt(v)).
        span = 400
        assert len(roots) ** 2 * denominator <= 4 * (
            span + denominator
        ) ** 2
        trials += 1
        root_observations += len(roots)

assert trials == 2000
print(f"PASS: {trials} exact quadratic configurations, "
      f"{root_observations} integral sample observations")
