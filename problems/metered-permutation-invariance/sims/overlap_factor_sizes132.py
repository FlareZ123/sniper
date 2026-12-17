#!/usr/bin/env python3
"""Exact local-state counts for the Agent 132 overlap-product projections.

The formula is checked independently by enumerating canonical age patterns for
small flank sizes. This script is a parameter-selection aid, not a proof of a
rate comparison.
"""
from __future__ import annotations

import argparse
from itertools import permutations
from math import comb, factorial
from typing import Iterable


def falling(n: int, r: int) -> int:
    if r < 0 or r > n:
        return 0
    return factorial(n) // factorial(n - r)


def local_classes(b: int, K: int, O: int) -> int:
    k, o = min(b, K), min(b, O)
    return sum(
        comb(k, a) * falling(o, a) * falling(b - o, k - a) * falling(b - k, o - a)
        for a in range(min(k, o) + 1)
    )


def brute_local_classes(b: int, K: int, O: int) -> int:
    """Enumerate the canonical projection of every age order on b sites."""
    k, o = min(b, K), min(b, O)
    patterns = set()
    for age_by_position in permutations(range(b)):
        position_of_age = [0] * b
        for position, age in enumerate(age_by_position):
            position_of_age[age] = position
        first_k = tuple(age if age < o else -1 for age in age_by_position[:k])
        oldest_outside = tuple(
            position_of_age[age] - k
            for age in range(o)
            if position_of_age[age] >= k
        )
        patterns.add((first_k, oldest_outside))
    return len(patterns)


def factor_cells(
    n: int, t: int, L: int, KL: int, OL: int, KH: int, OH: int
) -> tuple[int, int, int]:
    G = n - L - 1
    if L < 0 or G < 0:
        raise ValueError("the central site must leave nonnegative flank sizes")
    if min(KL, OL, KH, OH) < 0:
        raise ValueError("K and O must be nonnegative")
    contexts = low_cells = high_cells = 0
    for center_occupied in (0, 1):
        for low_occupied in range(t - center_occupied + 1):
            high_occupied = t - center_occupied - low_occupied
            if low_occupied > L or high_occupied > G:
                continue
            multiplicity = comb(t, center_occupied) * comb(
                t - center_occupied, low_occupied
            )
            contexts += multiplicity
            low_cells += (
                multiplicity
                * comb(L, low_occupied)
                * local_classes(low_occupied, KL, OL)
            )
            high_cells += (
                multiplicity
                * comb(G, high_occupied)
                * local_classes(high_occupied, KH, OH)
            )
    return contexts, low_cells, high_cells


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--verify", action="store_true")
    parser.add_argument("--max-cells", type=int, default=150_000_000)
    args = parser.parse_args()

    if args.verify:
        for b in range(0, 9):
            for K in range(0, 4):
                for O in range(0, min(K, 2) + 1):
                    exact = local_classes(b, K, O)
                    brute = brute_local_classes(b, K, O)
                    if exact != brute:
                        raise AssertionError((b, K, O, exact, brute))
        print("canonical local-state formula: exhaustive checks passed for b<=8")

    candidates = [
        ("baseline-t10", 18, 10, 8, 2, 1, 2, 1),
        ("baseline-t11", 18, 11, 8, 2, 1, 2, 1),
        ("asym-lower-t10", 18, 10, 8, 3, 2, 2, 1),
        ("asym-upper-t11", 18, 11, 9, 2, 1, 3, 2),
    ]
    for name, n, t, L, KL, OL, KH, OH in candidates:
        contexts, low, high = factor_cells(n, t, L, KL, OL, KH, OH)
        total = low + high
        print(
            f"{name}: contexts={contexts} low={low} high={high} "
            f"total={total} within_budget={total <= args.max_cells}"
        )
        if total > args.max_cells:
            raise SystemExit(f"{name} exceeds --max-cells={args.max_cells}")


if __name__ == "__main__":
    main()
