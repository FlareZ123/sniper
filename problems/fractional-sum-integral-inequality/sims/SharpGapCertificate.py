#!/usr/bin/env python3
"""Exact rational certificate for SharpGap.md; no floating-point arithmetic.

This verifies the finite radical enclosures and numerical constants used in
the handwritten analytic proof. It does not formalize differentiation,
integration, or the reduction to this finite arithmetic certificate.
"""

from fractions import Fraction as Q
from math import isqrt

SCALE = 10**6


def sqrt_bounds(k):
    a = isqrt(k * SCALE * SCALE)
    lower = Q(a, SCALE)
    upper = lower if a * a == k * SCALE * SCALE else Q(a + 1, SCALE)
    assert 0 <= lower <= upper
    assert lower * lower <= k <= upper * upper
    return lower, upper


BOUNDS = [sqrt_bounds(k) for k in range(17)]


def lo(k):
    return BOUNDS[k][0]


def hi(k):
    return BOUNDS[k][1]


def c_upper(m):
    # c_m = 1 / [2 m^(3/2) sqrt(m+1) (sqrt(m)+sqrt(m+1))].
    denominator = 2 * m * lo(m) * lo(m + 1) * (lo(m) + lo(m + 1))
    assert denominator > 0
    return 1 / denominator


def integral_upper(k):
    # I_k = (4/3)[(4k-3)sqrt(k) - (4k-1)sqrt(k-1)].
    value = Q(4, 3) * ((4 * k - 3) * hi(k) - (4 * k - 1) * lo(k - 1))
    assert value > 0
    return value


def endpoint_error_upper(n):
    total = Q(0)
    for m in range(1, n):
        k = n - m
        mean_lower = Q(4, 5) if k == 1 else Q(1, 2)
        total += c_upper(m) * integral_upper(k) * (1 - mean_lower / (m + 1))
    return n * hi(n) * total


def upward_six_decimals(value):
    scaled = (value.numerator * SCALE + value.denominator - 1) // value.denominator
    result = Q(scaled, SCALE)
    assert value <= result
    return f"{scaled // SCALE}.{scaled % SCALE:06d}", result


def main():
    print("All arithmetic below uses exact fractions and integer square roots.")
    print("n  certified upper bound for V_n  required upper bound")
    for n in range(3, 16):
        bound = endpoint_error_upper(n)
        target = Q(11, 50) if n == 3 else Q(17, 100) if n == 4 else Q(7, 50)
        rounded, rounded_q = upward_six_decimals(bound)
        assert bound < target
        assert rounded_q < target
        print(n, rounded, str(target))

    # A_3 = 6 - 2 sqrt(6) > 11/10; A_4 = 8 - 4 sqrt(3) > 107/100.
    assert 6 - 2 * hi(6) > Q(11, 10)
    assert 8 - 4 * hi(3) > Q(107, 100)

    # Infinite sum bound for c_m, using a decreasing-function integral tail.
    c_targets = [Q(649, 20000), Q(129, 10000), Q(33, 5000)]
    for m, target in zip([2, 3, 4], c_targets):
        assert c_upper(m) < target
    tail_upper = Q(13, 300) / lo(5)
    assert tail_upper < Q(97, 5000)
    assert sum(c_targets, Q(0)) + Q(97, 5000) == Q(1427, 20000)
    assert Q(1427, 20000) < Q(1, 14)

    # Four uniform contributions to the endpoint error for every n >= 16.
    pieces = [
        c_upper(1) / 6 * Q(8, 7) * hi(8) / lo(7),
        Q(1, 84) * Q(16, 7) * hi(16) / lo(7),
        Q(64, 675) / lo(15),
        hi(2) / 32,
    ]
    targets = [Q(3, 100), Q(103, 2500), Q(49, 2000), Q(221, 5000)]
    for piece, target in zip(pieces, targets):
        assert piece < target
    assert sum(targets, Q(0)) == Q(1399, 10000) < Q(7, 50)
    print("All n>=16: four contributions <", ", ".join(map(str, targets)))
    print("Their sum is 1399/10000 < 7/50.")

    # arctan(1/2)+arctan(1/3)=pi/4. The four-term integral truncation is lower.
    atan_lower = lambda x: x - x**3 / 3 + x**5 / 5 - x**7 / 7
    pi_lower = 4 * (atan_lower(Q(1, 2)) + atan_lower(Q(1, 3)))
    assert pi_lower > Q(157, 50)
    print("Elementary lower bound for pi:", pi_lower, "> 157/50.")

    # Auxiliary bounds in the alpha reduction.
    assert Q(3, 2)**2 > 2
    assert Q(3, 2) - Q(32, 75) * Q(3, 2) == Q(43, 50)
    assert sum((Q(1), Q(1), Q(1, 2), Q(1, 6))) > Q(5, 2)
    print("PASS: finite bounds, tail constant, global constants, and pi bound.")


if __name__ == "__main__":
    main()
