#!/usr/bin/env python3
"""Exact gcd diagnostics for strict_interlacing143.md (Python stdlib only).

Checks all monotone parent maps through N=7, then radix examples through
n=200. It does not replace the all-index written interlacing proof.
"""
from fractions import Fraction


def trim(p):
    p = list(p)
    while len(p) > 1 and p[-1] == 0:
        p.pop()
    return p


def add_shift(p, q):
    out = list(p) + [0] * max(0, len(q) + 1 - len(p))
    for k, c in enumerate(q):
        out[k + 1] += c
    return trim(out)


def divide(a, b):
    a = trim([Fraction(c) for c in a])
    b = trim([Fraction(c) for c in b])
    assert b != [0]
    quotient = [Fraction(0)] * max(1, len(a) - len(b) + 1)
    while a != [0] and len(a) >= len(b):
        offset, c = len(a) - len(b), a[-1] / b[-1]
        quotient[offset] += c
        for k, d in enumerate(b):
            a[offset + k] -= c * d
        a = trim(a)
    return trim(quotient), a


def gcd_at_zero_one(a, b):
    a, b = trim(a), trim(b)
    while b != [0]:
        _, r = divide(a, b)
        a, b = b, r
    assert a[0] != 0
    return [Fraction(c, a[0]) for c in a]


def derivative(p):
    return [k * c for k, c in enumerate(p) if k] or [0]


def parent_rows(f):
    rows = [[1]]
    for n in range(1, len(f)):
        rows.append(add_shift(rows[-1], rows[f[n]]))
    return rows


def all_parent_maps(n, prefix=(0,)):
    next_index = len(prefix)
    if next_index > n:
        yield prefix
        return
    for parent in range(prefix[-1], next_index):
        yield from all_parent_maps(n, prefix + (parent,))


def check():
    map_count = pair_count = 0
    for f in all_parent_maps(7):
        rows = parent_rows(f)
        map_count += 1
        for j in range(1, len(f)):
            for i in range(f[j], j):
                cut = max(t for t in range(i + 1) if f[t + 1] == t)
                assert gcd_at_zero_one(rows[i], rows[j]) == rows[cut], (f, i, j)
                pair_count += 1
    assert (map_count, pair_count) == (429, 6476)
    print({"parent_bound": 7, "monotone_maps": map_count,
           "window_pair_gcd_checks": pair_count, "result": "PASS"}, flush=True)

    radix_count = 0
    for b in range(2, 7):
        rows = parent_rows([0] + [n // b for n in range(1, b * 200 + 1)])
        expected = [1, 1] if b == 2 else [1]
        for n in range(1, 201):
            assert gcd_at_zero_one(rows[n], rows[b * n]) == expected, (b, n)
            normalized, remainder = divide(rows[n], expected)
            assert remainder == [0]
            assert gcd_at_zero_one(normalized, derivative(normalized)) == [1], (b, n)
            radix_count += 1
        print({"radix": b, "n_through": 200,
               "pair_gcd_and_squarefreeness": "PASS"}, flush=True)
    assert radix_count == 1000


if __name__ == "__main__":
    check()
