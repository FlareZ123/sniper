#!/usr/bin/env python3
"""Exact rational matrix identities for the Agent73 sharp boundary theorem.

No numerical eigenvalues, external packages, or finite-search substitute for the
universal algebraic exclusion arguments is used.
"""
from fractions import Fraction as Q
from itertools import permutations
import json


def matrix(rows):
    return tuple(tuple(Q(x) for x in row) for row in rows)


def eye(n):
    return matrix([[int(i == j) for j in range(n)] for i in range(n)])


def add(a, b):
    return tuple(tuple(x + y for x, y in zip(ra, rb)) for ra, rb in zip(a, b))


def scale(c, a):
    return tuple(tuple(c * x for x in row) for row in a)


def sub(a, b):
    return add(a, scale(-1, b))


def mul(a, b):
    n, m, p = len(a), len(b), len(b[0])
    return tuple(tuple(sum((a[i][k] * b[k][j] for k in range(m)), Q(0))
                       for j in range(p)) for i in range(n))


def det(a):
    n = len(a)
    total = Q(0)
    for pi in permutations(range(n)):
        inversions = sum(pi[i] > pi[j] for i in range(n) for j in range(i+1, n))
        term = Q((-1) ** inversions)
        for i in range(n):
            term *= a[i][pi[i]]
        total += term
    return total


def poly(coefficients, a):
    n = len(a)
    result = scale(0, eye(n))
    power = eye(n)
    for c in coefficients:
        result = add(result, scale(Q(c), power))
        power = mul(power, a)
    return result


def equal(actual, expected, label):
    if actual != expected:
        raise ValueError(f'{label}: {actual!r} != {expected!r}')


def main():
    i = eye(3)
    zero = scale(0, i)
    d = matrix([[0, 0, -2], [1, 0, -1], [0, 1, -1]])
    f = matrix([[0, -2, 0], [1, -1, -2], [1, 0, -1]])
    equal(poly([2, 1, 1, 1], d), zero, 'D characteristic polynomial')
    equal(add(mul(d, d), d), f, 'F definition')
    u, v = add(d, i), sub(mul(d, d), i)
    equal(add(u, v), f, 'F decomposition')
    equal(mul(u, v), mul(v, u), 'F summands commute')
    equal((det(u), det(v), det(f), det(sub(i, f))), (-1, 5, 2, 4), 'F determinants')
    equal(poly([-2, 3, 2, 1], f), zero, 'F characteristic polynomial')
    rational_candidates = [1, -1, 2, -2]
    equal([x**3+x**2+x+2 for x in rational_candidates], [5, 1, 16, -4], 'D irreducibility root test')

    a = matrix([[1, -2, 1], [1, 2, 0], [0, 0, 1]])
    e = matrix([[1, 0, 0], [0, 1, 0], [0, 0, 0]])
    w = matrix([[0, -2, 1], [1, 1, 0], [0, 1, 0]])
    winv = matrix([[0, 1, -1], [0, 0, 1], [1, 0, 2]])
    b = mul(e, w)
    equal(mul(e, e), e, 'E idempotent')
    equal(mul(w, winv), i, 'W right inverse')
    equal(mul(winv, w), i, 'W left inverse')
    equal(det(w), 1, 'W determinant')
    equal(mul(mul(b, winv), b), b, 'B unit regular')
    equal(add(b, i), a, 'A unit regular clear')
    equal(det(a), 4, 'A determinant')
    equal(poly([-4, 7, -4, 1], a), zero, 'A characteristic polynomial')

    e3 = matrix([[0], [0], [1]])
    ae3, a2e3 = mul(a, e3), mul(mul(a, a), e3)
    cyclic = tuple(tuple(col[row][0] for col in (e3, ae3, a2e3)) for row in range(3))
    equal(cyclic, matrix([[0, 1, 2], [0, 0, 1], [1, 1, 1]]), 'cyclic basis')
    equal(det(cyclic), 1, 'cyclic determinant')

    p = scale(Q(1, 2), poly([4, -3, 1], a))
    equal(p, matrix([[0, 0, Q(-1, 2)], [0, 0, Q(1, 2)], [0, 0, 1]]), 'primitive projector')
    equal(mul(p, p), p, 'projector idempotent')
    equal(mul(a, p), p, 'projector at eigenvalue one')
    equal(mul(p, a), p, 'projector commutes')
    equal(p[0][2].denominator, 2, 'projector not 2-local integral')
    equal(sub(i, p)[0][2].denominator, 2, 'complement not 2-local integral')
    print(json.dumps({
        'status': 'PASS',
        'F_unit_determinants': [int(det(u)), int(det(v))],
        'F_obstruction_determinants': [int(det(f)), int(det(sub(i, f)))],
        'A_determinant': int(det(a)),
        'cyclic_basis_determinant': int(det(cyclic)),
        'primitive_projector': [[str(x) for x in row] for row in p],
        'scope': 'Exact identities only; universal exclusions and all-n padding are proved in manuscript.'
    }, indent=2))


if __name__ == '__main__':
    main()
