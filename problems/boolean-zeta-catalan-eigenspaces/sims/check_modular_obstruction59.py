#!/usr/bin/env python3
"""Exact modular certificates for the positive-reversal eigenvalue-three block.

The integer matrix is the restriction of H_m-3I to J-even homogeneous
forms of odd degree m. No third-party packages are used.

For p=5, compute the Bockstein map
    ker(A mod p) -> coker(A mod p), v |-> [A v / p].
If this map is injective, A has no rational kernel: a primitive integral
kernel vector would give a nonzero class in its kernel. The script also
checks invertibility modulo the least prime strictly larger than m. These
are exact finite certificates only; they do not prove an all-degree theorem.
"""
from math import comb
import argparse


def h_entry(m, i, j):
    return ((comb(j, i) if i <= j else 0)
            + (comb(m - j, m - i) if i >= j else 0))


def positive_block(m):
    assert m >= 1 and m % 2 == 1
    d = (m + 1) // 2
    return [[h_entry(m, i, j)
             + (h_entry(m, i, m - j) if j != m - j else 0)
             - (3 if i == j else 0)
             for j in range(d)] for i in range(d)]


def rref(a, p):
    a = [[x % p for x in row] for row in a]
    nr = len(a)
    nc = len(a[0]) if nr else 0
    pivots = []
    r = 0
    for c in range(nc):
        q = next((i for i in range(r, nr) if a[i][c]), None)
        if q is None:
            continue
        a[r], a[q] = a[q], a[r]
        inv = pow(a[r][c], -1, p)
        a[r] = [(x * inv) % p for x in a[r]]
        for i in range(nr):
            if i != r and a[i][c]:
                t = a[i][c]
                a[i] = [(x - t * y) % p for x, y in zip(a[i], a[r])]
        pivots.append(c)
        r += 1
        if r == nr:
            break
    return a, pivots


def nullspace(a, p):
    reduced, pivots = rref(a, p)
    n = len(a[0]) if a else 0
    free = [j for j in range(n) if j not in pivots]
    basis = []
    for f in free:
        v = [0] * n
        v[f] = 1
        for i, c in enumerate(pivots):
            v[c] = (-reduced[i][f]) % p
        basis.append(v)
    return basis


def rank(a, p):
    return len(rref(a, p)[1])


def bockstein_rank(a, p=5):
    n = len(a)
    right = nullspace(a, p)
    left = nullspace([list(col) for col in zip(*a)], p)
    assert len(right) == len(left)
    columns = []
    for v in right:
        av = [sum(a[i][j] * v[j] for j in range(n)) for i in range(n)]
        assert all(x % p == 0 for x in av)
        q = [(x // p) % p for x in av]
        columns.append([sum(left[t][i] * q[i] for i in range(n)) % p
                        for t in range(len(left))])
    matrix = [[columns[j][i] for j in range(len(columns))]
              for i in range(len(left))]
    return len(right), rank(matrix, p)


def determinant_mod(a, p):
    a = [[x % p for x in row] for row in a]
    n = len(a)
    det = 1
    for c in range(n):
        q = next((i for i in range(c, n) if a[i][c]), None)
        if q is None:
            return 0
        if q != c:
            a[c], a[q] = a[q], a[c]
            det = -det
        pivot = a[c][c]
        det = det * pivot % p
        inv = pow(pivot, -1, p)
        for i in range(c + 1, n):
            t = a[i][c] * inv % p
            if t:
                a[i][c + 1:] = [(x - t * y) % p
                                 for x, y in zip(a[i][c + 1:], a[c][c + 1:])]
    return det % p


def is_prime(n):
    if n < 2:
        return False
    if n % 2 == 0:
        return n == 2
    d = 3
    while d * d <= n:
        if n % d == 0:
            return False
        d += 2
    return True


def next_prime(m):
    p = m + 1
    while not is_prime(p):
        p += 1
    return p


def expected_mod5_nullity(m):
    # The six free F_5[D,E]-module generators from mod5-eigenmodule-agent59.md.
    generators = ((1, 1), (5, 1), (9, 1), (13, 1), (15, -1), (17, 1))
    total = 0
    for degree, sign in generators:
        for a in range((m - degree) // 6 + 1):
            rem = m - degree - 6 * a
            if rem >= 0 and rem % 20 == 0 and sign * (-1 if a % 2 else 1) == 1:
                total += 1
    return total


def run(max_degree):
    assert max_degree >= 9
    checked = 0
    bockstein_degrees = []
    witnesses = []
    for m in range(9, max_degree + 1, 4):
        a = positive_block(m)
        nullity, beta_rank = bockstein_rank(a, 5)
        expected = expected_mod5_nullity(m)
        assert nullity == expected, (m, nullity, expected)
        p = next_prime(m)
        det = determinant_mod(a, p)
        assert det != 0, (m, p, det)
        witnesses.append((m, p, det))
        if m % 20 == 9:
            assert beta_rank == nullity, (m, beta_rank, nullity)
            bockstein_degrees.append(m)
        checked += 1
    print(f"positive-reversal block: {checked} odd degrees m=9 mod 4 through {max_degree}")
    print("least-prime-above-m determinant certificates: all nonzero")
    print("mod-5 nullities: all match the six-generator graded-module formula")
    print("injective mod-25 Bockstein degrees:", ", ".join(map(str, bockstein_degrees)))
    print("Bockstein injectivity excludes rational kernel in each listed degree.")
    print("Prime-above-degree witnesses (m, p, determinant mod p):")
    for row in witnesses:
        print(*row)
    print("Finite certificates only; no all-degree claim.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--max-degree", type=int, default=509)
    run(parser.parse_args().max_degree)
