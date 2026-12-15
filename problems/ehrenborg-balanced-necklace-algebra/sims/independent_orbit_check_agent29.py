#!/usr/bin/env python3
"""Independent exhaustive check of balanced-word/Frobenius orbit counts."""
from collections import Counter
from itertools import combinations
from math import comb

def mu(n):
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

def predicted(d):
    out = {}
    for e in range(1, d + 1):
        if d % e == 0:
            b = sum(mu(e // h) * comb(2 * h, h) for h in range(1, e + 1) if e % h == 0)
            assert b % (2 * e) == 0
            out[2 * e] = b // (2 * e)
    return out

def rotate(w, n):
    return ((w << 1) & ((1 << n) - 1)) | (w >> (n - 1))

def observed(d):
    n, periods = 2 * d, Counter()
    for pos in combinations(range(2 * d), d):
        w = sum(1 << i for i in pos)
        r, p = rotate(w, n), 1
        while r != w:
            r = rotate(r, n)
            p += 1
        repeats = n // p
        assert n % p == 0 and d % repeats == 0 and p == 2 * (d // repeats)
        periods[p] += 1
    out = {}
    for p, count in periods.items():
        assert count % p == 0
        out[p] = count // p
    return comb(n, d), dict(sorted(out.items()))

if __name__ == "__main__":
    for d in range(1, 11):
        total, actual = observed(d)
        expected = dict(sorted(predicted(d).items()))
        assert actual == expected, (d, actual, expected)
        print(f"d={d}: words={total}, F2_orbits={actual}")
