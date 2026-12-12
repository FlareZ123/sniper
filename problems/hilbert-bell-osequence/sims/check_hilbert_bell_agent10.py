#!/usr/bin/env python3
"""Exact finite checks for the MO 514575 coefficient sequence.

Checks the displayed coefficient formula and Macaulay inequalities for m<=12.
This is finite evidence, not an all-m proof.
"""
from math import comb


def coefficients(m):
    values = []
    for k in range(m * m - m + 1):
        value = 0
        for j in range(m + 1):
            t = k - 2 * m * j + j * j
            if t >= 0:
                value += (-1) ** j * comb(2 * m, j) * comb(m - 1 + t, m - 1)
        values.append(value)
    return values


def macaulay_growth(degree, value):
    """Return value^{<degree>} from its greedy degree-binomial expansion."""
    total = 0
    remainder = value
    upper = value + degree
    for r in range(degree, 0, -1):
        if remainder == 0:
            break
        low = r
        high = upper
        while low < high:
            middle = (low + high + 1) // 2
            if comb(middle, r) <= remainder:
                low = middle
            else:
                high = middle - 1
        top = low
        total += comb(top + 1, r + 1)
        remainder -= comb(top, r)
        upper = top - 1
    if remainder != 0:
        raise AssertionError((degree, value, remainder))
    return total


def check(m):
    h = coefficients(m)
    assert h[0] == 1, (m, h[:5])
    assert all(value >= 0 for value in h), m
    for k in range(1, len(h) - 1):
        assert h[k + 1] <= macaulay_growth(k, h[k]), (m, k)
    return len(h), max(h)


if __name__ == "__main__":
    for m in range(1, 13):
        length, maximum = check(m)
        print(f"m={m:2d} length={length:3d} max={maximum} PASS")
