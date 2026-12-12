#!/usr/bin/env python3
"""Independent literal diagnostic of the unit-root witness and scalar bound.
No finite history census is a premise of the unbounded proof.
"""
from collections import Counter, defaultdict
from itertools import product
from math import factorial as fac
from random import Random
import argparse


def carries(c):
    q = []
    h = 0
    for x in c + [0] * len(c):
        h = max(0, h + x - 1)
        q.append(h)
    return q


def moves(c, q):
    s = max((i for i, x in enumerate(c) if x == 1), default=-1)
    for j in range(max(s, 0), len(c)):
        if (j == s and c[j] == 1) or (j > s and c[j] == 2):
            b = j
            while q[b]:
                b += 1
            yield j, b


def histories(c):
    if not any(c):
        yield ()
        return
    for j, b in moves(c, carries(c)):
        c[j] -= 1
        for tail in histories(c):
            yield ((j, b),) + tail
        c[j] += 1


def random_history(c, rng):
    ans = []
    while any(c):
        j, b = rng.choice(list(moves(c, carries(c))))
        ans.append((j, b))
        c[j] -= 1
    return ans


def audit(entry, history):
    c = list(entry)
    q0 = carries(c)
    v = sum(x == 1 and q0[j] % 2 for j, x in enumerate(c))
    B = 0
    odd = Counter()
    unit_roots = set()
    regions = defaultdict(list)
    opening_time = {}
    for k, (j, b) in enumerate(history):
        q = carries(c)
        assert (j, b) in moves(c, q)
        d = b - j
        if d % 2:
            odd[d] += 1
        if c[j] == 2:
            opening_time[j] = k
            if j == 0 or q[j - 1] == 0:
                region = frozenset(i for i in range(j, min(b, len(c))) if c[i] == 2)
                assert d == 2 * len(region) - 1
                regions[len(region)].append((j, region))
                if d == 1:
                    unit_roots.add(j)
            else:
                B += 1
        c[j] -= 1
    assert not any(c)
    witnesses = 0
    for size, family in regions.items():
        used = set()
        for root, region in family:
            assert not (used & region)
            used.update(region)
            if size > 1:
                last = max(region, key=opening_time.__getitem__)
                assert last != root and last in unit_roots
                witnesses += 1
        assert size == 1 or len(family) <= len(unit_roots)
    assert sum(max(0, count - odd[1]) for d, count in odd.items() if d >= 3) <= B + v
    return witnesses


def scalars():
    checked = 0
    for t in range(13, 22):
        for m in range(2, t + 1):
            for v in (0, 1):
                M = min(t - 1, m + 2)
                q = min(t // 2 + 1 + v, t - m + 1 + v)
                layout = fac(m + 2) // 2 * fac(t - m)
                catalogue = 2 * (2 - v) * M * (M + 2) * fac(t - m) * fac(q) ** ((m + v) // q) * fac((m + v) % q)
                assert min(layout, catalogue) <= fac(t - 1)
                checked += 1
    for t in (22, 23):
        q = t // 2 + 2
        assert 4 * (t - 1) * (t + 1) * fac(q) * fac(t + 1 - q) <= fac(t - 1)
    return checked


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--exhaustive', type=int, default=6)
    ap.add_argument('--random', type=int, default=2000)
    ap.add_argument('--seed', type=int, default=1124168)
    args = ap.parse_args()
    states = paths = witnesses = 0
    for n in range(1, args.exhaustive + 1):
        for c in product(range(3), repeat=n):
            states += 1
            for history in histories(list(c)):
                paths += 1
                witnesses += audit(c, history)
    rng = Random(args.seed)
    for _ in range(args.random):
        n = rng.randrange(1, 101)
        c = [rng.randrange(3) for _ in range(n)]
        witnesses += audit(c, random_history(c[:], rng))
    print(f'PASS states={states} exhaustive_histories={paths} random_histories={args.random} seed={args.seed} unit_witnesses={witnesses} scalar_cases={scalars()}')


if __name__ == '__main__':
    main()
