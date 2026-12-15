#!/usr/bin/env python3
"""Exact finite arithmetic and literal rank-seven bridge regression (not a proof of the analytic lemmas)."""
from fractions import Fraction
from itertools import product

def rank(rows):
    a = [list(map(Fraction, r)) for r in rows]
    if not a:
        return 0
    k = 0
    for j in range(len(a[0])):
        p = next((i for i in range(k, len(a)) if a[i][j]), None)
        if p is None:
            continue
        a[k], a[p] = a[p], a[k]
        v = a[k][j]
        a[k] = [x / v for x in a[k]]
        for i in range(k + 1, len(a)):
            v = a[i][j]
            if v:
                a[i] = [x - v*y for x,y in zip(a[i], a[k])]
        k += 1
        if k == len(a):
            break
    return k

def extension(x):
    return x | ((x.bit_count() & 1) << 15)

def parity_regression():
    # Coordinate XOR differences exhaust all 15-bit distance patterns.
    # Check that parity extension is linear over F2 on a basis and each word.
    for x in range(1 << 15):
        ex = extension(x)
        assert ex.bit_count() == x.bit_count() + (x.bit_count() & 1)
        if x.bit_count() >= 7:
            assert ex.bit_count() >= 8
        for i in range(15):
            assert extension(x ^ (1 << i)) == ex ^ extension(1 << i)
    for n in range(7, 128):  # rank-seven compressed type bound
        d = max(7, n - 8)
        D = 8
        if n == 15:
            n += 1
            d += d % 2
            D += 1
        assert 2*d >= n
        assert 2*14 > 3*D
    for r in range(4, 65):
        for b in (r, r+1):
            if b == r+1 and not (r >= 7 and r % 2):
                continue
            for n in range(r, 4*r+3):
                d = max(r,n-b)
                D = r+1
                if b == r+1 and n == 2*r+1:
                    n += 1
                    d += d % 2
                    D += 1
                assert 2*d >= n and 4*r > 3*D

def lower_witness_sanity():
    rows = [list(map(int,s)) for s in """01001110000011
01011010000110
01000110001110
11000110000000
00111001000001
00011011010111
00100101001001
00000111011111
00000000111111
10000111010001
10000000110001
10010011010100
11111000100001
11110000101100""".splitlines()]
    assert rank(rows) == 7
    assert rank(rows[:7]) == rank(rows[7:]) == 6

if __name__ == "__main__":
    parity_regression()
    lower_witness_sanity()
    print("PASS: 32768 parity differences, 491520 generator identities, exact rank-seven and general lifting margins, literal A71 rank 7 and (6,6) row split")
