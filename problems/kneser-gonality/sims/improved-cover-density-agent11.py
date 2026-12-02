#!/usr/bin/env python3
"""Exact finite replay and rational tail bound for the sharper Kneser cover theorem."""
from fractions import Fraction as F
from math import comb, factorial


def cover_ratio(m, q):
    r = m - 1
    h = q * r
    beta = comb(2 * m, m) // 2
    alpha = comb(h + 2 * r + 1, r)
    total = F(0)
    for a in range(r + 1):
        z = r - a
        f = sum(
            comb(q + 2 * a + 1, a-j) * comb(h + 2 * z + 1, z-j)
            for j in range(min(a, z) + 1)
        )
        if a:
            omitted_left = comb(q + a, a) * comb(h + 2 * z + 1, z)
            total += F((f - omitted_left) * beta, beta - comb(2 * z + 1, z))
        if z:
            omitted_right = comb(q + 2 * a + 1, a) * comb(h + z, z)
            total += F((f - omitted_right) * beta, beta - comb(2 * a + 1, a + 1))
    return total / alpha


def q0(m):
    return {6: 16, 8: 21, 10: 26}.get(m, (5 * m + 1) // 2)


def main():
    finite_count = 0
    maximum = None
    for m in range(2, 80):
        for q in range(q0(m), 3 * m):
            ratio = cover_ratio(m, q)
            assert ratio < 1, (m, q, ratio)
            finite_count += 1
            if maximum is None or ratio > maximum[2]:
                maximum = (m, q, ratio)

    for m, q in ((6, 15), (8, 20), (10, 25)):
        assert cover_ratio(m, q) > 1
    assert finite_count == 1557
    assert maximum[0:2] == (12, 30)

    C = F(34, 25)
    E5 = F(1027, 1000)
    sum_a0_5 = sum(F(1, factorial(a)) for a in range(6))
    sum_left_a1_5 = sum(
        F(a * (a + 1), factorial(a)) * (1 + F(3, 2 * 3**a))
        for a in range(1, 6)
    )
    right_small = E5 * F(1001, 1000) * sum_a0_5 * F(124, 375)
    right_tail = F(3, 2) * (C**6 / factorial(6)) / (1 - C / 7)
    left_small = E5 * sum_left_a1_5 / 200
    left_tail = (
        F(3, 2) * (C**6 * F(6 * 7, factorial(6)))
        / (1 - C * F(8, 42)) / 200
    )
    eta_total = F(3) * F(500, 499) * C * 4 / 200**2
    analytic_total = right_small + right_tail + left_small + left_tail + eta_total

    exp_c_upper = sum(C**n / factorial(n) for n in range(6)) + (
        C**6 / factorial(6)
    ) / (1 - C / 7)
    assert exp_c_upper < 4
    assert F(500, 487) < E5
    assert F(1, 1) / (1 - F(1, 3**74)) < F(1001, 1000)
    assert analytic_total < F(994, 1000)
    assert F(125, 184) < 1
    assert F(19652, 43125) < 1

    print("finite exact cover checks:", finite_count, "PASS")
    print("finite maximum at (m,q) =", maximum[0:2])
    print("finite maximum S/alpha =", maximum[2], "=", float(maximum[2]))
    print("analytic m>=80 bound =", analytic_total, "=", float(analytic_total))
    print("analytic bound < 994/1000: PASS")


if __name__ == "__main__":
    main()
