#!/usr/bin/env python3
"""Exact rational endpoint checks for the h=1/2 laminar-path class level."""
from fractions import Fraction as F
from itertools import product
import shutil
import subprocess
from pathlib import Path

A = F(41, 30)
a = F(1, 7)
b0 = F(6, 17)
b = F(3, 5)
h = F(1, 2)
E = F(58947764767, 353789681850)
lam = F(43, 200)
alpha = F(3, 7)
sigma = F(721, 1920)
eps = F(1, 100)
k = F(34829441, 341941080)
bc = F(43317091, 2013968320)
charge = F(61064290715671, 2648686547794560)
delta = F(4307925102644411759117, 92134732048977935116800)
B_h = lam * (h - a) - F(1, 1000)
levels = (a, F(6, 41), F(3, 19), F(2, 11), F(3, 13), b0, h, b)


def bonus(x):
    if x == h:
        return B_h
    return lam * (min(x, b0) - a) + (delta if x == b else 0)


def W(rs, L):
    r = len(rs)
    T = L + sum(rs)
    return (
        F(r, 2)
        - A * L / T
        + F(L, T * T)
        - sum((T - x) * x for x in rs) / (2 * T)
    )


def endpoint_margin(rs, m):
    T = 2 + sum(rs)
    return (
        W(rs, 2)
        + sum(bonus(x) for x in rs[:m])
        - E * m * a / T
        + (2 - m) * max(F(0), k / T - bc)
        - (alpha - sigma - eps + (2 - m) * charge)
    )


r2_cases = [
    (xs + (a,) * (2 - m), m)
    for m in (1, 2)
    for xs in product(levels, repeat=m)
]
assert len(r2_cases) == 72
r2_margins = [endpoint_margin(rs, m) for rs, m in r2_cases]
assert all(margin <= 0 for margin in r2_margins)

# The existing analytic argument covers every r >= 3 when each floor is
# at most b and each assigned bonus is at most lam * (floor - a).
# These finite tables are additional exact regression checks.
finite_counts = {}
for r in (3, 4):
    count = 0
    for floors in product(levels, repeat=r):
        count += 1
        assert W(floors, r) + sum(bonus(x) for x in floors) <= W((a,) * r, r)
    finite_counts[r] = count

assert F(1, 3) - F(84, 305) - F(3, 80) == F(299, 14640)
assert F(2, 5) - F(84, 305) - F(3, 80) == F(85, 976)

lean_file = Path(__file__).with_name("NBLaminarFourCutAgent43.lean")
lean = shutil.which("lean")
if lean is None:
    raise RuntimeError("Lean is required for this pinned verification case")
subprocess.run([lean, str(lean_file)], check=True, capture_output=True, text=True)

print(
    "PASS",
    {
        "r2_endpoint_cases": len(r2_cases),
        "r2_max_margin": str(max(r2_margins)),
        "r3_endpoint_cases": finite_counts[3],
        "r4_endpoint_cases": finite_counts[4],
        "B_h": str(B_h),
        "lean": "kernel-checked",
    },
)
