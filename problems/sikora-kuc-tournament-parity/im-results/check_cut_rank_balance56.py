#!/usr/bin/env python3
"""Exact finite diagnostic for cut-rank / balanced-subhost identity."""
from functools import lru_cache
from itertools import combinations
from math import factorial
from random import Random


@lru_cache(None)
def matchings(vertices):
    if not vertices:
        return ((),)
    x, *rest = vertices
    return tuple(((x, y),) + p for y in rest
                 for p in matchings(tuple(z for z in rest if z != y)))


def rank(rows):
    pivots = {}
    for r in rows:
        while r:
            h = r.bit_length() - 1
            if h in pivots:
                r ^= pivots[h]
            else:
                pivots[h] = r
                break
    return len(pivots)


def tournament(n, word):
    a = [0] * n
    for k, (i, j) in enumerate(combinations(range(n), 2)):
        if word >> k & 1:
            a[i] |= 1 << j
        else:
            a[j] |= 1 << i
    return a


def paired_matrix(a, p):
    d = [0] * len(p)
    for i, (x, y) in enumerate(p):
        for j, (u, v) in enumerate(p):
            if i != j and ((a[x] ^ a[y]) & ((1 << u) | (1 << v))).bit_count() & 1:
                d[i] |= 1 << j
    return d


def check(a):
    n = len(a)
    m = n // 2
    tot = 0
    for p in matchings(tuple(range(n))):
        d = paired_matrix(a, p)
        ec = 0
        cr = 0
        for s in range(1 << m):
            # Count induced Eulerian subsets and cut ranks independently.
            ec += all(not ((d[i] & s).bit_count() & 1)
                      for i in range(m) if s >> i & 1)
            cr += 1 << (m - rank(d[i] & ~s for i in range(m) if s >> i & 1))
        assert cr == ec << m
        tot += ec
    # Count by balanced vertex sets, without using the paired matrices.
    b = [0] * (m + 1)
    for u in range(1 << n):
        k = u.bit_count()
        if k & 1:
            continue
        odds = sum((a[i] & u).bit_count() & 1 for i in range(n) if u >> i & 1)
        if odds == k // 2:
            b[k // 2] += 1
    dm = lambda s: len(matchings(tuple(range(2 * s))))
    rhs = sum(b[k] * factorial(k) * dm(m - k) for k in range(m + 1))
    assert tot == rhs
    return len(matchings(tuple(range(n))))


def main():
    hosts = pools = 0
    for n in (0, 2, 4, 6):
        for w in range(1 << (n * (n - 1) // 2)):
            pools += check(tournament(n, w))
            hosts += 1
    rng = Random(5605081)
    for n, trials in ((8, 24), (10, 4)):
        for _ in range(trials):
            pools += check(tournament(n, rng.getrandbits(n * (n - 1) // 2)))
            hosts += 1
    print(f"PASS hosts={hosts} perfect_matchings={pools}")


if __name__ == '__main__':
    main()
