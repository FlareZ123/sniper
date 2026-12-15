#!/usr/bin/env python3
"""Exact finite regression for even-height alternating-mode closure.

The proof is the Lean file EvenHeightAlternatingClosure94.lean. This script
checks the integer identities and the sharp threshold used by its top-row
mass argument; it is not a substitute for the kernel proof or the analytic
corridor estimates that establish D < 2H.
"""
from __future__ import annotations

import random


def check_top_mass_identity(seed: int = 0x94A2026, trials: int = 100_000) -> int:
    rng = random.Random(seed)
    for _ in range(trials):
        q = rng.randint(-10**6, 10**6)
        z_prev_ref = rng.randint(1, 10**6)
        z_now_ref = rng.randint(1, 10**6)
        p = rng.randint(-10**4, 10**4)
        error = rng.randint(-100, 100)
        z_prev = z_prev_ref + error
        z_now = z_now_ref - error
        height = z_prev + z_now - 2 * q
        if height <= 0:
            continue
        x = z_prev - z_now
        x_ref = z_prev_ref - z_now_ref
        k = x * height - p * p
        k_ref = x_ref * height - p * p
        assert k - k_ref == 2 * error * height
        defect = rng.randint(0, 1000)
        if defect < 2 * height and -defect <= k - k_ref <= defect:
            assert error == 0
    return trials


def check_internal_alternation() -> int:
    for error in range(-100_000, 100_001):
        e0, e1, e2 = error, -error, error
        second_difference = e2 - 2 * e1 + e0
        assert second_difference == 4 * error
        if -4 < second_difference < 4:
            assert error == 0
    return 200_001


def check_mass_band(seed: int = 0x94B2026, trials: int = 50_000) -> int:
    rng = random.Random(seed)
    for _ in range(trials):
        a = rng.randint(1, 10**9)
        d = rng.randint(0, 10**6)
        k = a + rng.randint(0, d)
        kt = a + rng.randint(0, d)
        assert -d <= k - kt <= d
    return trials


def main() -> None:
    a = check_top_mass_identity()
    b = check_internal_alternation()
    c = check_mass_band()
    print(f"PASS: {a} exact top-row mass identity/threshold trials")
    print(f"PASS: {b} alternating integer second-difference values")
    print(f"PASS: {c} mass-band difference trials")
    print("SCOPE: exact local identities only; corridor asymptotics and averaged contraction remain analytic obligations")


if __name__ == "__main__":
    main()
