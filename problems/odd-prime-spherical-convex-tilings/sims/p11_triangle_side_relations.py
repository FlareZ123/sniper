#!/usr/bin/env python3
"""Certified side-length intervals and bounded integer-relation check.

Requires mpmath with interval arithmetic. The interval cosine checks certify
that each spherical side lies strictly between the rational decimal endpoints.
The final 2046 relation checks use exact Fraction arithmetic only.
"""
from fractions import Fraction as F
from itertools import product
import mpmath as mp

mp.mp.dps = 120
mp.iv.dps = 100

TRIANGLES = {
    "A": [(4, 11), (5, 11), (6, 11)],
    "B": [(5, 22), (1, 2), (7, 11)],
    "C": [(3, 11), (5, 11), (7, 11)],
    "D": [(5, 22), (3, 11), (19, 22)],
}

# Decimal endpoints, in radians, in the order of the sides opposite the
# three displayed angles. They are independently checked below.
BOUNDS = {
    "A": [
        ("1.155642869944", "1.155642869945"),
        ("1.478263635640", "1.478263635641"),
        ("1.663329017949", "1.663329017950"),
    ],
    "B": [
        ("0.590198857689", "0.590198857690"),
        ("2.125912740705", "2.125912740706"),
        ("2.257971838456", "2.257971838457"),
    ],
    "C": [
        ("0.847765741265", "0.847765741266"),
        ("1.760636853245", "1.760636853246"),
        ("2.016109626590", "2.016109626591"),
    ],
    "D": [
        ("1.035785785253", "1.035785785254"),
        ("1.690895824941", "1.690895824942"),
        ("2.564352445265", "2.564352445266"),
    ],
}


def certified_cos_side(angles, opposite):
    A, B, C = angles
    if opposite == 0:
        X, Y, Z = A, B, C
    elif opposite == 1:
        X, Y, Z = B, A, C
    else:
        X, Y, Z = C, A, B
    return (mp.iv.cos(X) + mp.iv.cos(Y) * mp.iv.cos(Z)) / (
        mp.iv.sin(Y) * mp.iv.sin(Z)
    )


def verify_side_interval(cos_side, lo_text, hi_text):
    lo = mp.iv.mpf(lo_text)
    hi = mp.iv.mpf(hi_text)
    # cos is strictly decreasing on (0, pi).
    assert mp.iv.cos(lo).a > cos_side.b
    assert mp.iv.cos(hi).b < cos_side.a


def exact_interval_sum(coefficients, bounds):
    low = F(0)
    high = F(0)
    for coefficient, (lo_text, hi_text) in zip(coefficients, bounds):
        lo, hi = F(lo_text), F(hi_text)
        if coefficient >= 0:
            low += coefficient * lo
            high += coefficient * hi
        else:
            low += coefficient * hi
            high += coefficient * lo
    return low, high


def main():
    checked = 0
    for name, angle_fractions in TRIANGLES.items():
        angles = [mp.iv.pi * mp.iv.mpf(a) / b for a, b in angle_fractions]
        for j, (lo_text, hi_text) in enumerate(BOUNDS[name]):
            verify_side_interval(certified_cos_side(angles, j), lo_text, hi_text)

        for coefficients in product(range(-11, 12), repeat=3):
            norm = sum(abs(c) for c in coefficients)
            if norm == 0 or norm > 11:
                continue
            lo, hi = exact_interval_sum(coefficients, BOUNDS[name])
            assert hi < 0 or lo > 0, (name, coefficients, lo, hi)
            checked += 1
        print(name, "side intervals certified; no nonzero relation with L1 <= 11")

    assert checked == 4 * 2046
    print("exact rational interval checks:", checked)


if __name__ == "__main__":
    main()
