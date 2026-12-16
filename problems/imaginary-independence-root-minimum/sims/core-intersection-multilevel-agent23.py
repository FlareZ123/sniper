#!/usr/bin/env python3
"""Exhaustive small-instance check of the multi-level core-intersection lemma."""
from itertools import combinations, product
from math import comb


def threshold(r: int, s: int, t: int, k: int) -> int:
    numerator = (k - 1) * comb(s, t) + (r - k + 1) * comb(s - 1, t)
    return numerator // comb(s, t) + 1


def verify_pattern(masks, r: int, s: int, t: int, k: int) -> bool:
    full = (1 << r) - 1
    common = full
    for mask in masks:
        common &= mask
    if common.bit_count() >= k:
        return True
    a = threshold(r, s, t, k)
    for ids in combinations(range(s), t):
        intersection = full
        for i in ids:
            intersection &= masks[i]
        if intersection.bit_count() < a:
            return True
    return False


def main():
    checks = 0
    for r in range(1, 5):
        for s in range(2, 6):
            for t in range(1, s):
                for k in range(1, r + 2):
                    for masks in product(range(1 << r), repeat=s):
                        assert verify_pattern(masks, r, s, t, k), (
                            r, s, t, k, masks, threshold(r, s, t, k)
                        )
                        checks += 1
    assert checks == 22_590_008
    assert threshold(12, 7, 5, 1) == 4
    assert comb(13 - 5, 7 - 5) == 28
    print(f"PASS: {checks:,} incidence patterns; order-25 cut verified")


if __name__ == "__main__":
    main()
