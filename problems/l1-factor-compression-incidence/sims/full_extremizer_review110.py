#!/usr/bin/env python3
"""Exact rational regressions for the frozen Agent 59 extremizer theorem."""
from fractions import Fraction as F
from itertools import combinations, product

def e(n, i):
    return [F(k == i) for k in range(n)]

def dot(x, y):
    return sum((a * b for a, b in zip(x, y)), F(0))

def l1(x):
    return sum((abs(a) for a in x), F(0))

def verify_product(x, y, u, v):
    lhs = [[sum((x[k][i] * y[k][j] for k in range(len(x))), F(0))
            for j in range(len(y[0]))] for i in range(len(x[0]))]
    rhs = [[sum((u[k][i] * v[k][j] for k in range(len(u))), F(0))
            for j in range(len(v[0]))] for i in range(len(u[0]))]
    assert lhs == rhs

def double_hub(x, y, i, j):
    n = len(x)
    u = [[(x[i][t] - x[j][t]) / 2 for t in range(len(x[i]))]]
    v = [[a - b for a, b in zip(y[i], y[j])]]
    for k in range(n):
        if k not in (i, j):
            u.append([x[k][t] - (x[i][t] + x[j][t]) / 2 for t in range(len(x[k]))])
            v.append(y[k])
    return u, v

def cut_bridge(x, y, s, i, j):
    n = len(x)
    sy = [sum((y[k][t] for k in s), F(0)) for t in range(len(y[0]))]
    u, v = [[a - b for a, b in zip(x[i], x[j])]], [sy]
    for k in range(n):
        if k in (i, j):
            continue
        h = i if k in s else j
        u.append([a - b for a, b in zip(x[k], x[h])])
        v.append(y[k])
    return u, v

def incidence_norm(f):
    return sum((abs(f[i] - f[j]) for i in range(len(f)) for j in range(i + 1, len(f))), F(0))

def check_bases():
    for n in range(3, 13):
        for h in range(n):
            u = [[a - b for a, b in zip(e(n, k), e(n, h))] for k in range(n) if k != h]
            f = [e(n, k) for k in range(n) if k != h]
            assert all(dot(f[i], u[j]) == F(i == j) for i in range(n - 1) for j in range(n - 1))
            assert sum(map(l1, u)) == 2 * (n - 1)
            assert sum(map(incidence_norm, f)) == (n - 1) ** 2
        for i, j in combinations(range(n), 2):
            for den in (2, 3, 5, 7):
                for num in range(1, den):
                    a, b = F(num, den), F(den - num, den)
                    u = [[a0 - b0 for a0, b0 in zip(e(n, i), e(n, j))]]
                    f = [[a * a0 - b * b0 for a0, b0 in zip(e(n, i), e(n, j))]]
                    for k in range(n):
                        if k not in (i, j):
                            u.append([e(n, k)[t] - b * e(n, i)[t] - a * e(n, j)[t] for t in range(n)])
                            f.append(e(n, k))
                    assert all(dot(f[p], u[q]) == F(p == q) for p in range(n - 1) for q in range(n - 1))
                    assert sum(map(l1, u)) == 2 * (n - 1)
                    assert sum(map(incidence_norm, f)) == (n - 1) ** 2

def check_identities():
    vals = (-2, -1, 0, 1, 2)
    vecs = [list(v) for v in product(vals, repeat=3)]
    count = 0
    for n in range(3, 7):
        for i, j in combinations(range(n), 2):
            for seed in range(60):
                x = [vecs[(seed * (k + 3) + 7 * k) % len(vecs)] for k in range(n)]
                y = [vecs[(seed * (2 * k + 1) + 11 * k) % len(vecs)] for k in range(n - 1)]
                y.append([-sum(row[t] for row in y) for t in range(3)])
                u, v = double_hub(x, y, i, j)
                verify_product(x, y, u, v)
                count += 1
                for mask in range(1, (1 << n) - 1):
                    s = {k for k in range(n) if (mask >> k) & 1}
                    u, v = cut_bridge(x, y, s, min(s), next(k for k in range(n) if k not in s))
                    verify_product(x, y, u, v)
                    count += 1
    return count

def connected(n, edges):
    seen = {0}
    while True:
        nxt = seen | {b for a, b in edges if a in seen} | {a for a, b in edges if b in seen}
        if nxt == seen:
            return len(seen) == n
        seen = nxt

def graph_profile(n, edges):
    deg = [0] * n
    for a, b in edges:
        deg[a] += 1
        deg[b] += 1
    cuts = [sum(1 for a, b in edges if ((mask >> a) & 1) != ((mask >> b) & 1))
            for mask in range(1, 1 << (n - 1))]
    return deg, min(cuts)

def check_graphs():
    count = 0
    for n in (3, 4, 5):
        all_edges = list(combinations(range(n), 2))
        for mask in range(1, 1 << len(all_edges)):
            edges = [edge for k, edge in enumerate(all_edges) if (mask >> k) & 1]
            if not connected(n, edges):
                continue
            deg, lam = graph_profile(n, edges)
            m, avg = len(edges), F(2 * len(edges), n)
            target = 2 * (n - 1) ** 2 * avg
            star = 2 * (n - 1) * (2 * m - max(deg))
            if len(set(deg)) > 1:
                assert max(deg) > avg and star < target
            elif lam < deg[0]:
                d = deg[0]
                residual = (2 * n - 3) * d - lam
                assert residual > 0 and residual ** 2 > 4 * (n - 2) ** 2 * lam * d
            else:
                assert lam == deg[0]
            count += 1
    return count

if __name__ == "__main__":
    check_bases()
    print("PASS: star/two-hub dual bases and exact L1 budgets, n=3..12")
    print(f"PASS: {check_identities()} exact double-hub/cut-bridge identities")
    print(f"PASS: {check_graphs()} connected simple graphs on 3, 4 and 5 vertices")
