#!/usr/bin/env python3
"""Independent exhaustive check of balanced-word/Frobenius orbit counts."""
from collections import Counter
from itertools import combinations
from math import comb

def mobius(n):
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
    if n > 1:
        sign = -sign
    return sign

def predicted(d):
    out = {}
    for e in range(1, d + 1):
        if d % e:
            continue
        b = sum(mobius(e // h) * comb(2 * h, h)
                for h in range(1, e + 1) if e % h == 0)
        assert b % (2 * e) == 0
        out[2 * e] = b // (2 * e)
    return out

def rotate(word, n):
    return ((word << 1) & ((1 << n) - 1)) | (word >> (n - 1))

def observed(d):
    n = 2 * d
    by_period = Counter()
    for positions in combinations(range(n), d):
        word = sum(1 << i for i in positions)
        r, period = rotate(word, n), 1
        while r != word:
            r = rotate(r, n)
            period += 1
        repeats = n // period
        assert n % period == 0 and d % repeats == 0
        assert period == 2 * (d // repeats)
        by_period[period] += 1
    result = {}
    for period, count in by_period.items():
        assert count % period == 0
        result[period] = count // period
    return comb(n, d), dict(sorted(result.items()))

if __name__ == "__main__":
    for d in range(1, 11):
        total, actual = observed(d)
        expected = dict(sorted(predicted(d).items()))
        assert actual == expected, (d, actual, expected)
        print(f"d={d}: balanced_words={total}, F2_orbits={actual}")
