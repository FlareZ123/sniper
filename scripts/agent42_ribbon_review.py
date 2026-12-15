#!/usr/bin/env python3
"""Independent regression driver for Agent 42's quadratic-ribbon review.

The analytic theorem is not formalized in Lean.  This runs the author's exact
rational 88,560-profile debt/reserve census, finite-B cut-cube identities,
unscaled integer residual checks, and an independent exact-rational replay of
the rising-factorial comparison (3) over highly unbalanced test inputs.
"""
from fractions import Fraction
from math import prod
from pathlib import Path
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]
SIMS = ROOT / "problems" / "skew-fkm-shift-bound" / "sims"


def rising(x, n):
    return prod(x + j for j in range(1, n + 1))


def check_integral_comparison():
    # Exercise balanced, near-balanced and extreme length ratios.  This is
    # finite regression evidence, not a substitute for the analytic proof.
    for u in range(1, 13):
        for v in range(1, 13):
            for scale in (1, 2, 17, 10**4):
                s, t = u * 800 * scale, v * 800 * scale
                lhs = Fraction(rising(s, u) * rising(t, v),
                               rising(s + t, u + v))
                rhs = (Fraction(s + u, s) * Fraction(t + v, t)
                       * Fraction(u**u * v**v, (u + v)**(u + v)))
                assert lhs <= rhs, (u, v, s, t, lhs, rhs)
    # Strongly asymmetric horizontal sums, including the extreme ratio.
    for u, v in ((1, 12), (12, 1), (2, 11), (11, 2), (7, 9)):
        for ratio in (10**2, 10**6, 10**12):
            s, t = u * 800 * ratio, v * 800
            lhs = Fraction(rising(s, u) * rising(t, v),
                           rising(s + t, u + v))
            rhs = (Fraction(s + u, s) * Fraction(t + v, t)
                   * Fraction(u**u * v**v, (u + v)**(u + v)))
            assert lhs <= rhs, (u, v, s, t)
    print("PASS independent exact rising-factorial comparison regression")


def main():
    check_integral_comparison()
    command = [sys.executable, "QuadraticRibbon73.py",
               "--rows", "2", "3", "4", "5",
               "--round", "2", "3", "4"]
    result = subprocess.run(command, cwd=SIMS, check=True, text=True,
                            stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    print(result.stdout, end="")
    required = ("PASS inflated scalar checks 88560",
                "PASS actual unscaled compressed integer residual 2",
                "PASS actual unscaled compressed integer residual 3",
                "PASS actual unscaled compressed integer residual 4",
                "PASS exact quadratic certificate 5")
    for marker in required:
        if marker not in result.stdout:
            raise RuntimeError(f"missing expected checker result: {marker}")
    print("PASS Agent42 quadratic-ribbon review regression suite")


if __name__ == "__main__":
    main()
