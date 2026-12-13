#!/usr/bin/env python3
"""Exhaust small C2^2-modules for semidirect-product targets of Hom(C2^4,-)."""
from itertools import combinations


def zero(m):
    return [[0] * m for _ in range(m)]


def mmul(A, B):
    m = len(A)
    C = zero(m)
    for i in range(m):
        for k in range(m):
            if A[i][k]:
                for j in range(m):
                    C[i][j] ^= B[k][j]
    return C


def meq(A, B):
    return A == B


def rank_gf2(rows, n):
    pivots = {}
    rank = 0
    for row in rows:
        while row:
            bit = row.bit_length() - 1
            if bit in pivots:
                row ^= pivots[bit]
            else:
                pivots[bit] = row
                rank += 1
                break
    return rank


def matrix_rows(M):
    return [sum((1 << j) for j, x in enumerate(row) if x) for row in M]


def cocycle_nullity(A, B, AB, d=4, f=0):
    m = len(A)
    variables = d * m
    Ms = []
    for i in range(d):
        a, b = (f >> i) & 1, (f >> (d + i)) & 1
        M = zero(m)
        for r in range(m):
            for c in range(m):
                M[r][c] = (a * A[r][c]) ^ (b * B[r][c]) ^ ((a & b) * AB[r][c])
        Ms.append(M)

    equations = []

    def add(terms):
        mask = 0
        for generator, coordinate, coefficient in terms:
            if coefficient:
                mask ^= 1 << (generator * m + coordinate)
        equations.append(mask)

    for i in range(d):
        for r in range(m):
            add([(i, c, Ms[i][r][c]) for c in range(m)])
    for i in range(d):
        for j in range(i + 1, d):
            for r in range(m):
                terms = []
                for c in range(m):
                    terms.append((j, c, Ms[i][r][c]))
                    terms.append((i, c, Ms[j][r][c]))
                add(terms)
    return variables - rank_gf2(equations, variables)


def vp2(n):
    v = 0
    while n % 2 == 0:
        n //= 2
        v += 1
    return v, n


def main():
    for m in range(1, 5):
        positions = [(i, j) for i in range(m) for j in range(i + 1, m)]
        matrices = []
        for mask in range(1 << len(positions)):
            M = zero(m)
            for bit, (i, j) in enumerate(positions):
                if (mask >> bit) & 1:
                    M[i][j] = 1
            if meq(mmul(M, M), zero(m)):
                matrices.append(M)

        commuting = faithful = center_one = hits = 0
        for i, A in enumerate(matrices):
            for B in matrices[i:]:
                AB, BA = mmul(A, B), mmul(B, A)
                if not meq(AB, BA):
                    continue
                commuting += 1
                if meq(A, zero(m)) or meq(B, zero(m)) or meq(A, B):
                    continue
                faithful += 1
                fixed_dim = m - rank_gf2(matrix_rows(A) + matrix_rows(B), m)
                if fixed_dim != 1:
                    continue
                center_one += 1
                total = sum(1 << cocycle_nullity(A, B, AB, 4, f) for f in range(256))
                v, unit = vp2(total)
                if v == 7:
                    hits += 1
                    print("HIT", m, A, B, total, unit)
        print("SUMMARY", m, len(matrices), commuting, faithful, center_one, hits)


if __name__ == "__main__":
    main()
