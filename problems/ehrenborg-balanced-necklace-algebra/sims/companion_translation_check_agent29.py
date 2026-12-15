#!/usr/bin/env python3
"""Exhaustive audit of half-shift anti-periodic balanced binary necklaces."""
from collections import Counter
from itertools import combinations
from math import comb

def mobius(n: int) -> int:
    sign, p = 1, 2
    while p * p <= n:
        if n % p == 0:
            n //= p
            sign = -sign
            if n % p == 0:
                return 0
            while n % p == 0:
                n //= p
        p += 1
    return -sign if n > 1 else sign

def rotate(word: int, length: int, shift: int = 1) -> int:
    shift %= length
    mask = (1 << length) - 1
    return ((word << shift) & mask) | (word >> (length - shift) if shift else 0)

def primitive_balanced_formula(e: int) -> int:
    return sum(mobius(e // h) * comb(2 * h, h)
               for h in range(1, e + 1) if e % h == 0)

def primitive_antiperiodic_formula(e: int) -> int:
    # Only odd repeat counts preserve the half-shift complement property.
    return sum(mobius(r) * (1 << (e // r))
               for r in range(1, e + 1) if e % r == 0 and r % 2 == 1)

def enumerate_words(e: int):
    length, full = 2 * e, (1 << (2 * e)) - 1
    primitive_balanced = primitive_antiperiodic = 0
    periods = Counter()
    for positions in combinations(range(length), e):
        word = sum(1 << i for i in positions)
        anti = rotate(word, length, e) == (word ^ full)
        rotated, period = rotate(word, length), 1
        while rotated != word:
            rotated = rotate(rotated, length)
            period += 1
        periods[period] += 1
        if period == length:
            primitive_balanced += 1
            primitive_antiperiodic += int(anti)
    return primitive_balanced, primitive_antiperiodic, periods

def main():
    for e in range(1, 11):
        b, q, periods = enumerate_words(e)
        assert b == primitive_balanced_formula(e), (e, b)
        assert q == primitive_antiperiodic_formula(e), (e, q)
        assert q % (2 * e) == 0
        assert (b - q) % (4 * e) == 0
        if e % 2 == 0:
            assert q % e == 0 and (b - q) % (2 * e) == 0
        else:
            assert b % (2 * e) == 0
        print(f"e={e}: B={b}, Q={q}, invariant_F2={q // (2 * e)}")

if __name__ == "__main__":
    main()
