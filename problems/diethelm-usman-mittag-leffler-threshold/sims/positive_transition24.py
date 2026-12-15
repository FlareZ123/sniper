#!/usr/bin/env python3
"""Exact scalar certificate for the uniform positive-root transition theorem.

No numerical Mittag-Leffler evaluation or floating-point arithmetic is used.
The manuscript supplies all analytic implications and the m>=200 tail.
"""
from fractions import Fraction as F
from math import factorial

S = 1 << 24
S2 = S * S


def upper_root(num, den, degree):
    """Return the least positive integer r with (r/S)^degree >= num/den."""
    target = num * pow(S, degree)
    lo = 0
    hi = 1 << ((target.bit_length() + degree - 1) // degree)
    assert den * pow(hi, degree) >= target
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if den * pow(mid, degree) >= target:
            hi = mid
        else:
            lo = mid
    assert den * pow(hi, degree) >= target
    assert den * pow(hi - 1, degree) < target
    return hi


def exp_lower(x, terms=24):
    return sum((x ** j / factorial(j) for j in range(terms + 1)), F(0))


def exp_upper_small(x):
    assert 0 <= x < 1
    # 1/j! <= 1, so exp(x) <= sum x^j.
    return 1 / (1 - x)


def constants():
    # Elementary logarithm/exponential comparisons used in the proof.
    assert exp_lower(F(121, 100)) > F(10, 3)
    assert exp_lower(F(7, 6)) > F(16, 5)
    assert exp_lower(F(81, 50)) > 5
    assert exp_lower(F(7, 4)) > F(11, 2)
    assert exp_lower(F(10, 3)) > 21
    assert exp_lower(F(20)) > 401
    assert exp_lower(F(27, 10), 12) > 0  # positive series; no e bound inferred
    assert exp_lower(F(1), 6) > F(27, 10)
    assert exp_upper_small(F(1, 216)) < F(101, 100)
    assert 2 ** 19 * 10 ** 10 > 37 ** 10
    assert F(79, 50) ** 2 < F(5, 2)
    assert 3 * F(59, 20) * (1 - F(11, 5) / F(79, 20)) > F(77, 20)
    assert 9 * F(27, 10) * (1 - F(11, 4) / F(37, 10)) > F(47, 8)
    assert 1 - F(11, 5) / F(79, 20) ** 2 > F(4, 5)
    assert 1 - F(11, 4) / F(37, 10) ** 2 > F(3, 4)
    assert 200 * F(3, 5) * F(101, 100) / 27 / 5 < 1
    # Uniform factorial-tail estimates: inductive bases and ratios.
    assert 10 ** 201 >= (4 * 200 ** 3) * 9 ** 201
    assert F(201, 200) ** 3 < F(10, 9)
    assert 11 ** 200 >= 401 * 10 ** 200
    assert F(403, 401) < F(11, 10)
    assert F(11, 20) / (F(7, 4) * (F(7, 4) - F(1, 200))) < F(1, 5)
    assert (F(1, 2) + F(2, 200)) ** 2 / F(2, 5) < F(2, 3)
    assert F(201, 100) * F(11, 10) / F(2, 5) < 6
    assert F(207 ** 2, 5 ** 25) + 6 * F(2, 3) ** 49 < F(1, 100)
    assert F(215, 207) ** 2 < 5
    assert F(5, 16) + F(18, 200) + F(1, 100) < F(21, 50)
    assert F(200, 99) * F(21, 50) < 1
    assert F(2, 3) - F(5, 3) * F(1, 3) > 0
    assert F(4, 5) - F(6, 5) * F(21, 50) > 0


def finite(m):
    T = factorial(2 * m)
    u = upper_root(T, m, m + 1)
    v = upper_root(10 * T, 19 * m, m + 1)
    den = T * S2 ** m
    s1 = 0
    sc = 0
    facts = [factorial(2 * j) for j in range(m)]
    for k in range(1, m + 1):
        n = m - k
        f = facts[n] * S2 ** n
        x = upper_root(2 * n + 1, 1, m)
        y = upper_root(2 * n + 3, 1, m)
        s1 += k * f * (u * x) ** k
        sc += (2 * k - 1) * f * (v * y) ** k
    # D sum <1/3, and C sum (including factor 100/99) <1/2.
    assert 3 * s1 < den, m
    assert 200 * sc < 99 * den, m
    return s1, sc, den


if __name__ == '__main__':
    constants()
    count = 0
    worst_d = (0, 1, 0)
    worst_c = (0, 1, 0)
    for m in range(10, 200):
        d, c, den = finite(m)
        count += m
        if d * worst_d[1] > worst_d[0] * den:
            worst_d = (d, den, m)
        if c * worst_c[1] > worst_c[0] * den:
            worst_c = (c, den, m)
    # Report rational outward upper rounding, not float approximations.
    def ceil_milli(n, d):
        return (1000 * n + d - 1) // d
    print('PASS 190 indices,', count, 'coefficient rows;',
          'S1 <=', ceil_milli(worst_d[0], worst_d[1]), '/1000 at', worst_d[2],
          'C <=', ceil_milli(100 * worst_c[0], 99 * worst_c[1]), '/1000 at', worst_c[2])
