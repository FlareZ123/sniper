#!/usr/bin/env python3
"""Independent exhaustive check of the balanced-word/Frobenius orbit count.

This checks the period classification and Möbius inversion separately from
normal_necklace_agent90.py. It is finite evidence, not a proof of the theorem.
"""
from collections import Counter
from itertools import combinations
from math import comb


def mobius(n: int) -> int:
    sign = 1
    p = 2
    while p * p <= n:
        if n % p == 0:
            n //= p
            sign = -sign
            if n % p == 0:
                return 0
            while n % p == 0:
                n //= p
        p += 1
    if n > 1:
        sign = -sign
    return sign


def predicted_factor_counts(d: int) -> dict[int, int]:
    counts = {}
    for e in range(1, d + 1):
        if d % e:
            continue
        primitive_words = sum(
            mobius(e // h) * comb(2 * h, h)
            for h in range(1, e + 1)
            if e % h == 0
        )
        assert primitive_words % (2 * e) == 0
        counts[2 * e] = primitive_words // (2 * e)
    return counts


def rotate_left(word: int, length: int) -> int:
    mask = (1 << length) - 1
    return ((word << 1) & mask) | (word >> (length - 1))


def observed_factor_counts(d: int) -> tuple[int, dict[int, int]]:
    length = 2 * d
    words_by_period = Counter()
    for positions in combinations(range(length), d):
        word = sum(1 << i for i in positions)
        rotated = rotate_left(word, length)
        period = 1
        while rotated != word:
            rotated = rotate_left(rotated, length)
            period += 1
        repeats = length // period
        assert length % period == 0
        assert repeats > 0 and d % repeats == 0
        assert period == 2 * (d // repeats)
        words_by_period[period] += 1
    orbits = {}
    for period, word_count in words_by_period.items():
        assert word_count % period == 0
        orbits[period] = word_count // period
    return comb(length, d), dict(sorted(orbits.items()))


def main() -> None:
    for d in range(1, 11):
        total, observed = observed_factor_counts(d)
        expected = dict(sorted(predicted_factor_counts(d).items()))
        assert observed == expected, (d, observed, expected)
        print(f"d={d}: balanced_words={total}, F2_orbits={observed}")


if __name__ == "__main__":
    main()

# CI trigger retry: ensure the push-filtered regression is associated with this branch head.
