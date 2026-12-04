#!/usr/bin/env python3
"""Exact finite occupied-subset coefficients for the critical limiting law.

For fair entries, each length-k pattern is occupied independently with
probability u=1-exp(-lambda).  The integer coefficient c[k,t,j] counts j-element
occupied subsets with column-first time rounded up to odd t.  No numerical
probability computation is required.  The analytic manuscript gives the
finite-k truncation error and does not rely on this enumeration.
"""
from collections import defaultdict
from math import comb
import argparse


def times(k, columns):
    """Column-first first positive doubly-sorted step, and odd-rounded time."""
    cols = list(columns)
    bits = tuple(range(k - 1, -1, -1))

    def row_key(bit):
        return tuple((a >> bit) & 1 for a in cols)

    def rows_sorted():
        keys = [row_key(bit) for bit in bits]
        return all(x <= y for x, y in zip(keys, keys[1:]))

    for t in range(1, 2 * k + 4):
        if t % 2:
            cols.sort()
        else:
            order = sorted(bits, key=row_key)
            cols = [sum(((a >> bit) & 1) << (k - 1 - i)
                        for i, bit in enumerate(order)) for a in cols]
        if rows_sorted() and all(x <= y for x, y in zip(cols, cols[1:])):
            return t, t + (1 - t % 2)
    raise AssertionError((k, columns, "deterministic bound failed"))


def enumerate_coefficients(k):
    n = 1 << k
    coeff = defaultdict(lambda: [0] * (n + 1))
    examples = {}
    for mask in range(1 << n):
        cols = [a for a in range(n) if (mask >> a) & 1]
        t, sigma = times(k, cols)
        coeff[sigma][len(cols)] += 1
        examples.setdefault(sigma, (t, cols))
    for j in range(n + 1):
        assert sum(a[j] for a in coeff.values()) == comb(n, j)
    assert sum(map(sum, coeff.values())) == 1 << n
    return coeff, examples


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--max-k", type=int, default=4, choices=range(1, 5))
    args = parser.parse_args()
    for k in range(1, args.max_k + 1):
        coeff, examples = enumerate_coefficients(k)
        print(f"k={k}; subsets={1 << (1 << k)}")
        for sigma in sorted(coeff):
            print(f"  sigma={sigma}: {coeff[sigma]}; example={examples[sigma]}")
    print("All binomial coefficient totals and deterministic stopping bounds PASS")


if __name__ == "__main__":
    main()
