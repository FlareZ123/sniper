#!/usr/bin/env python3
"""Exact bounded checks of the all-integer weighted Smith theorem.

For r=0,...,8 and t=-5,...,5, compare the Smith form of the literal
source-entry matrix with determinantal divisors of diag(S_0,S_2,...,S_2r).
The diagonal comparison uses elementary integer gcd arithmetic, not a second
call to the same Smith implementation. No numerical approximation is used.
"""

from math import comb, gcd
from time import perf_counter

import sympy as sp
from sympy.matrices.normalforms import smith_normal_form


def source_matrix(r, parameter):
    def entry(i, j):
        first = comb(i, j) * parameter**(i-j) if j <= i else 0
        second = comb(2*r-i, j-i) * parameter**(j-i) if j >= i else 0
        third = comb(2*r-i, j) * parameter**(2*r-i-j)
        fourth = comb(2*r-i, r) * parameter**(r-i) if j == r else 0
        return first + second + third - fourth
    return sp.Matrix(r+1, r+1, entry)


def even_trace_values(r, parameter):
    sequence = [2, parameter]
    while len(sequence) <= 2*r:
        sequence.append(parameter*sequence[-1] - sequence[-2])
    return sequence[:2*r+1:2]


def diagonal_invariant_factors(diagonal):
    # delta[j] is the gcd of all products of j distinct diagonal entries.
    # Updating downwards keeps the previous stage's delta[j-1] available.
    delta = [1] + [0]*len(diagonal)
    processed = 0
    for value in diagonal:
        processed += 1
        for j in range(processed, 0, -1):
            delta[j] = gcd(delta[j], abs(value)*delta[j-1])
    assert all(delta), "unexpected singular diagonal specialization"
    assert all(delta[j] % delta[j-1] == 0 for j in range(1, len(delta)))
    return [delta[j] // delta[j-1] for j in range(1, len(delta))]


def main():
    started = perf_counter()
    print(f"SymPy {sp.__version__}; exact integer Smith and gcd arithmetic", flush=True)
    cases = 0
    for r in range(9):
        for parameter in range(-5, 6):
            matrix = source_matrix(r, parameter)
            diagonal = even_trace_values(r, parameter)
            expected = diagonal_invariant_factors(diagonal)
            reduced = smith_normal_form(matrix, domain=sp.ZZ)
            actual = [abs(int(reduced[i, i])) for i in range(r+1)]
            assert actual == expected, (r, parameter, actual, expected)
            assert all(actual), (r, parameter, "singular source matrix")
            assert all(actual[i+1] % actual[i] == 0 for i in range(r))
            assert abs(int(matrix.det())) == abs(sp.prod(diagonal)), (r, parameter)
            if parameter % 2 == 0:
                assert all(value % 2 == 0 and value % 4 != 0 for value in actual)
            cases += 1
            print(f"r={r}, t={parameter}: invariant factors {actual} PASS", flush=True)
    print(f"ALL {cases} REQUESTED INTEGER SPECIALIZATIONS PASSED "
          f"in {perf_counter()-started:.3f} seconds", flush=True)


if __name__ == "__main__":
    main()
