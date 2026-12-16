#!/usr/bin/env python3
"""Exact GF(2) certificates for shifted-parabola model-II direction parity.

No numerical solver, search cutoff, or third-party dependency. Replays two
linear systems per field. The geometric bridges are in the manuscript.
"""
import sys

MODULUS = {3: 0b1011, 4: 0b10011, 5: 0b100101, 6: 0b1000011,
           7: 0b10000011, 8: 0b100011011}


def insert(basis, x):
    while x:
        i = (x & -x).bit_length() - 1
        if i not in basis:
            basis[i] = x
            return
        x ^= basis[i]


def in_span(basis, x):
    while x:
        i = (x & -x).bit_length() - 1
        if i not in basis:
            return False
        x ^= basis[i]
    return True


def affine_system(h, strict=False):
    q, m = 1 << h, 1 << (h - 1)
    polynomial = MODULUS[h]

    def mul(a, b):
        c = 0
        while b:
            if b & 1:
                c ^= a
            b >>= 1
            a <<= 1
            if a & q:
                a ^= polynomial
        return c

    M = [[mul(a, b) for b in range(q)] for a in range(q)]
    inv = [0] + [M[a].index(1) for a in range(1, q)]
    # Every nonzero element has an inverse: the polynomial quotient is a field.
    assert all(M[a][inv[a]] == 1 for a in range(1, q))

    def trace(a):
        t = 0
        for _ in range(h):
            t ^= a
            a = M[a][a]
        assert t in (0, 1)
        return t

    secant = {a for a in range(1, q) if trace(inv[a])}
    assert len(secant) == m
    variables = [(a, c) for a in range(1, q) for c in range(q)
                 if (trace(M[a][c]) == 0 if a in secant else
                     (not strict or trace(M[a][c]) == 1))]
    n = len(variables)
    full = (1 << n) - 1
    power = [[1] * q for _ in range(q)]
    for a in range(q):
        for j in range(1, q):
            power[a][j] = M[a][power[a][j-1]]
    rows = []
    for j in range(q):
        for k in range(q-j):
            equations = [0] * h
            for i, (a, c) in enumerate(variables):
                value = M[power[a][j]][power[c][k]]
                while value:
                    bit = (value & -value).bit_length() - 1
                    equations[bit] |= 1 << i
                    value ^= 1 << bit
            if j == k == m-1:
                equations[0] |= 1 << n
            rows.extend(equations)
    row_mask = {a: sum(1 << i for i, (b, _) in enumerate(variables) if b == a)
                for a in range(1, q)}
    rows.extend(row_mask.values())
    pivots = {}
    for row in rows:
        while row & full:
            i = (row & -row).bit_length() - 1
            if i in pivots:
                row ^= pivots[i]
            else:
                pivots[i] = row
                break
        else:
            assert row == 0, 'inconsistent affine system'
    free = [i for i in range(n) if i not in pivots]
    ordered = sorted(pivots.items(), reverse=True)

    def solution(bits):
        x = sum(((bits >> j) & 1) << i for j, i in enumerate(free))
        for i, row in ordered:
            if ((row >> n) ^ (row & x).bit_count()) & 1:
                x |= 1 << i
        assert all(((row & x).bit_count() & 1) == row >> n for row in rows)
        return x

    x0 = solution(0)
    if strict:
        assert not free and x0 == full
        return n, len(pivots), 0
    kernel = [solution(1 << j) ^ x0 for j in range(len(free))]
    # Every secant row is either identically zero or its entire allowed half.
    for a in secant:
        mask = row_mask[a]
        assert mask.bit_count() == m
        assert all(x & mask in (0, mask) for x in [x0] + kernel)
    # No affine solution can have all secant rows zero simultaneously.
    sec_mask = sum(row_mask[a] for a in secant)
    projection = {}
    for v in kernel:
        insert(projection, v & sec_mask)
    assert not in_span(projection, x0 & sec_mask)
    # Stronger diagnostic: each nonsecant parity row is affine binary-linear.
    for a in range(1, q):
        if a in secant:
            continue
        positions = [(i, c) for i, (b, c) in enumerate(variables) if b == a]
        def affine(x):
            vals = {c: (x >> i) & 1 for i, c in positions}
            assert len(vals) == q
            return all(vals[c] == (vals[0] ^ ((sum(((vals[1 << j] ^ vals[0])
                         << j) for j in range(h)) & c).bit_count() & 1))
                       for c in range(q))
        assert all(affine(x) for x in [x0] + kernel)
    return n, len(pivots), len(free)


if __name__ == '__main__':
    for h in map(int, sys.argv[1:] or ['3', '4', '5', '6']):
        print(1 << h, 'initial', affine_system(h), 'strict', affine_system(h, True), 'PASS', flush=True)
