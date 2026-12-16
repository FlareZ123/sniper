#!/usr/bin/env python3
"""Exact synchronized reverse-path diagnostic; no finite premise in proof."""
from functools import lru_cache
import argparse


def run(n, budget):
    @lru_cache(None)
    def moves(c):
        q = [0]
        for x in c:
            q.append(max(0, q[-1] + x - 1))
        top = max((i for i, x in enumerate(c) if x == 1), default=-1)
        out = []
        for j in range(max(0, top), n):
            if c[j] != (1 if j == top else 2):
                continue
            b = j + 1
            while b <= n and q[b]:
                b += 1
            if b > n:
                b = n + q[-1]
            d = b - j - 1
            t = sum(x == 2 for x in c[j+1:min(b, n)])
            assert d == q[j+1] + 2*t
            new = c[:j] + (c[j]-1,) + c[j+1:]
            out.append((j, d, new))
        assert sum(d == 0 for _, d, _ in out) <= 1
        return tuple(out)

    edges = 0
    @lru_cache(None)
    def visit(a, b, differences):
        nonlocal edges
        if a == b and differences:
            return ()
        if not any(a):
            return None
        for i, d, aa in moves(a):
            for j, e, bb in moves(b):
                if d != e or (d % 2 and i != j):
                    continue
                if a == b and differences == 0 and j < i:
                    continue
                diff = differences + int(d > 0 and d % 2 == 0 and i != j)
                if budget >= 0 and diff > budget:
                    continue
                edges += 1
                witness = visit(aa, bb, diff)
                if witness is not None:
                    return ((i+1, j+1, d),) + witness
        return None
    a = (2,)*n
    witness = visit(a, a, 0)
    assert witness is None, (n, budget, witness)
    return visit.cache_info().currsize, edges, moves.cache_info().currsize


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--max', type=int, default=12)
    ap.add_argument('--budget', type=int, default=2,
                    help='maximum number of differing positive even labels; -1 unrestricted')
    args = ap.parse_args()
    total = [0, 0, 0]
    for n in range(1, args.max + 1):
        counts = run(n, args.budget)
        total = [a+b for a,b in zip(total, counts)]
        print(n, args.budget, *counts, 'PASS', flush=True)
    print('TOTAL', *total, flush=True)

if __name__ == '__main__':
    main()
