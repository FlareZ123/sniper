"""Exact recurrence and endpoint-cone diagnostics for alternating path posets.
Run: python3 zigzag_cap95.py 200
All calculations use Python integers; no LP or floating-point signs.
"""
from itertools import accumulate
from math import comb, factorial
import sys


def values(N):
    out = [[0] * (n + 1) for n in range(N + 1)]
    out[0] = [1]
    for t in range(1, N + 1):
        x = [1] * t
        for n in range(1, N + 1):
            if n >= t:
                out[n][t] = sum(x)
            if n % 2:
                x = list(accumulate(x))
            else:
                x = list(accumulate(x[::-1]))[::-1]
    return out


def interpolate(v):
    n = len(v) - 1
    c = [0] * (n + 1)
    p = [1]
    f = factorial(n)
    for k in range(n + 1):
        a = v[0] * (f // factorial(k))
        for j, b in enumerate(p):
            c[j] += a * b
        if k == n:
            break
        v = [b - a for a, b in zip(v, v[1:])]
        q = [0] * (k + 2)
        for j, b in enumerate(p):
            q[j] -= k * b
            q[j + 1] += b
        p = q
    return c


def endpoint(c, A):
    n = len(c) - 1
    h = [0] * (n + 1)
    for j, a in enumerate(c):
        a *= A ** j
        if a:
            for k in range(n - j + 1):
                h[j + k] += (-1 if k % 2 else 1) * comb(n - j, k) * a
    return h


def recurrence(F, n):
    """Four times the normalized polynomial from the differential recurrence."""
    v = [0] * (n + 1)
    for i in range(1, n, 2):
        j = n - 1 - i
        if n % 2 and not j % 2:
            continue
        m = 2 * comb(n - 1, i)
        for a, x in enumerate(F[i]):
            for b, y in enumerate(F[j]):
                v[a + b] += m * x * y
                v[a + b + 1] += 2 * m * x * y
    k = (n - 1) if n % 2 else (n - 2)
    l = 4 if n % 2 else 2
    for a, x in enumerate(F[n - 2]):
        v[a] += (n - 1) * k * x
        v[a + 1] += (n - 1) * l * x
    return v


def main(N):
    F = [interpolate(v) for v in values(N)]
    assert F[0] == [1] and F[1] == [0, 1]
    for n in range(2, min(N, 35) + 1):
        assert recurrence(F, n) == [4 * a for a in F[n]], n
    groups = {}
    extra = []
    for n in range(2, N + 1):
        c = F[n]
        # Necessary second coefficient; this also gives A>=1 for n>=2.
        num, den = (n - 1) * c[1], c[2]
        low = max(1, (num + den - 1) // den)
        A = low
        while min(endpoint(c, A)) < 0:
            A += 1
        assert A <= max(1, n // 2 - 1), (n, A)
        if A != low:
            extra.append((n, low, A))
        groups.setdefault(A, []).append(n)
    print('Exact recurrence checks:', min(N, 35) - 1)
    print('Integer cap tests:', N - 1)
    print('Cap > second-coefficient ceiling:', extra)
    print('Cap ranges:', [(a, min(ns), max(ns), len(ns)) for a, ns in groups.items()])
    print('Note: ranges need not be contiguous; exact tested sizes are 2..N.')


if __name__ == '__main__':
    main(int(sys.argv[1]) if len(sys.argv) > 1 else 200)
