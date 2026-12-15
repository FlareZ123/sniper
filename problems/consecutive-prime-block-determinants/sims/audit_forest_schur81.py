#!/usr/bin/env python3
"""Exhaustive exact audit of the high-forest path-sum Schur identity."""
from fractions import Fraction


def det(a):
    n = len(a)
    if n == 0:
        return 1
    a = [[Fraction(x) for x in row] for row in a]
    sign = 1
    for k in range(n):
        pivot = next((i for i in range(k, n) if a[i][k]), None)
        if pivot is None:
            return 0
        if pivot != k:
            a[k], a[pivot] = a[pivot], a[k]
            sign = -sign
        q = a[k][k]
        sign *= q
        for j in range(k + 1, n):
            a[k][j] /= q
        for i in range(k + 1, n):
            q = a[i][k]
            for j in range(k + 1, n):
                a[i][j] -= q * a[k][j]
    assert sign.denominator == 1
    return sign.numerator


def audit(low_n, high_n):
    n = low_n + high_n
    high = range(low_n, n)
    edges = []
    for u in range(n):
        for v in range(n):
            if u == v:
                continue
            if u < low_n and v < low_n:
                edges.append((u, v))
            elif u < low_n <= v:
                edges.append((u, v))
            elif low_n <= u < v:
                edges.append((u, v))
            elif low_n <= u and v < low_n:
                edges.append((u, v))
    checked = 0
    for mask in range(1 << len(edges)):
        e = [edges[i] for i in range(len(edges)) if mask >> i & 1]
        inc = {v: [] for v in range(n)}
        out = {u: [] for u in range(n)}
        for u, v in e:
            inc[v].append(u)
            out[u].append(v)
        if any(len(inc[v]) > 1 for v in high):
            continue
        m = [[int(i == j) for j in range(n)] for i in range(n)]
        for u, v in e:
            m[u][v] += 1
        root, depth = {}, {}
        for y in high:
            parent = inc[y][0] if inc[y] else None
            if parent is None:
                root[y], depth[y] = None, 0
            elif parent < low_n:
                root[y], depth[y] = parent, 1
            else:
                root[y] = root[parent]
                depth[y] = depth[parent] + 1 if root[y] is not None else 0
        k = [[int(i == j) for j in range(low_n)] for i in range(low_n)]
        for u, v in e:
            if u < low_n and v < low_n:
                k[u][v] += 1
        for y in high:
            if root[y] is not None:
                sign = -1 if depth[y] % 2 else 1
                for v in out[y]:
                    if v < low_n:
                        k[root[y]][v] += sign
        assert det(m) == det(k), (low_n, high_n, e, m, k)
        checked += 1
    return checked


if __name__ == "__main__":
    total = 0
    for low, high in [(1, 1), (1, 2), (1, 3), (1, 4),
                      (2, 1), (2, 2), (2, 3), (3, 1), (3, 2)]:
        count = audit(low, high)
        total += count
        print(f"low={low} high={high}: {count} exact instances PASS")
    print(f"TOTAL: {total} exact graph instances PASS")
