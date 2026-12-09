"""Exact corner-distance histogram via packed integer convolutions.

No numerical FFT, modular truncation, or external dependencies.  -1 = infinity.
Run `python corner_distance_convolution_agent1.py 25 50 70` to compare
against an independently written direct transition and print larger outputs.
"""
from collections import Counter, defaultdict
from itertools import permutations
from math import comb, factorial
import sys
import time


def convolution(a, b):
    """Ordinary nonnegative integer polynomial convolution, carry-free."""
    if not a or not b:
        return []
    size = len(a) + len(b) - 1
    ma, mb = max(a), max(b)
    if not ma or not mb:
        return [0] * size
    bits = ma.bit_length() + mb.bit_length() + (min(len(a), len(b)) - 1).bit_length()
    width = max(1, (bits + 7) // 8)
    def pack(v):
        return int.from_bytes(b''.join(x.to_bytes(width, 'little') for x in v), 'little')
    raw = (pack(a) * pack(b)).to_bytes(size * width, 'little')
    return [int.from_bytes(raw[i:i + width], 'little') for i in range(0, len(raw), width)]


def binomial_transform(f, q, F):
    """Output g[p]=sum_a f[a] K(a,p) for 0<=p<=q, K(0,p)=[p=0]."""
    if not f:
        return [0] * (q + 1)
    M = max(f)
    if M == 0:
        return [f.get(0, 0)] + [0] * q
    scale = F[M - 1]
    a = [f.get(M - i, 0) * (scale // F[M - i - 1]) for i in range(M)]
    c = convolution(a, F[:M + q])
    result = []
    for p in range(q + 1):
        w, r = divmod(c[M - 1 + p], scale * F[p])
        assert r == 0
        result.append(w)
    result[0] += f.get(0, 0)
    return result


def convolved_distance(n):
    if n == 1:
        return {0: 1}
    F = [factorial(i) for i in range(n + 1)]
    inverse = [F[n] // f for f in F]
    D = Counter({-1: F[n - 1]})
    cur = {(2, x, y): 1 for x in range(2, n + 1) for y in range(2, n + 1)}
    d = 0
    while cur:
        groups = defaultdict(dict)
        for (m, x, y), w in cur.items():
            if x == n or y == n:
                D[d] += w * F[n - m]
            elif m == x == y:
                D[-1] += w * F[n - m]
            else:
                groups[x, y][m] = w * F[x - m] * F[y - m]
        # B[u][b][a] is the aggregate before the two binomial transforms.
        B = defaultdict(lambda: defaultdict(dict))
        for (x, y), v in groups.items():
            tmax = min(x, y)
            c = convolution([v.get(m, 0) for m in range(tmax + 1)], inverse[:tmax + 1])
            for t in range(max(0, x + y - n), tmax + 1):
                w, r = divmod(c[t], F[n])
                assert r == 0
                if w:
                    u = x + y - t
                    B[u][u - y][u - x] = w
        nxt = {}
        for u, by_b in B.items():
            q = n - u
            by_p = [dict() for _ in range(q + 1)]
            for b, f in by_b.items():
                for p, w in enumerate(binomial_transform(f, q, F)):
                    if w:
                        by_p[p][b] = w
            for p, f in enumerate(by_p):
                for r, w in enumerate(binomial_transform(f, q, F)):
                    if w:
                        nxt[u, u + p, u + r] = w
        cur = nxt
        d += 1
    assert sum(D.values()) == F[n]
    return dict(D)


def direct_distance(n):
    """Straight exact transition, with no convolution and no shared transform."""
    if n == 1:
        return {0: 1}
    F = [factorial(i) for i in range(n + 1)]
    hist = Counter({-1: F[n - 1]})
    cur = {(2, x, y): 1 for x in range(2, n + 1) for y in range(2, n + 1)}
    d = 0
    def maxima(U, a):
        if a == 0:
            return [(0, 1)]
        return [(delta, comb(delta - 1, a - 1)) for delta in range(a, U + 1)]
    while cur:
        nxt = defaultdict(int)
        for (m, x, y), w in cur.items():
            if x == n or y == n:
                hist[d] += w * F[n - m]
            elif x == y == m:
                hist[-1] += w * F[n - m]
            else:
                R, C = x - m, y - m
                for z in range(max(0, R + C - (n - m)), min(R, C) + 1):
                    a, b = C - z, R - z
                    mm = m + R + C - z
                    w0 = w * comb(R, z) * comb(C, z) * F[z] * F[a] * F[b]
                    for dx, wx in maxima(n - x, a):
                        for dy, wy in maxima(n - y, b):
                            nxt[mm, x + dx, y + dy] += w0 * wx * wy
        cur = nxt
        d += 1
    return dict(hist)


def literal_distance(p):
    """Independent graph BFS from the two minimum corners to the maxima."""
    n = len(p)
    seen = {0, p.index(1)}
    B = {n - 1, p.index(n)}
    d = 0
    while not (seen & B):
        more = {i for i in range(n) if any((i - j) * (p[i] - p[j]) < 0 for j in seen)} - seen
        if not more:
            return -1
        seen |= more
        d += 1
    return d


def test_transform():
    import random
    rng = random.Random(20261205)
    F = [factorial(i) for i in range(100)]
    for _ in range(500):
        M, q = rng.randrange(1, 45), rng.randrange(0, 45)
        f = {a: rng.randrange(10**60) for a in range(M + 1) if rng.random() < 0.6}
        expect = [sum(w * ((p == 0) if a == 0 else comb(a + p - 1, p)) for a, w in f.items()) for p in range(q + 1)]
        assert binomial_transform(f, q, F) == expect
    print('PASS 500 sparse exact binomial transforms', flush=True)


if __name__ == '__main__':
    test_transform()
    N = int(sys.argv[1]) if len(sys.argv) > 1 else 25
    for n in range(1, N + 1):
        t = time.perf_counter()
        h = convolved_distance(n)
        elapsed = time.perf_counter() - t
        assert h == direct_distance(n), (n, h, direct_distance(n))
        if n <= 8:
            assert h == Counter(literal_distance(p) for p in permutations(range(1, n + 1)))
        print('PASS', n, 'convolved seconds', round(elapsed, 4), flush=True)
    for n in map(int, sys.argv[2:]):
        t = time.perf_counter()
        h = convolved_distance(n)
        print(n, 'seconds', round(time.perf_counter() - t, 3), 'distance', h, flush=True)
