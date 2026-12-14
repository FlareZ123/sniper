"""Exact rational certificate for the axial radius-ratio 54 theorem.

Uses only Python's standard library. All calculations use fractions.Fraction;
there is no floating-point arithmetic and no sampling of the interval.
"""

from fractions import Fraction as Q
from math import comb


def add(p, q):
    n = max(len(p), len(q))
    return [
        (p[i] if i < len(p) else Q(0))
        + (q[i] if i < len(q) else Q(0))
        for i in range(n)
    ]


def scale(p, c):
    return [c * x for x in p]


def mul(p, q):
    r = [Q(0)] * (len(p) + len(q) - 1)
    for i, x in enumerate(p):
        for j, y in enumerate(q):
            r[i + j] += x * y
    return r


def power(p, n):
    r = [Q(1)]
    for _ in range(n):
        r = mul(r, p)
    return r


tau = Q(1, 54)
cubic = (13 * tau**2 + 13 * tau + 2) / (96 * (1 + tau)**2)
quadratic = (8 * tau - 1) / 32
linear = tau * (2 * tau + 1) / 8
constant = tau**2 / 6
base = [constant, linear, quadratic, cubic]
plus = [Q(1), Q(1)]
minus = [Q(1), Q(-1)]
bound = mul(base, power(plus, 7))
for k in range(4):
    term = mul(power(minus, 2 * k + 1), power(plus, 6 - 2 * k))
    term = [Q(0), Q(0), Q(0)] + term
    bound = add(bound, scale(term, Q(1, 16 * (2 * k + 1))))

denominator = 1_481_911_200
polynomial = scale(bound, Q(denominator))
expected = list(reversed([
    -121838499, -151362918, -608327454, 365883910, -136090640,
    484505826, -121311358, -9816094, -12768525, 4150300, 84700,
]))
assert polynomial == expected


def bernstein_coefficients(p, a, b):
    n = len(p) - 1
    width = b - a
    ordinary = [
        sum(
            (p[k] * comb(k, j) * a**(k - j) * width**j
             for k in range(j, n + 1)),
            Q(0),
        )
        for j in range(n + 1)
    ]
    return [
        sum(
            (ordinary[k] * Q(comb(j, k), comb(n, k))
             for k in range(j + 1)),
            Q(0),
        )
        for j in range(n + 1)
    ]


intervals = [
    (Q(0), Q(1, 4), Q(84700)),
    (Q(1, 4), Q(2, 5), Q(22033107283, 1280000)),
    (Q(2, 5), Q(4, 5), Q(5081091411344, 9765625)),
]
for a, b, expected_minimum in intervals:
    coefficients = bernstein_coefficients(polynomial, a, b)
    assert min(coefficients) == expected_minimum
    assert all(x > 0 for x in coefficients)
    print(f"[{a}, {b}]: all 11 Bernstein coefficients positive; "
          f"minimum = {min(coefficients)}")

print("Certified P(m) > 0 on [0, 4/5] by exact rational arithmetic.")
