#!/usr/bin/env python3
"""Finite diagnostics for the one-dimensional uniform digit-lift lemma.
The manuscript's proof is unbounded; this is not an exhaustive 3D search.
"""
from itertools import product


def tiled(A):
    A = set(A)
    while A:
        a = min(A)
        if a + 1 not in A:
            return False
        A.remove(a)
        A.remove(a + 1)
    return True


def criterion(A, m):
    if m == 1:
        return True
    if tiled(A):
        return True
    if m % 2 == 0 or len(A) != m:
        return False
    a = {x % m: x for x in A}
    for first in (0, 1):
        s = [first]
        for r in range(m - 1):
            q, rem = divmod(a[r + 1] - a[r] - 1, m)
            if rem:
                raise AssertionError('residue mismatch')
            s.append(q + 1 - s[-1])
        if (all(x in (0, 1) for x in s)
            and sum(s) == (m - 1) // 2
            and a[0] - a[m - 1] == 1 + m * (s[-1] + s[0] - 1)):
            return True
    return False


def main():
    total = 0
    for m in range(1, 9):
        count = successes = full_non_tile = 0
        for offsets in product((None, -1, 0, 1), repeat=m):
            A = {r + m * k for r, k in enumerate(offsets) if k is not None}
            shifted = {a + m for a in A}
            assert not (A & shifted)
            actual = tiled(A | shifted)
            predicted = criterion(A, m)
            assert actual == predicted, (m, offsets, actual, predicted)
            count += 1
            successes += actual
            full_non_tile += actual and not tiled(A)
        print(f'm={m} cases={count} double_tilings={successes} non_tileable_digits={full_non_tile}')
        total += count
    print(f'PASS {total} digit-fiber cases; the analytic criterion has no support bound.')


if __name__ == '__main__':
    main()
