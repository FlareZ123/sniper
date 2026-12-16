#!/usr/bin/env python3
"""Exact rational regression for the one-dimensional visibility identity.

Finite corroboration only: this checks rational piecewise-linear paths, not
the universal compactness/density argument recorded in the review.
"""
from fractions import Fraction as Q


def value(knots, vals, x):
    for i, (a, b) in enumerate(zip(knots, knots[1:])):
        if a <= x <= b:
            return vals[i] + (vals[i + 1] - vals[i]) * (x - a) / (b - a)
    raise AssertionError(f"x={x} outside path domain")


def future_root(knots, vals, t):
    target = value(knots, vals, t)
    T = knots[-1]
    for i, (a, b) in enumerate(zip(knots, knots[1:])):
        lo, hi = max(a, t), min(b, T)
        if lo >= hi:
            continue
        va, vb = vals[i], vals[i + 1]
        if va == vb:
            if va == target:
                return (lo + hi) / 2
        else:
            x = a + (target - va) * (b - a) / (vb - va)
            if t < x < T and lo <= x <= hi:
                return x
    return None


def compact_min_abs(knots, vals, t, k):
    T = knots[-1]
    lo, hi = t + Q(1, k), T - Q(1, k)
    if lo > hi:
        return None
    target = value(knots, vals, t)
    points = [lo, hi] + [x for x in knots if lo <= x <= hi]
    vals_abs = [abs(value(knots, vals, x) - target) for x in points]
    for i, (a, b) in enumerate(zip(knots, knots[1:])):
        left, right = max(a, lo), min(b, hi)
        if left >= right:
            continue
        fl = value(knots, vals, left) - target
        fr = value(knots, vals, right) - target
        if fl == 0 or fr == 0 or (fl < 0 < fr) or (fr < 0 < fl):
            return Q(0)
        vals_abs.extend((abs(fl), abs(fr)))
    return min(vals_abs)


def rational_grid_hit(knots, vals, t, k, n, denominator=4096):
    T = knots[-1]
    lo, hi = t + Q(1, k), T - Q(1, k)
    if lo >= hi:
        return False
    target = value(knots, vals, t)
    start = (lo * denominator).__ceil__() + 1
    stop = (hi * denominator).__floor__()
    for j in range(start, stop):
        q = Q(j, denominator)
        if lo < q < hi and abs(value(knots, vals, q) - target) < Q(1, n + 1):
            return True
    return False


def check_path(name, knots, vals, sample_t):
    T = knots[-1]
    for t in sample_t:
        assert knots[0] < t < T
        root = future_root(knots, vals, t)
        if root is not None:
            k = next(k for k in range(1, 10000)
                     if Q(1, k) < min(root - t, T - root))
            for n in range(7):
                assert rational_grid_hit(knots, vals, t, k, n), (name, t, root, k, n)
        else:
            for k in range(1, 80):
                minimum = compact_min_abs(knots, vals, t, k)
                if minimum is None or minimum == 0:
                    continue
                n = (minimum.denominator + minimum.numerator - 1) // minimum.numerator
                assert Q(1, n) <= minimum
                assert not rational_grid_hit(knots, vals, t, k, n)
    print(f"{name}: exact piecewise-linear cases PASS")


def main():
    check_path("strictly increasing", [Q(0), Q(1)], [Q(0), Q(1)],
               [Q(1, 8), Q(1, 2), Q(7, 8)])
    check_path("single interior return", [Q(0), Q(1), Q(2)],
               [Q(0), Q(1), Q(0)], [Q(1, 4), Q(1, 2), Q(3, 4), Q(5, 4)])
    check_path("endpoint-only return", [Q(0), Q(1, 4), Q(1, 2), Q(1)],
               [Q(0), Q(1, 2), Q(1), Q(1, 2)], [Q(1, 4), Q(1, 2), Q(3, 4)])
    check_path("constant segment", [Q(0), Q(1, 2), Q(1)],
               [Q(0), Q(0), Q(1)], [Q(1, 8), Q(1, 4), Q(3, 4)])


if __name__ == "__main__":
    main()
