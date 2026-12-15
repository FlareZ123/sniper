#!/usr/bin/env python3
"""Exhaustive exact checks for FIFO suffix-slack insertion/deletion identities.

This is a finite regression, not a proof of the n=18 all-length comparison.
"""
from itertools import combinations


def tail(mask, h, n):
    return sum((mask >> i) & 1 for i in range(h, n))


def tail_dominates(c, d, n):
    return all(tail(c, h, n) <= tail(d, h, n) for h in range(n + 1))


def first_free(mask, a, n):
    return next((i for i in range(a, n) if not ((mask >> i) & 1)), None)


def subsets(n):
    return range(1 << n)


def check_insertions():
    checked = 0
    for n in range(1, 9):
        for c in subsets(n):
            for d in subsets(n):
                if not tail_dominates(c, d, n):
                    continue
                for a in range(n + 1):
                    y = first_free(d, a, n)
                    if y is None:
                        continue
                    x = first_free(c, a, n)
                    assert x is not None, (n, c, d, a, x, y)
                    cp, dp = c | (1 << x), d | (1 << y)
                    assert tail_dominates(cp, dp, n), (n, c, d, a, x, y)
                    checked += 1
    return checked


def check_deletions():
    checked = 0
    for n in range(1, 8):
        for c in subsets(n):
            for d in subsets(n):
                if not tail_dominates(c, d, n):
                    continue
                for z in range(n):
                    if not ((c >> z) & 1):
                        continue
                    for y in range(n):
                        if not ((d >> y) & 1):
                            continue
                        cp, dp = c ^ (1 << z), d ^ (1 << y)
                        for h in range(n + 1):
                            old_slack = tail(d, h, n) - tail(c, h, n)
                            new_slack = tail(dp, h, n) - tail(cp, h, n)
                            exact = old_slack + int(h <= z) - int(h <= y)
                            assert new_slack == exact, (n, c, d, z, y, h)
                            if y <= z:
                                assert new_slack >= 0, (n, c, d, z, y, h)
                            elif z < h <= y and old_slack == 0:
                                assert new_slack == -1, (n, c, d, z, y, h)
                        checked += 1
    return checked


if __name__ == "__main__":
    ni = check_insertions()
    nd = check_deletions()
    print(f"INSERTION PASS: {ni} exact dominated-set/preference cases, n<=8")
    print(f"DELETION PASS: {nd} exact dominated-set/departure-pair cases, n<=7")
