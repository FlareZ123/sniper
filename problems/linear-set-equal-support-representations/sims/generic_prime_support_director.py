#!/usr/bin/env python3
"""Finite diagnostics only: generic prime cut theorem and cyclic vertex deletion."""
from math import gcd
from functools import reduce


def masks(n, S):
    return [sum(1 << ((i+s) % n) for s in S) for i in range(n)]


def rectangle(adj, a, b):
    """Whether nonzero A->B rows all have the same nonempty support."""
    first = 0
    while a:
        bit = a & -a
        a -= bit
        row = adj[bit.bit_length()-1] & b
        if row:
            if first and first != row:
                return False
            first = row
    return bool(first)


def reachable(adj, start, allowed):
    seen = start
    todo = start
    while todo:
        bit = todo & -todo
        todo -= bit
        add = adj[bit.bit_length()-1] & allowed & ~seen
        todo |= add
        seen |= add
    return seen


def shifts(n, mask):
    return [s for s in range(1, n) if (mask >> (s-1)) & 1]


def check_prime(n):
    full = (1 << n)-1
    count = 0
    for mask in range(1, 1 << (n-1)):
        h = mask.bit_count()
        if not 2 <= h <= n-2:
            continue
        adj = masks(n, shifts(n, mask))
        # Every ordered proper cut, not only both-directions cuts.
        for a in range(1, full):
            if 2 <= a.bit_count() <= n-2:
                assert not rectangle(adj, a, full ^ a), (n, mask, a)
                count += 1
    return count


def check_deleted(n):
    allowed = (1 << n)-2
    count = 0
    for mask in range(1, 1 << (n-1)):
        S = shifts(n, mask)
        if len(S) < 2 or reduce(gcd, S, n) != 1:
            continue
        adj = masks(n, S)
        rev = masks(n, [(-s) % n for s in S])
        assert reachable(adj, 2, allowed) == allowed, (n, S, 'forward')
        assert reachable(rev, 2, allowed) == allowed, (n, S, 'reverse')
        count += 1
    return count


if __name__ == '__main__':
    cut_total = 0
    for n in (3, 5, 7, 11):
        count = check_prime(n)
        print(f'prime n={n}: {count} ordered support/cut checks')
        cut_total += count
    deleted_total = 0
    for n in range(3, 15):
        count = check_deleted(n)
        print(f'degree n={n}: {count} generating multi-shift supports')
        deleted_total += count
    print(f'PASS {cut_total} cut checks, {deleted_total} vertex-deletion checks')
