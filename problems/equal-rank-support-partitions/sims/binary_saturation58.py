#!/usr/bin/env python3
"""Exact binary-point saturation check for the A29 rank-eight witness.

The selected pivot minors are unimodular. Hence each binary vector in either
real span is uniquely determined by its eight pivot coordinates. Enumerate
all 2^8 choices and test the exact integer reconstruction. No floats or
third-party packages are used.
"""
from fractions import Fraction

ROWS = """
0011100000111011100011
0010010000110111000010
0011000110100000101011
0011011010100111001011
0011111011000011000011
1000000000111111010010
1000000111000000010010
1111100100111001100010
1001001010101111011011
1101101000001001000000
1001101011001011010011
1111011110100101001010
1111111111000001000010
0000000000111111111111
0000100001011011110111
0000000111000000111111
0110010100110101101110
0110110101010001100110
0101101000001001101101
0100011000000101001100
0000011011000111011111
0111111111000001101111
1100000100111101111110
1100100101011001110110
1101101111001001111111
1100011111000101011110
""".strip().split()
M = [[int(c) for c in row] for row in ROWS]
assert len(M) == 26 and all(len(row) == 22 for row in M)


def transpose(a):
    return [list(col) for col in zip(*a)]


def rank(a):
    a = [[Fraction(x) for x in row] for row in a]
    m, n = len(a), len(a[0])
    r = 0
    for c in range(n):
        p = next((i for i in range(r, m) if a[i][c]), None)
        if p is None:
            continue
        a[r], a[p] = a[p], a[r]
        q = a[r][c]
        a[r] = [x / q for x in a[r]]
        for i in range(m):
            if i != r and a[i][c]:
                q = a[i][c]
                a[i] = [x - q*y for x, y in zip(a[i], a[r])]
        r += 1
        if r == m:
            break
    return r



def determinant(a):
    a = [[Fraction(x) for x in row] for row in a]
    n = len(a)
    det = Fraction(1)
    for c in range(n):
        p = next((i for i in range(c, n) if a[i][c]), None)
        if p is None:
            return Fraction(0)
        if p != c:
            a[c], a[p] = a[p], a[c]
            det = -det
        pivot = a[c][c]
        det *= pivot
        for i in range(c + 1, n):
            q = a[i][c] / pivot
            for j in range(c + 1, n):
                a[i][j] -= q * a[c][j]
            a[i][c] = 0
    return det

def inverse(a):
    n = len(a)
    x = [[Fraction(v) for v in row] +
         [Fraction(int(i == j)) for j in range(n)]
         for i, row in enumerate(a)]
    for c in range(n):
        p = next(i for i in range(c, n) if x[i][c])
        x[c], x[p] = x[p], x[c]
        q = x[c][c]
        x[c] = [v / q for v in x[c]]
        for i in range(n):
            if i != c:
                q = x[i][c]
                x[i] = [v - q*w for v, w in zip(x[i], x[c])]
    return [row[n:] for row in x]


def matmul(a, b):
    return [[sum((a[i][k] * b[k][j] for k in range(len(b))),
                 Fraction(0))
             for j in range(len(b[0]))] for i in range(len(a))]


def binary_saturation(a, basis_indices, pivot_indices, expected):
    basis = [[a[i][j] for j in basis_indices] for i in range(len(a))]
    pivot = [basis[i] for i in pivot_indices]
    assert len(pivot) == 8 and all(len(row) == 8 for row in pivot)
    assert determinant(pivot) == 1
    inv = inverse(pivot)
    # Both pivot minors are unimodular, so their inverses are integral.
    assert all(x.denominator == 1 for row in inv for x in row)
    coeff = matmul(basis, inv)
    assert all(x.denominator == 1 for row in coeff for x in row)
    for i in range(8):
        for j in range(8):
            assert coeff[pivot_indices[i]][j] == int(i == j)
    found = set()
    for z in range(256):
        y = [(z >> j) & 1 for j in range(8)]
        v = tuple(sum(int(coeff[i][j]) * y[j] for j in range(8))
                  for i in range(len(coeff)))
        if all(x in (0, 1) for x in v):
            found.add(v)
    expected_set = {tuple(v) for v in expected}
    zero = tuple(0 for _ in range(len(coeff)))
    assert found == expected_set | {zero}, (
        len(found), len(expected_set), found - expected_set)
    return found


assert rank(M) == 8
assert len({tuple(row) for row in M}) == 26
assert len({tuple(col) for col in transpose(M)}) == 22
columns = transpose(M)
col_points = binary_saturation(
    M, [0, 1, 2, 3, 4, 5, 7, 10], [0, 1, 2, 3, 4, 5, 7, 13], columns)
row_points = binary_saturation(
    columns, [0, 1, 2, 3, 4, 5, 7, 13], [0, 1, 2, 3, 4, 5, 7, 10], M)
assert len(col_points) == 23
assert len(row_points) == 27
print("rank(M)=8")
print("column span: exactly 23 binary vectors (zero + 22 columns)")
print("row span: exactly 27 binary vectors (zero + 26 rows)")
print("PASS: exact 256-pattern enumeration in both orientations")
