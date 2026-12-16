"""Exact checks of d(K_n) <= n-2 for n=4q+2 and n=4q+3, q >= 1.

No optimization or floating-point arithmetic is used.  The general proof is in
clique_rank_one_construction_agent71.md; this is its reproducible construction.
"""

import json


def matrix(n):
    return [[0 for _ in range(n)] for _ in range(n)]


def multiply(a, b):
    n = len(a)
    return [[sum(a[i][k] * b[k][j] for k in range(n))
             for j in range(n)] for i in range(n)]


def construct(q):
    assert isinstance(q, int) and q >= 1
    t = 2 * q
    f, g, h = matrix(t), matrix(t), matrix(t)
    for i in range(q):
        for j in range(q):
            f[i][q+j] = f[q+j][i] = int(i <= j)
            g[i][q+j] = g[q+j][i] = int(j == (i-1) % q)
            h[i][q+j] = h[q+j][i] = int(i == j) + int(i == 0 and j == q-1)

    pairs = []
    red_labels = []
    mate_labels = []
    for i in range(t):
        for j in range(i+1, t):
            for _ in range(h[i][j]):
                x = len(red_labels)
                pairs.append((x, x+1))
                red_labels.extend((i, j))
                mate_labels.extend((j, i))
    m = len(red_labels)
    n = m + t
    b, c = matrix(n), matrix(n)
    matching = matrix(m)
    for x, y in pairs:
        b[x][y] = b[y][x] = matching[x][y] = matching[y][x] = 1
    for x in range(m):
        a = red_labels[x]
        b[x][m+a] = b[m+a][x] = 1
        for j in range(t):
            c[x][m+j] = c[m+j][x] = 1 - f[mate_labels[x]][j]
    for x in range(m):
        for y in range(m):
            c[x][y] = f[mate_labels[x]][mate_labels[y]] - matching[x][y]
    for i in range(t):
        for j in range(t):
            b[m+i][m+j], c[m+i][m+j] = g[i][j], f[i][j]
    return b, c, m, f, g, h


def verify(q):
    b, c, m, f, g, h = construct(q)
    n, t = len(b), len(f)
    assert n == 4*q+2 and m == 2*q+2 and t == 2*q
    for factor in (b, c):
        assert all(factor[i][i] == 0 for i in range(n))
        assert all(factor[i][j] in (0, 1) and factor[i][j] == factor[j][i]
                   for i in range(n) for j in range(n))
    difference = [[h[i][j]-g[i][j] for j in range(t)] for i in range(t)]
    assert multiply(f, difference) == [[int(i == j) for j in range(t)] for i in range(t)]
    product = multiply(b, c)
    special = {0, t-1}
    errors = []
    for i in range(n):
        for j in range(n):
            actual = product[i][j] - int(i != j)
            expected = int(i >= m and j >= m and i-m in special)
            assert actual == expected, (q, i, j, actual, expected)
            if actual:
                errors.append((i, j))
    assert len(errors) == 4*q == n-2
    return {"q": q, "n": n, "ordered_errors": len(errors),
            "dirty_vertices": t, "dirty_rows": 2,
            "max_product": max(map(max, product))}


def verify_odd_extension(q):
    b, c, m, f, g, h = construct(q)
    old_n, t = len(b), len(f)
    special = {m, m+t-1}
    core = set(range(m, old_n))
    b = [row + [int(i in special)] for i, row in enumerate(b)]
    c = [row + [int(i in core)] for i, row in enumerate(c)]
    b.append([int(i in special) for i in range(old_n)] + [0])
    c.append([int(i in core) for i in range(old_n)] + [0])
    n = old_n + 1
    for factor in (b, c):
        assert all(factor[i][i] == 0 for i in range(n))
        assert all(factor[i][j] in (0, 1) and factor[i][j] == factor[j][i]
                   for i in range(n) for j in range(n))
    product = multiply(b, c)
    count = 0
    for i in range(n):
        for j in range(n):
            expected = 2 if (i in special and j in core) or i == j == old_n else 0
            actual = product[i][j] - int(i != j)
            assert actual == expected, (q, i, j, actual, expected)
            count += int(actual != 0)
    assert n == 4*q+3 and count == 4*q+1 == n-2
    return {"q": q, "n": n, "ordered_errors": count,
            "dirty_vertices": t+1, "dirty_rows": 3,
            "max_product": max(map(max, product))}


if __name__ == "__main__":
    even_results = [verify(q) for q in range(1, 21)]
    odd_results = [verify_odd_extension(q) for q in range(1, 21)]
    print(json.dumps({"status": "PASS", "even_cases": even_results,
                      "odd_cases": odd_results}, indent=2))
