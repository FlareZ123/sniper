#!/usr/bin/env python3
"""Finite diagnostics for the analytic positive-remainder and tiling lemmas.
No finite-range computation is a premise of the all-tail theorem.
"""
from functools import lru_cache
from itertools import product
from math import isqrt


def remainder_power(p, n):
    r = [1] + [0] * p
    for _ in range(n):
        r = [r[-1]] + r[:-1]
        r[-1] += r[0]
    return r


def top_sequence(p, nmax):
    a = [0] * p + [1]
    for n in range(p + 1, nmax + 1):
        a.append(a[-1] + a[n - p - 1])
    return a


def tiling_diagnostic():
    cases = images = 0
    for p in range(8, 29, 2):
        K = (isqrt(4 * (p + 1) + 1) - 1) // 2
        assert K * K + K <= p + 1
        L = p + 1

        @lru_cache(None)
        def tiles(n):
            if n < 0:
                return ()
            if n == 0:
                return ((),)
            return tuple((0,) + u for u in tiles(n - 1)) + tuple((1,) + u for u in tiles(n - L))

        for t in range(L + K, 3 * L + K + 1):
            found = set()
            for rest in tiles(t - L):
                s = next((j for j, v in enumerate(rest) if v), len(rest))
                for k in range(K):
                    if s >= K:
                        out = (0,) * k + (1,) + rest[k:]
                    else:
                        assert s < len(rest) and rest[s] == 1
                        a = K + s * K + k
                        out = (0,) * a + (1,) + (0,) * (L + s - a) + rest[s + 1:]
                    assert sum(L if v else 1 for v in out) == t
                    assert out not in found
                    found.add(out)
            assert len(found) == K * len(tiles(t - L))
            assert len(found) <= len(tiles(t))
            cases += 1
            images += len(found)
        a = top_sequence(p, 8 * p)
        for n in range(8 * p + 1):
            assert a[n] == remainder_power(p, n)[-1]
        for n in range(2 * p + K, 8 * p):
            assert (K - 1) * a[n + 1] <= K * a[n]
    print(f'PASS {cases} tiling lengths, {images} injective images; exact remainder and ratio checks')


def small_period_diagnostic():
    cases = 0
    for g in (5, 7):
        for branch in (1, 2):
            c = (g - 3) // 2 if branch == 1 else (g - 1) // 2
            for G in product(range(-2, 3), repeat=g):
                if G[c] != 0:
                    continue
                if any(G[s] + G[(2 * c - s) % g] for s in range(g)):
                    continue
                if any(abs(G[s] - G[s - 1]) > 1 for s in range(g)):
                    continue
                J = [G[s] - G[g - 1 - s] for s in range(g)]
                W = []
                for s in range(g - 2):
                    W.append(J[s] + (W[s - 2] if s >= 2 else 0))
                assert all(J[s] == (W[s] if s < len(W) else 0) - (W[s - 2] if 0 <= s - 2 < len(W) else 0) for s in range(g))
                if not any(W):
                    continue
                V = [(-1) ** s * w for s, w in enumerate(W)]
                S = sum(V)
                assert S != 0 and all(S * sum(V[s:]) >= 0 for s in range(len(V)))
                cases += 1
    print(f'PASS {cases} nonzero pure period-5/7 centered ternary profiles, exact suffix signs')


if __name__ == '__main__':
    tiling_diagnostic()
    small_period_diagnostic()
