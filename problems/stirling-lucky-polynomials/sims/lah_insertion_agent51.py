#!/usr/bin/env python3
"""Literal parking test of the two-rule injective Stirling insertion family.

This tests the specific new construction, not the previously completed full
Stirling/fiber census.  The analytic induction proves the unbounded claims.
"""
from collections import defaultdict
from math import comb, factorial
import argparse
import random


def park(word):
    occupied = set()
    disp, spots = [], []
    for a in word:
        p = a
        while p in occupied:
            p += 1
        occupied.add(p)
        spots.append(p)
        disp.append(p-a)
    return tuple(disp), tuple(spots)


def choices(n, cutoff):
    # n is the NEW size; p is the number of old letters before insertion.
    yield from ((p, False) for p in range(n, 2*n-1))
    yield from ((p, True) for p in range(cutoff, n))


def transform(d, n, p, is_zero):
    if not is_zero:
        return d[:p] + (p+1-n, p+2-n) + tuple(x+2 for x in d[p:])
    return d[:p] + (0, 1) + d[p:n-1] + tuple(x+2 for x in d[n-1:])


def undo(e):
    n = len(e)//2
    # marker t=p+1 (one-based); p>=n; Python e[p] is t's entry.
    late = [p for p in range(n, 2*n-1)
            if e[p:p+2] == (p+1-n, p+2-n)]
    if late:
        assert len(late) == 1
        p = late[0]
        old = e[:p] + tuple(x-2 for x in e[p+2:])
        return old, p, False
    p = max(i for i, x in enumerate(e) if x == 0)
    assert p <= n-1 and e[p:p+2] == (0, 1)
    old = e[:p] + e[p+2:n+1] + tuple(x-2 for x in e[n+1:])
    return old, p, True


def check_extension(word, d, cutoff, n, p, is_zero):
    new = word[:p] + (n, n) + word[p:]
    k = n+1 if is_zero else cutoff
    expected = transform(d, n, p, is_zero)
    actual, spots = park(new)
    assert actual == expected, (word, d, n, p, is_zero, actual, expected)
    assert set(spots[:k]) == set(range(1, k+1))
    assert all(spots[i] == i+1 and actual[i] > 0 for i in range(k, 2*n))
    assert undo(actual) == (d, p, is_zero)
    return new, actual, k


def lah(n):
    m = n-1
    if not m:
        return 1
    return sum(factorial(m)//factorial(k)*comb(m-1, k-1) for k in range(1, m+1))


def exact(max_n):
    layer = [((1,1), (0,1), 2)]
    assert len(layer) == lah(1)
    print('n=1 histories=1')
    for n in range(2, max_n+1):
        next_layer = []
        outputs = set()
        for word, d, k in layer:
            for p, z in choices(n, k):
                new = check_extension(word, d, k, n, p, z)
                assert new[1] not in outputs
                outputs.add(new[1])
                next_layer.append(new)
        assert len(next_layer) == lah(n)
        print(f'n={n} histories={len(next_layer)} literal/inverse/distinct PASS', flush=True)
        layer = next_layer


def random_checks(repetitions, max_n):
    rng = random.Random(5104168)
    count = 0
    for _ in range(repetitions):
        word, d, k = (1,1), (0,1), 2
        for n in range(2, max_n+1):
            c = list(choices(n, k))
            # Equal chance for each available RULE, not just each gap.
            if any(z for _, z in c) and rng.randrange(2):
                c = [(p,z) for p,z in c if z]
            else:
                c = [(p,z) for p,z in c if not z]
            p,z = rng.choice(c)
            word,d,k = check_extension(word,d,k,n,p,z)
            count += 1
    print(f'{count} seeded literal/inverse extensions through n={max_n} PASS')


def count_only(max_n):
    # Integer history recurrence independent of the closed Lah formula.
    by_last = {1: 1}
    for n in range(2, max_n+1):
        new = {s: (n-1)*v for s,v in by_last.items()}
        new[n] = sum(max(0,n-s-1)*v for s,v in by_last.items())
        by_last = new
        assert sum(by_last.values()) == lah(n)
    print(f'integer last-zero-stage recurrence / Lah formula through n={max_n} PASS')

if __name__ == '__main__':
    p = argparse.ArgumentParser()
    p.add_argument('--exact', type=int, default=8)
    p.add_argument('--random', type=int, default=100)
    p.add_argument('--random-max', type=int, default=60)
    p.add_argument('--counts', type=int, default=150)
    a = p.parse_args()
    exact(a.exact)
    random_checks(a.random, a.random_max)
    count_only(a.counts)
