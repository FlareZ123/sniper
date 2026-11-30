#!/usr/bin/env python3
"""Certified 30-decimal interval replay for Agent 7's 2x2 shortcut counterexample."""
from decimal import Decimal, getcontext
from fractions import Fraction as Q
from math import isqrt

getcontext().prec = 55
SCALE = 10**30


def sqrt_point(x: Q):
    assert x >= 0
    m = (x.numerator * SCALE * SCALE) // x.denominator
    a = isqrt(m)
    return Q(a, SCALE), Q(a + 1, SCALE)


def sqrt_interval(x):
    assert x[0] >= 0
    return sqrt_point(x[0])[0], sqrt_point(x[1])[1]


def add(a, b):
    return a[0] + b[0], a[1] + b[1]


def sub(a, b):
    return a[0] - b[1], a[1] - b[0]


def mul(a, b):
    p = (a[0] * b[0], a[0] * b[1], a[1] * b[0], a[1] * b[1])
    return min(p), max(p)


def div(a, b):
    assert b[0] > 0
    return mul(a, (1 / b[1], 1 / b[0]))


def scale(a, q):
    return mul(a, (Q(q), Q(q)))


def square(a):
    if a[0] >= 0:
        return a[0] ** 2, a[1] ** 2
    if a[1] <= 0:
        return a[1] ** 2, a[0] ** 2
    return Q(0), max(a[0] ** 2, a[1] ** 2)


def decimal_interval(a):
    return tuple(str(Decimal(x.numerator) / Decimal(x.denominator)) for x in a)


def main():
    one = (Q(1), Q(1))
    rt2 = sqrt_point(Q(2))
    rt3 = sqrt_point(Q(3))
    rt21 = sqrt_point(Q(21))
    rt22 = sqrt_point(Q(22))
    rt102 = sqrt_point(Q(102))
    c = sub(rt2, one)
    D = sqrt_interval(add((Q(103, 9), Q(103, 9)), scale(rt2, 2)))

    numerator = sub(add(scale(rt102, 27), rt22), (Q(244), Q(244)))
    q = div(numerator, scale(mul(c, rt21), 12))

    A = sub(div(add((Q(34, 3), Q(34, 3)), rt2), D), (Q(3), Q(3)))
    B = sub(div(add((Q(22, 9), Q(22, 9)), rt2), D), (Q(1, 3), Q(1, 3)))
    L2 = div(add(scale(square(A), Q(9, 4)), scale(square(B), Q(1, 12))), square(c))
    L = sqrt_interval(L2)

    F11 = div(sub(div(add((Q(45, 4), Q(45, 4)), rt2), D), (Q(3), Q(3))), c)
    F12 = div(scale(div(rt3, D), Q(-1, 4)), c)
    F22 = div(sub(div(add((Q(7, 36), Q(7, 36)), rt2), D), (Q(1, 3), Q(1, 3))), c)
    tr_f2 = add(add(square(F11), scale(square(F12), 2)), square(F22))
    q_minus_L = sub(q, L)
    target_slack = sub(sub(scale(L, 2), tr_f2), q)

    assert q_minus_L[0] > 0
    assert target_slack[0] > 0
    for name, value in (
        ("q", q),
        ("L", L),
        ("q-L", q_minus_L),
        ("tr(F^2)", tr_f2),
        ("2L-tr(F^2)-q", target_slack),
    ):
        print(name, decimal_interval(value))


if __name__ == "__main__":
    main()
