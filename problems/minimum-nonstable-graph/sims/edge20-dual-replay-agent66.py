#!/usr/bin/env python3
"""Exact replay of sparse dual certificates. Python standard library only.

Usage: python3 edge20_cert_replay.py PART1 PART2 OUTPUT_DIR
Writes validated n-r.cuts files; no floating point or LP solver is used.
All rows are independently generated from the graph counting model.
"""
import base64
import math
import sys
import zlib
from collections import defaultdict
from fractions import Fraction
from pathlib import Path


def C(n, k):
    return math.comb(n, k) if 0 <= k <= n else 0


def kk(a, k):
    b = 0
    for j in range(k, 0, -1):
        if not a:
            break
        t = j
        while C(t + 1, j) <= a:
            t += 1
        a -= C(t, j)
        b += C(t, j + 1)
    return b


def exterior(t, e, r):
    L = [1, t, C(t, 2) - e]
    U = L.copy()
    for j in range(3, r + 1):
        U.append(min(C(t, j), kk(U[-1], j - 1)))
        k, prev, cur = j - 1, U[j - 2], L[j - 1]
        d = (k * k - 1) * prev
        rec = max(0, (k * k * cur * cur - t * prev * cur + d - 1) // d) if d else 0
        L.append(max(C(t, j) - e * C(t - 2, j - 2), rec))
    return L, U


def model(n, r, e):
    t, H, W = n - r, (n - r) * r - 20 + e, 20 - e - (n - r)
    assert 0 <= e <= min(C(t, 2), 20 - t, 20 - r)
    X = [(j, h) for j in range(1, min(t, r) + 1) for h in range(r - j + 1)]
    Y = [(l, d) for l in range(1, r + 1) for d in range(min(t - 1, r - l + e) + 1)]
    N = len(X) + len(Y)
    xi = {x: i for i, x in enumerate(X)}
    yi = {y: i + len(X) for i, y in enumerate(Y)}
    B, b, E, d = [], [], [], []

    def vec(x=None, y=None):
        z = [0] * N
        for k, v in (x or {}).items():
            z[xi[k]] = v
        for k, v in (y or {}).items():
            z[yi[k]] = v
        return z

    def add(z, v, eq=False):
        (E if eq else B).append(z)
        (d if eq else b).append(v)

    L, U = exterior(t, e, r)
    for j in range(1, min(t, r) + 1):
        z = vec({(k, h): 1 for k, h in X if k == j})
        if L[j] == U[j]:
            add(z, L[j], True)
        else:
            add(z, U[j]); add([-x for x in z], -L[j])
        z = vec({(k, h): h for k, h in X if k == j})
        if j == 1:
            add(z, H, True)
        else:
            add(z, H * C(t - 1, j - 1) // j)
            add(vec({(k, h): r - j - h for k, h in X if k == j}), W * C(t - 1, j - 1))
    for j in range(1, min(t, r)):
        for h in range(r - j):
            add(vec({(k, u): (j + 1 if k == j + 1 else -(t - j))
                     for k, u in X if k in (j, j + 1) and u >= h}), 0)
    for l in range(1, r + 1):
        add(vec(y={(k, u): 1 for k, u in Y if k == l}), C(r, l), True)
        add(vec(x={(k, h): -C(h, l) for k, h in X if k == 1},
                y={(k, u): u for k, u in Y if k == l}), 0, True)
        for j in range(2, min(t, r) + 1):
            xx = {(k, h): C(h, l) for k, h in X if k == j}
            yy = {(k, u): -C(u, j) for k, u in Y if k == l}
            add(vec(xx, yy), 0, e == 0)
            if e:
                add(vec({k: -v for k, v in xx.items()},
                        {(k, u): max(0, C(u, j) - e * C(u - 2, j - 2))
                         for k, u in Y if k == l}), 0)
    for l in range(1, r):
        for d0 in range(t):
            add(vec(y={(k, u): (l + 1 if k == l + 1 else -(r - l))
                       for k, u in Y if k in (l, l + 1) and u >= d0}), 0)
    A = [vec({(j, h): C(h, k - j) for j, h in X}) for k in range(3, r + 1)]
    ub = [C(t, j) for j, h in X] + [C(r, l) for l, d0 in Y]
    return B, b, E, d, A, ub


def solve_square(mat, rhs):
    """Solve a nonsingular integer system over the rationals."""
    q = len(rhs)
    assert len(mat) == q and all(len(row) == q for row in mat)
    a = [[Fraction(x) for x in row] + [Fraction(y)] for row, y in zip(mat, rhs)]
    for k in range(q):
        p = next(i for i in range(k, q) if a[i][k])
        a[k], a[p] = a[p], a[k]
        z = a[k][k]
        a[k] = [x / z for x in a[k]]
        for i in range(k + 1, q):
            z = a[i][k]
            if z:
                a[i] = [x - z * y for x, y in zip(a[i], a[k])]
    x = [Fraction(0)] * q
    for k in range(q - 1, -1, -1):
        x[k] = a[k][-1] - sum(a[k][j] * x[j] for j in range(k + 1, q))
    assert all(sum(a * b for a, b in zip(row, x)) == y for row, y in zip(mat, rhs))
    return x


def validate(n, r, e, row):
    B, b, E, d, A, ub = model(n, r, e)
    N = len(ub)
    if row[-1] == 'raw':
        lam, ui, uv, vi, vv, L, expected, _ = row
        assert len(ui) == len(uv) and len(vi) == len(vv)
        u, v = list(zip(ui, uv)), list(zip(vi, vv))
    else:
        L, ui, vi, cols, expected = row
        assert len(cols) == len(ui) + len(vi)
        assert all(0 <= j < N for j in cols)
        D = [B[i] for i in ui] + [E[i] for i in vi]
        rhs = [sum(L[k] * A[k][j] for k in range(r - 2)) for j in cols]
        x = solve_square([[row[j] for row in D] for j in cols], rhs)
        den = math.lcm(*(z.denominator for z in x))
        lam = [a * den for a in L]
        u = [(i, int(z * den)) for i, z in zip(ui, x)]
        v = [(i, int(z * den)) for i, z in zip(vi, x[len(ui):])]
    assert len(lam) == len(L) == r - 2
    assert len(set(ui)) == len(ui) and len(set(vi)) == len(vi)
    assert all(0 <= i < len(b) and z >= 0 for i, z in u)
    assert all(0 <= i < len(d) for i, z in v)
    g = math.gcd(*lam)
    assert g > 0 and [a // g for a in lam] == L
    # Deficit correction makes the certificate valid even when it is not dual feasible.
    deficit = [max(0, sum(lam[k] * A[k][j] for k in range(r - 2))
                      - sum(z * B[i][j] for i, z in u)
                      - sum(z * E[i][j] for i, z in v)) for j in range(N)]
    value = sum(z * b[i] for i, z in u) + sum(z * d[i] for i, z in v)
    value += sum(a * b for a, b in zip(deficit, ub))
    value += sum(lam[k] * C(r, k + 3) for k in range(r - 2))
    assert value // g == expected, (n, r, e, L, expected, value // g)
    assert all(abs(x) <= 10**9 for x in L) and abs(expected) < 2**60
    return L, expected


def decode(data):
    a = zlib.decompress(base64.b64decode(data, validate=True))
    pos = 0
    def u():
        nonlocal pos
        x = shift = 0
        while True:
            z = a[pos]; pos += 1
            x |= (z & 127) << shift
            if z < 128:
                return x
            shift += 7
            assert shift < 2048
    def s():
        z = u()
        return z // 2 if not z % 2 else -1 - z // 2
    def arr(signed=False, delta=False):
        ans, last = [], 0
        for _ in range(u()):
            x = s() if signed else u()
            if delta:
                x += last; last = x
            ans.append(x)
        return ans
    for _ in range(u()):
        n, r, e, raw = u(), u(), u(), u()
        assert raw in (0, 1)
        if raw:
            row = [arr(True), arr(delta=True), arr(True), arr(delta=True), arr(True), arr(True), s(), 'raw']
        else:
            row = [arr(True), arr(delta=True), arr(delta=True), arr(delta=True), s()]
        yield n, r, e, row
    assert pos == len(a)


def main():
    assert len(sys.argv) >= 3
    data = b''.join(Path(p).read_bytes().strip() for p in sys.argv[1:-1])
    output = Path(sys.argv[-1]); output.mkdir(parents=True, exist_ok=True)
    grouped = defaultdict(list); count = 0
    for n, r, e, row in decode(data):
        L, B = validate(n, r, e, row)
        grouped[n, r].append(' '.join(map(str, [e] + L + [B])))
        count += 1
    assert count == 284, count
    for (n, r), lines in sorted(grouped.items()):
        (output / f'{n}-{r}.cuts').write_text('\n'.join(lines) + '\n')
        print(n, r, len(lines))
    print('EXACT CERTIFICATES VALIDATED', count)


if __name__ == '__main__':
    main()
