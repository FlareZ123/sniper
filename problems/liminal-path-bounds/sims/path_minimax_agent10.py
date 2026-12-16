#!/usr/bin/env python3
"""Exact minimax on paths, cumulative reveals, unburned-only batches.

State (B,R) at the end of a round. A recursive call counts the next round,
including propagation; if propagation finishes, that round is counted.
For each possible adversarial batch, minimize over all available sources;
maximize over batches. No strategy restrictions or pruning.
"""
from functools import lru_cache
from itertools import combinations
from math import isqrt


def ceildiv(a, b):
    return (a + b - 1) // b


def bits(x):
    while x:
        y = x & -x
        yield y
        x -= y


def value(n, k):
    full = (1 << n) - 1

    @lru_cache(None)
    def f(B, R):
        if B == full:
            return 0
        B |= ((B << 1) | (B >> 1)) & full
        if B == full:
            return 1
        U = full & ~(B | R)
        q = min(k, U.bit_count())
        worst = 0
        for batch in combinations(bits(U), q):
            Rp = R | sum(batch)
            A = Rp & ~B
            assert A  # all remaining U revealed if fewer than k
            worst = max(worst, min(f(B | x, Rp) for x in bits(A)))
        return 1 + worst

    return f(0, 0)


def verify():
    failures = []
    total = 0
    for n in range(1, 17):
        ks = range(1, n + 1) if n <= 12 else (2,)
        for k in ks:
            v = value(n, k)
            root = isqrt(n - 1) + 1
            assert max(root, ceildiv(n + k, k + 1)) <= v
            assert v <= ceildiv(n + 1, k + 1) + root - 1
            if k == 1:
                assert v == ceildiv(n + 1, 2)
            if k == 2:
                assert v == ceildiv(n + 2, 3) + (n in (4, 7))
            if v > ceildiv(n, k + 1) + k // 2:
                failures.append((n, k, v))
            total += 1
    assert total == 82
    assert failures == [(n, 1, n // 2 + 1) for n in range(2, 13, 2)]
    print(f"{total} exact minimax cases pass; proposed-bound failures: {failures}")


if __name__ == "__main__":
    verify()
