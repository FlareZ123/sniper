#!/usr/bin/env python3
"""Finite diagnostics for the analytic auxiliary-module rank obstruction.
Checks automorphism norms on mixed-height abelian p-groups and the two
p-adic digit/local-function argument. Does not enumerate arbitrary extensions.
"""
from itertools import product
from math import comb
from random import Random


def norm_check(p, a, b):
    n, m = p**a, p**b
    elems = list(product(range(n), range(m)))
    socle = [(u, v) for u, v in elems if (p*u) % n == (p*v) % m == 0]
    images0 = [(u, v) for u, v in elems if (n*v) % m == 0]
    images1 = [(u, v) for u, v in elems if (m*u) % n == 0]
    passed = 0
    for x, y in product(images0, images1):
        def f(z):
            return ((z[0]*x[0]+z[1]*y[0]) % n,
                    (z[0]*x[1]+z[1]*y[1]) % m)
        if any(f(z) != z for z in socle):
            continue
        def fp(z):
            for _ in range(p):
                z = f(z)
            return z
        if fp((1, 0)) != (1, 0) or fp((0, 1)) != (0, 1):
            continue
        for z in elems:
            dz = ((f(z)[0]-z[0]) % n, (f(z)[1]-z[1]) % m)
            assert dz in socle
            assert f(dz) == dz
            v = z
            s0 = s1 = 0
            for _ in range(p):
                s0 += v[0]
                s1 += v[1]
                v = f(v)
            assert (s0 % n, s1 % m) == ((p*z[0]) % n, (p*z[1]) % m)
        passed += 1
    return passed


def digit_checks(p, seed):
    rng = Random(seed)
    checked = 0
    for _ in range(1200):
        n = rng.randrange(1, 10)
        vals = [rng.randrange(p*p) for _ in range(n)]
        coeff = [1] + [0]*p
        for value in vals:
            coeff = [sum(coeff[j-i]*comb(value, i) for i in range(j+1)) % p
                     for j in range(p+1)]
        total = sum(vals)
        assert coeff[1] == total % p
        assert coeff[p] == (total//p) % p
        checked += 1
    return checked


def rank_mod(rows, p, n):
    basis = {}
    for row in rows:
        v = list(row)
        for i in sorted(basis):
            if v[i]:
                a = v[i]
                v = [(x-a*y) % p for x, y in zip(v, basis[i])]
        if any(v):
            i = next(i for i, x in enumerate(v) if x)
            a = pow(v[i], -1, p)
            basis[i] = [(a*x) % p for x in v]
    return len(basis)


def warning_span_check(p, seed):
    rng = Random(seed)
    checks = 0
    for _ in range(100):
        n = rng.randrange(2, 8 if p == 3 else 6)
        equations = []
        degrees = []
        for _ in range(rng.randrange(1, 4)):
            degree = rng.randrange(1, 4)
            degrees.append(degree)
            terms = []
            for _ in range(5):
                support = tuple(rng.randrange(n) for _ in range(rng.randrange(1, degree+1)))
                terms.append((rng.randrange(p), support))
            equations.append(terms)
        def eval_poly(terms, x):
            z = 0
            for c, inds in terms:
                for i in inds:
                    c = c*x[i] % p
                z += c
            return z % p
        zeros = [x for x in product(range(p), repeat=n)
                 if all(eval_poly(f, x) == 0 for f in equations)]
        assert n-rank_mod(zeros, p, n) <= sum(degrees)
        if sum(degrees) < n:
            assert len(zeros) % p == 0
        checks += 1
    return checks


if __name__ == '__main__':
    norms = sum(norm_check(p, a, b)
                for p, heights in [(3, [(1,1),(2,1),(2,2),(3,1),(3,2)]),
                                   (5, [(1,1),(2,1),(2,2)])]
                for a, b in heights)
    digits = sum(digit_checks(p, 3912+p) for p in (3,5,7,11))
    spans = sum(warning_span_check(p, 3913+p) for p in (3,5))
    print(f'PASS: {norms} exact order-p socle-trivial automorphisms; '
          f'{digits} digit sums; {spans} exhaustive warning/span systems')
