#!/usr/bin/env python3
"""Exact finite diagnostics for coordinate-counted Fourier shells.

Use a finite signed rational measure on rational points of the unit circle.
The core is positive; each outside atom is bounded in absolute value by
a common density envelope relative to normalized counting measure.
No floating point calculations are used.
"""
from fractions import Fraction as F
from itertools import combinations
from math import comb, factorial
from random import Random


def point(u):
    return ((1-u*u)/(1+u*u), 2*u/(1+u*u))


def chord2(p, q):
    v = sum((x-y)**2 for x, y in zip(p, q))
    assert 0 <= v <= 4
    return v


def mass(ids, r, weights, d2, exact_outside=None, core=None):
    total = F(0)
    for inds in combinations(ids, r):
        if exact_outside is not None and sum(i not in core for i in inds) != exact_outside:
            continue
        v = F(1)
        for i in inds:
            v *= weights[i]
        for i, j in combinations(inds, 2):
            v *= d2[i][j]
        total += v
    return factorial(r)*total


def constants():
    cases = 0
    for X in range(2, 41):
        for N in range(1, X+1):
            h = F(1, 8*X*N)
            for j in range(1, N+1):
                assert h/2 >= F(1, (2*X)**4)
                assert 2*h/j >= F(1, (2*X)**3)
                assert (h/2)*(2*h/j)**(2*j-2) >= F(1, (2*X)**(6*j))
                cases += 1
    return cases


def shell_trials():
    rng = Random(142)
    cases = 0
    strict = 0
    for trial in range(30):
        X = rng.randrange(3, 10)
        ncore = rng.randrange(2, min(X, 6)+1)
        nout = rng.randrange(1, 5)
        ids = tuple(range(ncore+nout))
        core = frozenset(range(ncore))
        pts = [point(F(i+1, 8*X*ncore)) for i in core]
        pts += [point(F(-i-1, nout)) for i in range(nout)]
        d2 = [[chord2(p, q) for q in pts] for p in pts]
        base = F(1, len(ids))
        eps = F(1, 10**(30+trial))
        weights = [base*F(rng.randrange(1, 5), 5) for _ in core]
        weights += [base*eps*F(rng.choice((-1, 1))*rng.randrange(1, 6), 5) for _ in range(nout)]
        absolute = list(map(abs, weights))
        Z = [mass(tuple(core), j, weights, d2) for j in range(ncore+1)]
        assert Z[0] == 1 and all(z > 0 for z in Z)
        for r in range(1, ncore+1):
            outside = F(0)
            envelope = F(0)
            for s in range(1, r+1):
                abs_shell = mass(ids, r, absolute, d2, s, core)
                signed_shell = mass(ids, r, weights, d2, s, core)
                bound = comb(r,s)*eps**s*4**(r*s)*Z[r-s]
                assert abs(signed_shell) <= abs_shell <= bound
                outside += signed_shell
                envelope += bound
                cases += 1
            assert abs(outside) <= envelope
            assert mass(ids,r,weights,d2) == Z[r]+outside
            # This discrete model need not satisfy the continuous insertion
            # bound; test its implication only when the premise holds.
            if all(Z[j] >= Z[j-1]*F(1,(2*X)**(6*j)) for j in range(1,r+1)):
                B = (1+eps*(2*X)**(7*r))**r-1
                assert envelope <= Z[r]*B
                if B < F(1,2):
                    assert mass(ids,r,weights,d2) > Z[r]/2
                    strict += 1
    assert strict > 0
    return cases, strict


if __name__ == "__main__":
    n = constants()
    c, s = shell_trials()
    print(f"PRIME_SHELL_142_PASS constants={n} shell_cases={c} strict_cases={s}")
