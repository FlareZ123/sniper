#!/usr/bin/env python3
"""Reproduce explicit p=4 and p=6 cyclic-diagonal lower bounds.

The t=3/4 values are exact algebraic witnesses. The golden-section search
is exploratory only and does not prove a global maximum of the family.
"""
from math import log, exp


def ratio(p, t):
    u = (t**p + 2.0)**(1.0 / p)
    v = (2.0 * abs(1.0 - t)**p + 2.0**p)**(1.0 / p)
    w = 3.0**(1.0 / p) * abs(2.0 - t)
    return (3.0*u - w) / (3.0*(2.0*u - v))


def golden_max(p, left=0.5, right=1.0, iterations=300):
    phi = (1.0 + 5.0**0.5) / 2.0
    x1 = right - (right-left) / phi
    x2 = left + (right-left) / phi
    f1, f2 = ratio(p, x1), ratio(p, x2)
    for _ in range(iterations):
        if f1 < f2:
            left, x1, f1 = x1, x2, f2
            x2 = left + (right-left) / phi
            f2 = ratio(p, x2)
        else:
            right, x2, f2 = x2, x1, f1
            x1 = right - (right-left) / phi
            f1 = ratio(p, x1)
    t = (left + right) / 2.0
    return t, ratio(p, t)


def main():
    for p in (4, 6):
        print(f"p={p}: t=3/4 lower bound {ratio(p, 0.75):.15f}")
        t, value = golden_max(p)
        print(f"p={p}: exploratory family maximum t={t:.12f}, ratio={value:.15f}")
    print("Exact upper bounds: C4 <= 2+sqrt(3); C6 <= (7+3sqrt(5))/2")


if __name__ == "__main__":
    main()
