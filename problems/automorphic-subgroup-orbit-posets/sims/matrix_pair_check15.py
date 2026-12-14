#!/usr/bin/env python3
"""Exact finite modular checks for the matrix-pair marked family.

No subgroup list, float arithmetic, or equal-characteristic approximation is
used.  We solve the actual homomorphism congruences T E = E' U over Z/p^7 and
project all possible solutions onto the leading high-block residue.  The
projection must equal the simultaneous-intertwiner space over F_p.
"""

from __future__ import annotations

import argparse
import itertools
import json
import random
from time import perf_counter


def rank(rows, p):
    a = [[x % p for x in row] for row in rows]
    if not a:
        return 0
    k = 0
    for j in range(len(a[0])):
        pivot = next((i for i in range(k, len(a)) if a[i][j]), None)
        if pivot is None:
            continue
        a[k], a[pivot] = a[pivot], a[k]
        u = pow(a[k][j], -1, p)
        a[k] = [x * u % p for x in a[k]]
        for i in range(len(a)):
            if i != k and a[i][j]:
                t = a[i][j]
                a[i] = [(x - t * y) % p for x, y in zip(a[i], a[k])]
        k += 1
        if k == len(a):
            break
    return k


def nullspace_mod_p(rows, p, ncols):
    a = [[x % p for x in row] for row in rows]
    pivots = []
    k = 0
    for j in range(ncols):
        pivot = next((i for i in range(k, len(a)) if a[i][j]), None)
        if pivot is None:
            continue
        a[k], a[pivot] = a[pivot], a[k]
        u = pow(a[k][j], -1, p)
        a[k] = [x * u % p for x in a[k]]
        for i in range(len(a)):
            if i != k and a[i][j]:
                t = a[i][j]
                a[i] = [(x - t * y) % p for x, y in zip(a[i], a[k])]
        pivots.append(j)
        k += 1
    out = []
    for j in range(ncols):
        if j in pivots:
            continue
        v = [0] * ncols
        v[j] = 1
        for i, t in enumerate(pivots):
            v[t] = -a[i][j] % p
        out.append(v)
    return out


