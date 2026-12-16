#!/usr/bin/env python3
"""Deterministic exact-rational diagnostics for the h>=30 two-chain bounds."""
from fractions import Fraction as F
from math import floor, ceil
from random import Random

R = Random(20261216)


def J(y):
    return 1 - y + y * y / 3 if y <= 1 else 1 / (3 * y)


def check_gap_square(delta, j):
    v = (1 + delta) / 2
    points = sorted({(k * v) % 1 for k in range(j)})
    if len(points) != j:
        return False
    gaps = [b - a for a, b in zip(points, points[1:] + [points[0] + 1])]
    lhs = sum(g * g for g in gaps)
    x = max(F(0), 1 - (j - 2) * delta)
    rhs = (j - 2) * delta * delta + x * x / 2
    if j % 2 == 0:
        rhs += delta * delta / 2
    assert lhs <= rhs, (delta, j, gaps, lhs, rhs)
    return True


# Broad independent rational checks of the positive-part gap-square estimate.
gap_checks = 0
for _ in range(75000):
    den = R.randrange(1000, 10000)
    num = R.randrange(1, den // 8 + 1)
    delta = F(num, den)
    j = R.randrange(2, 151)
    if j * delta >= F(3, 2):
        continue
    if check_gap_square(delta, j):
        gap_checks += 1

# Check the weighted trapezoid envelope and Di free interval in the h>=30 window.
window_checks = 0
for _ in range(4000):
    den = R.randrange(1, 101)
    h = F(R.randrange(30 * den, 256 * den + 1), den)
    y = F(3, 5) + F(R.randrange(1, 100), 100) * F(4, 5)
    delta = y / h
    assert delta <= F(1, 8)

    weighted = F(0)
    for j in range(2, floor(h) + 2):
        lam = min(F(1), max(F(0), h - j + 1))
        weighted += lam * max(F(0), 1 - delta * (j - 2)) ** 2
    rhs = h * J(y) + F(1, 2) + h * delta * delta / 6 + delta
    assert weighted <= rhs, (h, y, weighted, rhs)

    phi = F(R.randrange(0, 100), 100)
    j = ceil(h - phi + 1)
    E = F((j - 1) // 2) * delta
    X = (1 + delta) / 2
    L = min(E, X) - max(F(0), X + E - 1)
    exact_min = min(E, X, 1 - X, 1 - E)
    assert L == exact_min, (h, y, phi, j, E, X, L, exact_min)
    assert j * delta < F(3, 2), (h, y, phi, j, delta)
    assert L >= F(1, 4), (h, y, phi, j, E, X, L)
    window_checks += 1

print(f"PASS: {gap_checks} exact-rational two-chain gap-square checks")
print(f"PASS: {window_checks} exact-rational h=30..256 trapezoid/free-interval checks")
