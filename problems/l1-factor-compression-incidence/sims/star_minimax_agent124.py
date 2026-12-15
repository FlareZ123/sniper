#!/usr/bin/env python3
"""Exact rational regression for the two-class star-minimax reduction.

This certifies the reparameterization identities and isolates the unique
crossing in the two-class family. It does NOT prove the unrestricted global
minimax conjecture: non-two-class profiles remain the main obligation.
"""
from fractions import Fraction as Q
from math import isqrt
from random import Random


def sqrt_interval(q: Q, scale: int = 10**30) -> tuple[Q, Q]:
    assert q >= 0
    k = isqrt((q.numerator * scale * scale) // q.denominator)
    lo = Q(k, scale)
    if lo * lo == q:
        return lo, lo
    return lo, Q(k + 1, scale)


def add(a, b):
    return a[0] + b[0], a[1] + b[1]


def mul(a, b):
    vals = (a[0] * b[0], a[0] * b[1], a[1] * b[0], a[1] * b[1])
    return min(vals), max(vals)


def scale_interval(c: Q, a):
    return (c * a[0], c * a[1]) if c >= 0 else (c * a[1], c * a[0])


def crossing_value(m: int, x: Q):
    """Certified interval for H_m(x), with a unique zero analytically."""
    rt2 = sqrt_interval(Q(2))
    rtm = sqrt_interval(Q(m))
    rtmp = sqrt_interval(Q(m + 1))
    delta = (rtmp[0] - rtm[1], rtmp[1] - rtm[0])
    k = Q(m) * x * x + m + 1
    root_k = sqrt_interval(k)
    first = mul(rt2, (Q(m - 1) * x - m, Q(m - 1) * x - m))
    second = mul(delta, root_k)
    return add(first, second)


def value_interval(m: int, x: Q):
    """Certified interval for the common two-class objective at a crossing."""
    rt2 = sqrt_interval(Q(2))
    k = Q(m) * x * x + m + 1
    cross = sqrt_interval(Q(m + 1) * k)
    numerator = add(scale_interval(Q(m - 1) * x, rt2), cross)
    denominator = Q(m) * x + m + 1
    return numerator[0] / denominator, numerator[1] / denominator


def isolate_crossing(m: int, bits: int = 72):
    # a_m = m*x_m^2/(m+1), matching Agent 29's diagonal ratio bracket.
    lo = sqrt_interval(Q(m + 1, m))[0]
    hi = Q(m + 1, m)
    assert crossing_value(m, lo)[1] < 0
    assert crossing_value(m, hi)[0] > 0
    for _ in range(bits):
        mid = (lo + hi) / 2
        h = crossing_value(m, mid)
        if h[1] < 0:
            lo = mid
        elif h[0] > 0:
            hi = mid
        else:
            raise AssertionError(("increase sqrt precision", m, mid, h))
    assert crossing_value(m, lo)[1] < 0
    assert crossing_value(m, hi)[0] > 0
    return lo, hi


def check_reparameterization():
    rng = Random(124110)
    for r in (5, 7, 9, 11):
        m = (r - 1) // 2
        for _ in range(250):
            p = [Q(rng.randint(1, 13), rng.randint(2, 17)) for _ in range(r)]
            total = sum(p)
            p = [v / total for v in p]
            z = [Q(rng.randint(1, 17), rng.randint(1, 11)) for _ in range(r)]
            left = sum(p[i] * z[i] for i in range(m))
            right = sum(p[i] * z[i] for i in range(m, r))
            z[m:] = [v * left / right for v in z[m:]]
            t = [p[i] * z[i] for i in range(r)]
            assert sum(t[:m]) == sum(t[m:])
            for j in range(r):
                for i in range(r):
                    if i == j:
                        continue
                    original = p[i] * (p[i] + p[j] * z[i] / z[j])
                    transformed = p[i] ** 2 + p[j] ** 2 * t[i] / t[j]
                    assert original == transformed


def check_two_class_formula():
    rng = Random(124111)
    for m in range(2, 20):
        for _ in range(50):
            x = Q(rng.randint(1, 30), rng.randint(1, 20))
            den = m * x + m + 1
            a, b = x / den, Q(1) / den
            z_l, z_r = Q(1), Q(m) * x / (m + 1)
            assert m * a * z_l == (m + 1) * b * z_r
            same_l = a * (a + a * z_l / z_l)
            cross_l = b * (b + a * z_r / z_l)
            same_r = b * (b + b * z_r / z_r)
            cross_r = a * (a + b * z_l / z_r)
            assert same_l == 2 * a * a
            assert cross_l == b * b + a * a * Q(m, m + 1)
            assert same_r == 2 * b * b
            assert cross_r == a * a + b * b * Q(m + 1, m)


def check_crossing_table():
    rows = []
    for m in range(2, 101):
        lo, hi = isolate_crossing(m)
        assert sqrt_interval(Q(m + 1, m))[0] < lo < hi < Q(m + 1, m)
        val = value_interval(m, (lo + hi) / 2)
        assert val[0] > 1
        rows.append((m, lo, hi, val))
    for m, lo, hi, val in rows[:5] + rows[-3:]:
        print(f"m={m:3d} x* in [{float(lo):.12f},{float(hi):.12f}] "
              f"L_m in [{float(val[0]):.12f},{float(val[1]):.12f}]")


if __name__ == "__main__":
    check_reparameterization()
    check_two_class_formula()
    check_crossing_table()
    print("PASS: exact reparameterization, side balance, two-class formulas, and 99 root isolations")
