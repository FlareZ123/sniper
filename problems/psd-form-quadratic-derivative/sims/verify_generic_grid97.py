#!/usr/bin/env python3
"""Exact finite checks for the generic weighted 4x4 grid tangent theorem.

Rank modulo the prime 1009 is a lower bound for real/integer rank. The
analytic cubic square supplies the matching universal upper bound 27.
The row-major example satisfies every one of the 36 rectangle conditions.
"""
from itertools import combinations
from math import prod
from fractions import Fraction as F

P = 1009
NODES = [(1, 1, 1), (1, 1, 0), (1, 0, 1), (1, 0, 0)]
MONS = [(i, j, 6-i-j) for i in range(7) for j in range(7-i)]


def rank_mod(matrix, p=P):
    m = [[x % p for x in row] for row in matrix]
    r = 0
    for col in range(len(m[0])):
        k = next((k for k in range(r, len(m)) if m[k][col]), None)
        if k is None:
            continue
        m[r], m[k] = m[k], m[r]
        inv = pow(m[r][col], -1, p)
        m[r] = [x*inv % p for x in m[r]]
        for k in range(r+1, len(m)):
            f = m[k][col]
            m[k] = [(x-f*y) % p for x, y in zip(m[k], m[r])]
        r += 1
    return r


def gradient_matrix(scales):
    pts = [tuple(scales[i]*a + sign*scales[j]*b
                 for a, b in zip(NODES[i], NODES[j]))
           for i, j in combinations(range(4), 2) for sign in (-1, 1)]
    return [[0 if not e[k] else e[k]*prod(
                 pt[t]**(e[t]-(t == k)) for t in range(3))
             for e in MONS] for pt in pts for k in range(3)]


def add(poly, exp, coeff):
    poly[exp] = poly.get(exp, F(0)) + coeff


def cubic(scales):
    """The descended cubic in the four *scaled* formal node coordinates."""
    h = [F(s, v) for s, v in zip((1, -1, -1, 1), scales)]
    c = [1/x for x in h]
    S = sum(x*x for x in h)
    terms = {}
    for i in range(4):
        e = [0]*4
        e[i] = 3
        add(terms, tuple(e), 2*c[i])
        for j in range(4):
            e = [0]*4
            e[i] += 1
            e[j] += 2
            add(terms, tuple(e), -c[i])
    for I in combinations(range(4), 3):
        l = next(k for k in range(4) if k not in I)
        add(terms, tuple(int(k in I) for k in range(4)),
            (S-2*h[l]**2)/prod(h[i] for i in I))
    return h, terms


def deriv(poly, direction):
    result = {}
    for e, c in poly.items():
        for k in range(len(e)):
            if e[k]:
                f = list(e)
                f[k] -= 1
                add(result, tuple(f), c*e[k]*direction[k])
    return result


def evaluate(poly, pt):
    return sum(c*prod(x**k for x, k in zip(pt, e)) for e, c in poly.items())


def check_cubic(scales):
    h, T = cubic(scales)
    assert all(c == 0 for c in deriv(T, h).values())
    for i, j in combinations(range(4), 2):
        for sign in (-1, 1):
            pt = [0]*4
            pt[i], pt[j] = 1, sign
            assert evaluate(T, pt) == 0
    for i in range(4):
        pt = [0]*4
        pt[i] = F(1, scales[i])
        assert evaluate(T, pt) == F((1,-1,-1,1)[i], scales[i]**2)
    for i, j, sign in ((0, 2, 1), (1, 3, -1)):
        pt = [0]*4
        pt[i], pt[j] = F(1, scales[i]), -F(1, scales[j])
        direction = [0]*4
        direction[i] = F(1, scales[i])
        assert evaluate(T, pt) == 0
        assert evaluate(deriv(T, direction), pt) == sign*(
            F(1, scales[i]**2)-F(1, scales[j]**2))


if __name__ == '__main__':
    assert rank_mod(gradient_matrix([1, 2, 3, 4])) == 27
    scales = [[4*i+j+1 for j in range(4)] for i in range(4)]
    count = 0
    for i, k in combinations(range(4), 2):
        for j, l in combinations(range(4), 2):
            s = [scales[i][j], scales[i][l], scales[k][j], scales[k][l]]
            assert rank_mod(gradient_matrix(s)) == 27
            check_cubic(s)
            count += 1
    assert all(scales[0][j] != scales[1][j] for j in range(4))
    # Hessian contradiction on three nonzero differences: 2I-J at ones.
    assert sum(2*int(i == j)-1 for i in range(3) for j in range(3)) == -3
    print(f'PASS: {count} rectangle ranks, cubic descent, pair zeros, '
          'node values, opposite Hessian signs, three-column contradiction')
