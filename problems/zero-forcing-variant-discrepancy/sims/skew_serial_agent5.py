#!/usr/bin/env python3
"""Independent simultaneous skew-forcing diagnostic for serial clique modules."""
from itertools import combinations
from math import isqrt


def graph(rs):
    m = len(rs)
    assert m >= 1 and all(r >= 0 for r in rs)
    edges = list(combinations(range(m + 3), 2))
    fast = list(range(m + 1))
    slow = [0]
    expected = []
    n = m + 3
    for i, r in enumerate(rs):
        x = list(range(n, n + 8))
        w = list(range(n + 8, n + 8 + 2 * r))
        n += 8 + 2 * r
        edges += [(x[u], x[v]) for u, v in [(0, 1), (0, 2), (0, 3), (0, 7), (1, 5), (1, 6), (4, 5), (6, 7)]]
        path = [x[3], *w, x[4]]
        edges += list(zip(path, path[1:]))
        edges += [(i, x[0]), (i, x[2]), (i + 1, x[7])]
        slow.append(x[2])
        expected += [1 << v for v in [x[0], *w[::2], x[4], x[1], x[7], x[3], *w[1::2], x[5], x[6], i + 1]]
    expected.append((1 << (m + 1)) | (1 << (m + 2)))
    a = [0] * n
    for u, v in edges:
        a[u] |= 1 << v
        a[v] |= 1 << u
    return a, fast, slow, expected


def trace(a, seeds):
    w = ((1 << len(a)) - 1) ^ sum(1 << v for v in seeds)
    out = []
    while w:
        targets = 0
        for row in a:
            y = row & w
            if y and not y & (y - 1):
                targets |= y
        if not targets:
            return None
        out.append(targets)
        w ^= targets
    return out


def params(n):
    best = None
    for m in range(1, (n - 3) // 9 + 1):
        a = n - 9 * m - 3
        if a % 2:
            continue
        q, b = divmod(a // 2, m)
        rs = [q + 1] * b + [q] * (m - b)
        deficit = m + max(rs) + 7
        if best is None or deficit < best[0]:
            best = (deficit, rs)
    return best


def test(rs):
    a, f, s, expected = graph(rs)
    assert len(a) == 9 * len(rs) + 3 + 2 * sum(rs)
    assert trace(a, s) == expected
    assert len(expected) == len(a) - len(s) - 1
    assert len(trace(a, f)) <= max(rs) + 5
    return len(a), len(s), len(expected), len(trace(a, f))


if __name__ == '__main__':
    checks = 0
    for m in range(1, 13):
        for r in range(16):
            test([r] * m)
            checks += 1
    for n in range(50, 201):
        d, rs = params(n)
        assert (d + 1) ** 2 < 4 * n
        test(rs)
        checks += 1
    for rs in ([30, 0, 1, 17], [40] * 25, [0] * 40):
        test(rs)
        checks += 1
    print('serial and fast schedules:', checks, 'PASS')
    for n in range(50, 10001):
        d, rs = params(n)
        assert (d + 1) ** 2 < 4 * n
    print('order arithmetic 50..10000 PASS')
    a, f, s, _ = graph([0])
    k = len(s)
    assert all(trace(a, z) is None for j in range(k) for z in combinations(range(len(a)), j))
    print('order-12 seed minimum exhaustive PASS; general minimum proved by skew nullity')
