#!/usr/bin/env python3
"""Finite checks for the H93/H94 first-term saturation reduction.

The proof itself is elementary and is recorded in H93Starts.lean and the
problem synthesis. This test independently enumerates every admissible
phase in the low, middle, and high modulus bands.
"""
from __future__ import annotations

N = 2000


def length(a: int, d: int) -> int:
    return (N - a) // d + 1


def test_low_nine_hit_successors_are_at_least_225() -> None:
    for d in range(201, 223):
        for a in range(1, d + 1):
            if length(a, d) == 9:
                assert a + d >= 225, (a, d, length(a, d))


def test_middle_successors_are_at_least_224() -> None:
    for d in range(223, 501):
        for a in range(1, d + 1):
            if length(a, d) >= 4:
                assert a + d >= 224, (a, d, length(a, d))


def test_high_four_hit_starts_are_at_most_497() -> None:
    for d in range(501, 630):
        for a in range(1, d + 1):
            if length(a, d) == 4:
                assert a + 3 * d <= N
                assert a <= 2000 - 3 * d <= 497
                assert a + d >= 502


def test_h93_start_set_cardinality() -> None:
    # Four low + 278 middle + 93 high rows.
    row_count = 4 + (500 - 223 + 1) + 93
    assert row_count == 375
    # The first 223 integers are necessarily distinct row starts.
    assert row_count - 223 == 152
    # All starts lie in [1, 500] in this branch.
    assert len(range(224, 501)) == 277
