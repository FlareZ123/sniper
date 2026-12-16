#!/usr/bin/env python3
"""Exact integer checks for the m=2 maximum-rule Pell family.

This script checks Vieta coefficient identities for the first Pell solutions.
The accompanying manuscript contains the general symbolic proof.
"""
from math import isqrt


def quotient_coefficients(a: int, b: int, c: int) -> tuple[int, int, int, int]:
    # Characteristic polynomial x^3 + A*x^2 + B*x + C of B_{a,b,c}.
    return (1, -(a + c - 2), 1 - a - c - b * c, b * c * (a - 1))


def root_coefficients(p: int, q: int, r: int) -> tuple[int, int, int, int]:
    # Coefficients of (x-p)(x-q)(x+r), whose roots are p, q, -r.
    return (1, -(p + q - r), p * q - r * (p + q), p * q * r)


X, Y = 2, 1
for k in range(1, 9):
    if k >= 2:
        assert X * X - 3 * Y * Y == 1
        a = X - 1
        numerator = X + 1 + Y * Y
        assert numerator % 2 == 0
        b = numerator // 2
        c = 2
        p, q, r = Y - 1, X + 1, Y + 1
        assert quotient_coefficients(a, b, c) == root_coefficients(p, q, r)
        print(f"k={k}: (s1,t1,s2)=({a},{b},{c}); quotient roots=({p},{q},-{r})")
    X, Y = 2 * X + 3 * Y, X + 2 * Y

# Audit the survey's printed example under its stated run-length convention.
a, b, c = 7, 5, 6
_, A, B, C = quotient_coefficients(a, b, c)
discriminant = A*A*B*B - 4*B**3 - 4*A**3*C - 27*C*C + 18*A*B*C
floor_root = isqrt(discriminant)
assert discriminant == 2_090_196
assert floor_root == 1445 and floor_root * floor_root != discriminant
assert (floor_root + 1) ** 2 == 2_090_916

# Nearby valid triple.
assert quotient_coefficients(8, 5, 6) == root_coefficients(3, 14, 5)
print("Source audit: (7,5,6) has nonsquare discriminant; (8,5,6) splits.")
