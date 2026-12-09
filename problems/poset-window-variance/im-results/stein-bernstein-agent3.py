#!/usr/bin/env python3
"""Exact sufficient Bernstein-coefficient test for the beta Stein-kernel conjecture."""
from functools import lru_cache
from random import Random
import argparse


def rank_window(pred, x):
    n = len(pred)
    qfull = ((1 << n) - 1) ^ (1 << x)
    D = pred[x]
    U = sum(1 << j for j in range(n) if (pred[j] >> x) & 1)
    qpred = [v & qfull for v in pred]

    def next_states(s):
        rem = qfull ^ s
        while rem:
            bit = rem & -rem
            rem ^= bit
            j = bit.bit_length() - 1
            if qpred[j] & s == qpred[j]:
                yield s | bit

    @lru_cache(None)
    def suffix(s):
        return 1 if s == qfull else sum(suffix(t) for t in next_states(s))

    # State: number of prefixes, sum and squared sum of the numbers of
    # admissible cuts already visited. Each full Q extension contributes
    # M insertion slots to e(P), and M^2 to the squared-window sum.
    layer = {0: (1, 0, 0)}
    N = [0] * n
    for k in range(n):
        nxt = {}
        for s, (e, first, second) in layer.items():
            if D & s == D and not (U & s):
                N[k] += e * suffix(s)
                second += 2 * first + e
                first += e
            if s == qfull:
                assert k == n - 1
                T1, T2 = first, second
            else:
                for t in next_states(s):
                    e0, f0, s0 = nxt.get(t, (0, 0, 0))
                    nxt[t] = e0 + e, f0 + first, s0 + second
        layer = nxt
    assert sum(N) == T1 > 0
    return N, T2


def check(pred, x):
    N, T2 = rank_window(pred, x)
    n = len(N)
    E = sum(N)
    M1 = sum(r * N[r - 1] for r in range(1, n + 1))
    A = [0]
    for r in range(1, n + 1):
        A.append(A[-1] + (M1 - E * r) * N[r - 1])
    assert A[-1] == 0
    for r in range(1, n + 1):
        left = 2 * ((n + 1 - r) * A[r] + r * A[r - 1])
        right = (T2 - E) * N[r - 1] * r * (n + 1 - r)
        if left > right:
            raise AssertionError((pred, x, r, N, T2, left, right))


def posets(n):
    if n == 0:
        yield ()
        return
    for p in posets(n - 1):
        for mask in range(1 << (n - 1)):
            if all(not (mask >> j & 1) or p[j] & mask == p[j]
                   for j in range(n - 1)):
                yield p + (mask,)


def rand_poset(n, rng):
    p = rng.random() * 0.7
    pred = [0] * n
    for j in range(n):
        for i in range(j):
            if rng.random() < p:
                pred[j] |= (1 << i) | pred[i]
    return pred


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--exhaustive', type=int, default=6)
    ap.add_argument('--random', type=int, default=200)
    ap.add_argument('--max-n', type=int, default=14)
    args = ap.parse_args()
    count = 0
    for n in range(1, args.exhaustive + 1):
        order_count = 0
        for pred in posets(n):
            order_count += 1
            for x in range(n):
                check(pred, x)
                count += 1
        print('exhaustive', n, 'posets', order_count, 'cumulative vertices', count, flush=True)
    rng = Random(20261130)
    for n in range(args.exhaustive + 1, args.max_n + 1):
        for _ in range(args.random):
            pred = rand_poset(n, rng)
            check(pred, rng.randrange(n))
        print('random', n, 'vertices', args.random, flush=True)
    print('PASS all exact inequalities', flush=True)


if __name__ == '__main__':
    main()
