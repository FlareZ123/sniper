#!/usr/bin/env python3
"""Exact rooted odd-cactus completion counts for the seven witness trees."""
from functools import lru_cache
from itertools import zip_longest
from math import comb

L = ()

def U(x):
    return (x,)

def P(x, y):
    # Nested tuples are canonical unordered rooted tree types.
    return tuple(sorted((x, y)))

@lru_cache(None)
def stats(t):
    if not t:
        return 1, (1,), 1
    if len(t) == 1:
        a, b, n = stats(t[0])
        return a, (a,) + b, n + 1
    assert len(t) == 2
    (a, b, n), (c, e, m) = map(stats, t)
    if t[0] == t[1]:
        x = comb(a + 1, 2) + sum(comb(z + 1, 2) for z in b)
        y = tuple(a * z for z in b)
    else:
        x = a * c + sum(v * w for v, w in zip(b, e))
        y = tuple(v * c + a * w for v, w in zip_longest(b, e, fillvalue=0))
    return x, (0,) + y, n + m + 1

T3 = P(L, L)
T6 = P(L, U(T3))
T9 = P(L, U(T6))
T12 = P(U(T3), U(T6))
T16 = P(T6, T9)
T19 = P(T6, T12)
T36 = P(T16, T19)

EXPECTED = (
    (T3, 3, 2, {1: 1}),
    (T6, 6, 4, {1: 4, 3: 1}),
    (T9, 9, 8, {1: 8, 3: 4, 5: 1}),
    (T12, 12, 20, {1: 16, 3: 12, 5: 2}),
    (T16, 16, 68, {2: 64, 4: 24, 6: 4}),
    (T19, 19, 156, {2: 144, 4: 68, 6: 8}),
    (T36, 36, 21488, {3: 19776, 5: 8368, 7: 1168}),
)
for tree, n, a, b in EXPECTED:
    count, vec, order = stats(tree)
    nonzero = {d: x for d, x in enumerate(vec) if x}
    assert (order, count, nonzero) == (n, a, b)
    assert count**2 <= 2**(n - 1)
    assert sum(x*x for x in vec) <= 2**(n - 1)
    print(n, count, nonzero)
assert P(T16, T19) == P(T19, T16)
assert 21488**3 > 2**37
print("PASS exact seven-tree counts and strict entropy separation")