def kernel_residue_basis(rows, p, exponent, selected):
    """Project kernel mod p^exponent to chosen variables mod p.

    Unit row/column operations diagonalize the coefficient matrix modulo
    p^exponent, always choosing a pivot of minimum p-adic valuation.  If a
    pivot is p^e with e<exponent, its transformed kernel coordinate is a
    multiple of p^(exponent-e), hence has residue zero.  Zero columns give
    all possible nonzero residue coordinates.  V tracks only the requested
    rows of the invertible column-operation matrix, modulo p.
    """
    modulus = p**exponent
    a = [[x % modulus for x in row] for row in rows]
    nr, nc = len(a), len(a[0])
    v = [[int(j == i) for j in range(nc)] for i in selected]
    valuations = [exponent] * modulus
    for x in range(1, modulus):
        y, e = x, 0
        while y % p == 0:
            y //= p
            e += 1
        valuations[x] = e
    k = 0
    while k < min(nr, nc):
        best = None
        for i in range(k, nr):
            for j in range(k, nc):
                e = valuations[a[i][j]]
                if e < exponent and (best is None or e < best[0]):
                    best = (e, i, j)
                    if e == 0:
                        break
            if best is not None and best[0] == 0:
                break
        if best is None:
            break
        e, i, j = best
        a[k], a[i] = a[i], a[k]
        if j != k:
            for row in a:
                row[k], row[j] = row[j], row[k]
            for row in v:
                row[k], row[j] = row[j], row[k]
        power = p**e
        unit = (a[k][k] // power) % modulus
        inv = pow(unit, -1, modulus)
        a[k] = [x * inv % modulus for x in a[k]]
        assert a[k][k] == power
        for i in range(k + 1, nr):
            if a[i][k]:
                assert a[i][k] % power == 0
                q = a[i][k] // power
                a[i] = [(x - q * y) % modulus for x, y in zip(a[i], a[k])]
        # Column operations clear the pivot row. They do not change any
        # entry below it because the pivot column is now zero there.
        for j in range(k + 1, nc):
            if a[k][j]:
                assert a[k][j] % power == 0
                q = a[k][j] // power
                for i in range(nr):
                    a[i][j] = (a[i][j] - q * a[i][k]) % modulus
                for row in v:
                    row[j] = (row[j] - q * row[k]) % p
        k += 1
    assert all(a[i][j] == 0 for i in range(k, nr) for j in range(k, nc))
    return [[row[j] for row in v] for j in range(k, nc)], k


def eye(m):
    return [[int(i == j) for j in range(m)] for i in range(m)]


def gamma(a, b):
    m = len(a)
    return [[0] * m + row for row in a] + [e + row for e, row in zip(eye(m), b)]


def generators(p, a, b):
    m = len(a)
    n = 2 * m
    gam = gamma(a, b)
    lens = [7] * m + [6] * m + [4] * n + [2] * n
    orders = [4] * n + [2] * n
    e = [[0] * (2 * n) for _ in lens]
    for i in range(m):
        e[i][i] = p**3
        e[m + i][m + i] = p**2
    for i in range(n):
        for j in range(n):
            e[n + i][j] = p * (gam[i][j] - int(i == j))
            e[2 * n + i][j] = -gam[i][j]
        e[n + i][n + i] = p**2
        e[2 * n + i][n + i] = -p
    return lens, orders, e


def hom_congruences(p, a, b, aa, bb):
    lens, orders, src = generators(p, a, b)
    _, _, tgt = generators(p, aa, bb)
    n, h = len(lens), len(orders)
    tcount = n * n
    vcount = tcount + h * h
    rows = []
    for i in range(n):
        for k in range(h):
            row = [0] * vcount
            scale = p ** (7 - lens[i])
            for j in range(n):
                row[i * n + j] = scale * p ** max(lens[i] - lens[j], 0) * src[j][k]
            for j in range(h):
                row[tcount + j * h + k] = -scale * tgt[i][j] * p ** max(orders[j] - orders[k], 0)
            rows.append(row)
    return rows, lens, orders, src


def intertwiner_equations(a, b, aa, bb, p):
    m = len(a)
    rows = []
    for s, t in ((a, aa), (b, bb)):
        for i in range(m):
            for j in range(m):
                row = [0] * (m * m)
                for k in range(m):
                    row[i * m + k] += s[k][j]
                    row[k * m + j] -= t[i][k]
                rows.append([x % p for x in row])
    return rows


def check_one(p, a, b, aa, bb):
    m = len(a)
    rows, lens, _, _ = hom_congruences(p, a, b, aa, bb)
    n = len(lens)
    blocks = [(0, 0, m, m), (m, m, m, m), (2*m, 2*m, 2*m, 2*m),
              (4*m, 4*m, 2*m, 2*m), (0, m, m, m)]
    selected = [i * n + j for i0, j0, ni, nj in blocks
                for i in range(i0, i0 + ni) for j in range(j0, j0 + nj)]
    images, _ = kernel_residue_basis(rows, p, 7, selected)
    constraints = intertwiner_equations(a, b, aa, bb, p)
    dim = m * m - rank(constraints, p)
    for v in images:
        high = v[:m*m]
        blockdiag = [high[(i % m) * m + (j % m)] if i // m == j // m else 0
                     for i in range(2*m) for j in range(2*m)]
        expected = high + high + blockdiag + blockdiag + [0] * (m*m)
        assert v == expected, (p, a, b, aa, bb, "wrong ambient diagonal blocks")
        assert all(sum(x * y for x, y in zip(c, high)) % p == 0 for c in constraints), (p, a, b, aa, bb, "bad projected residue")
    assert rank(images, p) == dim, (p, a, b, aa, bb, dim, rank(images, p))
    return dim


def check_kernel_engine():
    # Independent exhaustive enumeration for small unrelated modular systems.
    rng = random.Random(43245)
    ntests = 0
    for p, ex, ncols in [(2, 1, 3), (2, 2, 3), (2, 3, 3), (3, 2, 3)]:
        mod = p**ex
        for _ in range(30):
            rows = [[rng.randrange(mod) for _ in range(ncols)] for _ in range(2)]
            basis, _ = kernel_residue_basis(rows, p, ex, list(range(ncols)))
            actual = {
                tuple(x % p for x in v)
                for v in itertools.product(range(mod), repeat=ncols)
                if all(sum(x * y for x, y in zip(row, v)) % mod == 0 for row in rows)
            }
            assert len(actual) == p ** rank(basis, p)
            assert all(tuple(v) in actual for v in basis)
            ntests += 1
    return ntests


def check_capacities(p, a, b):
    m = len(a)
    lens, orders, e = generators(p, a, b)
    n, h = len(lens), len(orders)
    # Each selected generator has its claimed order.
    for j in range(h):
        col = [e[i][j] for i in range(n)]
        assert all((p ** orders[j]) * x % (p**le) == 0 for x, le in zip(col, lens))
        assert any((p ** (orders[j] - 1)) * x % (p**le) for x, le in zip(col, lens))
    # Actual top-image matrices for D[p^d], with integer divisibility checked.
    for d in (4, 5, 6, 7, 8):
        top = []
        for i, le in enumerate(lens):
            scale = p ** max(le - d, 0)
            assert all(x % scale == 0 for x in e[i])
            top.append([(x // scale) % p for x in e[i]])
        capacity = n - rank(top, p)
        expected = 4 * m if d == 4 else 5 * m - rank(a, p)
        assert capacity == expected, (p, d, a, b, capacity, expected)
    # Literal identity showing p^5D is contained in pN.
    gam = gamma(a, b)
    for j in range(2 * m):
        v = []
        for i, le in enumerate(lens):
            lhs = p**2 * e[i][j] - p * sum(e[i][2*m+k] * (gam[k][j] - int(k == j)) for k in range(2*m))
            target = (p**5 if j < m else p**4) if i == j else 0
            assert (lhs - target) % (p**le) == 0


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--quick", action="store_true")
    args = parser.parse_args()
    started = perf_counter()
    engine = check_kernel_engine()
    rng = random.Random(15122026)
    count = 0
    dim_hist = {}
    for p in ([2, 3] if args.quick else [2, 3, 5]):
        for av, bv, aa, bb in itertools.product(range(p), repeat=4):
            dim = check_one(p, [[av]], [[bv]], [[aa]], [[bb]])
            dim_hist[str(dim)] = dim_hist.get(str(dim), 0) + 1
            count += 1
        for av, bv in itertools.product(range(p), repeat=2):
            check_capacities(p, [[av]], [[bv]])
    random_count = 0
    for p, m, trials in ([(2, 2, 8)] if args.quick else [(2, 2, 40), (3, 2, 30), (2, 3, 12)]):
        for _ in range(trials):
            a, b, aa, bb = [[[rng.randrange(p) for _ in range(m)] for _ in range(m)] for __ in range(4)]
            # Include equal pairs and nontrivial intertwiner spaces regularly.
            if _ % 3 == 0:
                aa, bb = a, b
            elif _ % 3 == 1:
                perm = list(reversed(range(m)))
                aa = [[a[perm[i]][perm[j]] for j in range(m)] for i in range(m)]
                bb = [[b[perm[i]][perm[j]] for j in range(m)] for i in range(m)]
            dim = check_one(p, a, b, aa, bb)
            check_capacities(p, a, b)
            dim_hist[str(dim)] = dim_hist.get(str(dim), 0) + 1
            random_count += 1
    structured_count = 0
    for p, m in ((2, 2), (3, 2), (2, 3), (3, 3)):
        zero = [[0] * m for _ in range(m)]
        identity = eye(m)
        jordan = [[int(j == i + 1) for j in range(m)] for i in range(m)]
        for a, b in ((zero, zero), (identity, zero), (identity, jordan), (jordan, jordan)):
            dim = check_one(p, a, b, a, b)
            check_capacities(p, a, b)
            dim_hist[str(dim)] = dim_hist.get(str(dim), 0) + 1
            structured_count += 1
    print(json.dumps({
        "kernel_engine_exhaustive_checks": engine,
        "scalar_pair_hom_comparisons": count,
        "matrix_pair_hom_comparisons": random_count,
        "structured_large_endomorphism_spaces": structured_count,
        "intertwiner_dimension_histogram": dim_hist,
        "all_exact_modular_projection_checks": "PASS",
        "all_capacity_and_p5_containment_checks": "PASS",
        "seed": 15122026,
        "seconds": round(perf_counter() - started, 3),
    }, indent=2))


if __name__ == "__main__":
    main()
