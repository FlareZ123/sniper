#!/usr/bin/env python3
"""Exact diagnostics for the two-offset even-height cap cancellation.

This checks the integer row-offset identities and the worst-case area-defect
bound for arbitrary per-cell deficits in [0,D]. It does not test the
subsequent discrete-PDE comparison needed to prove tile congruence.
"""
from __future__ import annotations

import random


def offsets(a: int, shift: int) -> list[int]:
    return [j - shift for j in range(2 * a)]


def cap_delta(rows: list[dict[int, int]], cut: int, shift: int) -> int:
    """Change in cap mass when row j's threshold is cut+j-shift."""
    total = 0
    for j, row in enumerate(rows):
        d = j - shift
        if d > 0:
            total -= sum(row[cut + t] for t in range(1, d + 1))
        elif d < 0:
            total += sum(row[cut + t] for t in range(d + 1, 1))
    return total


def check_offset_identities() -> int:
    checked = 0
    for a in range(1, 301):
        left = offsets(a, a)
        right = offsets(a, a - 1)
        assert len(left) == len(right) == 2 * a
        assert sum(left) == -a
        assert sum(right) == a
        assert sum(map(abs, left)) == a * a
        assert sum(map(abs, right)) == a * a
        checked += 1
    return checked


def check_area_bounds(seed: int = 0x28A2026, trials: int = 20000) -> int:
    rng = random.Random(seed)
    checked = 0
    for _ in range(trials):
        a = rng.randint(1, 30)
        defect = rng.randint(0, 20)
        base = rng.randint(1, 10**8)
        cut = 100
        rows = [
            {k: base + rng.randint(0, defect) for k in range(cut - a - 2, cut + a + 3)}
            for _j in range(2 * a)
        ]
        dl = cap_delta(rows, cut, a)
        dr = cap_delta(rows, cut, a - 1)
        el = dl - a * base
        er = dr + a * base
        assert abs(el) <= defect * a * a
        assert abs(er) <= defect * a * a
        assert abs(dl + dr) <= 2 * defect * a * a
        for j in range(2 * a):
            assert cut + j - (a - 1) == (cut + 1) + j - a
        checked += 1
    return checked


def main() -> None:
    n = check_offset_identities()
    m = check_area_bounds()
    print(f"PASS: {n} exact even-height offset profiles; {m} seeded arbitrary-mass cap trials")
    print("PASS: opposite signed baseline terms cancel; each residual is bounded by D*a^2")
    print("SCOPE: finite diagnostics only; no discrete-PDE or original conjecture closure")


if __name__ == "__main__":
    main()
