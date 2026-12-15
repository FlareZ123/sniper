#!/usr/bin/env python3
"""Exact finite replay of the public Chu/TrueTuring fringe route.

The n<=24 sweep covers every possible span<=18 case: if |A|>=n-6 and
its span length is at most 18, then n<=24. For n>=25 the seven-disjoint-
pair argument applies. The 1024 fringe cases are checked independently.
"""
from itertools import combinations


def sum_pairs(a: int, b: int) -> int:
    out = 0
    while b:
        bit = b & -b
        out |= a << (bit.bit_length() - 1)
        b ^= bit
    return out


def reverse_n(mask: int, n: int) -> int:
    out = 0
    for i in range(n):
        if (mask >> i) & 1:
            out |= 1 << (n - 1 - i)
    return out


def signed_diffs(mask: int, n: int) -> int:
    return sum_pairs(mask, reverse_n(mask, n))


def popcount(mask: int) -> int:
    return mask.bit_count()


def check_small_spans() -> int:
    checked = 0
    for n in range(16, 25):
        full = (1 << n) - 1
        for holes_count in range(7):
            for holes in combinations(range(n), holes_count):
                a = full
                for h in holes:
                    a &= ~(1 << h)
                if popcount(sum_pairs(a, a)) > popcount(signed_diffs(a, n)):
                    raise AssertionError(("MSTD counterexample", n, holes))
                checked += 1

        holes = (3, 5, 6, n - 7, n - 6, n - 5, n - 3)
        witness = full
        for h in holes:
            witness &= ~(1 << h)
        sums = popcount(sum_pairs(witness, witness))
        diffs = popcount(signed_diffs(witness, n))
        if popcount(witness) != n - 7 or (sums, diffs) != (2 * n - 2, 2 * n - 3):
            raise AssertionError(("construction", n, popcount(witness), sums, diffs))
    return checked


def trunc_count(a: int, b: int) -> int:
    return popcount(sum_pairs(a, b) & 0b111111)


def check_fringe_lemma() -> int:
    checked = 0
    for left in range(64):
        if not (left & 1):
            continue
        for right in range(64):
            if not (right & 1):
                continue
            p = trunc_count(left, left)
            q = trunc_count(right, right)
            c = trunc_count(left, right)
            if p + q > 2 * c:
                raise AssertionError(("fringe inequality", left, right, p, q, c))
            checked += 1
    return checked


def matching_size(span: int, distance: int) -> int:
    q, r = divmod(span, distance)
    return (distance - r) * (q // 2) + r * ((q + 1) // 2)


def check_matching_bound() -> int:
    checked = 0
    for span in range(19, 301):
        for distance in range(1, span - 6):
            size = matching_size(span, distance)
            if size < 7:
                raise AssertionError(("matching bound", span, distance, size))
            checked += 1
    return checked


if __name__ == "__main__":
    small = check_small_spans()
    fringe = check_fringe_lemma()
    matchings = check_matching_bound()
    print(f"PASS: {small} exact small-span sets; construction for n=16..24")
    print(f"PASS: {fringe} fringe pairs")
    print(f"PASS: {matchings} distance/span matching bounds (19<=span<=300)")
