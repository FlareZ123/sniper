#!/usr/bin/env python3
"""Focused exact integer checks for the two full even weighted corollaries."""

from math import comb, gcd
from time import perf_counter

import sympy as sp
from sympy.matrices.normalforms import smith_normal_form


def trace_values(r, parameter):
    sequence = [2, parameter]
    while len(sequence) <= 2*r:
        sequence.append(parameter*sequence[-1] - sequence[-2])
    return sequence[:2*r+1:2]


def diagonal_smith(values):
    delta = [1] + [0]*len(values)
    for m, value in enumerate(values, 1):
        for j in range(m, 0, -1):
            delta[j] = gcd(delta[j], abs(value)*delta[j-1])
    assert all(delta)
    return [delta[j] // delta[j-1] for j in range(1, len(delta))]


def polynomial_matrix(r, parameter):
    degree = 2*r
    def entry(i, j):
        first = comb(j, i)*parameter**(j-i) if i <= j else 0
        second = comb(degree-j, i-j)*parameter**(i-j) if i >= j else 0
        return first + second
    return sp.Matrix(degree+1, degree+1, entry)


def tensor_matrix(n, parameter):
    upper = sp.Matrix([[1, parameter], [0, 1]])
    tensor = sp.ones(1)
    for _ in range(n):
        tensor = sp.kronecker_product(tensor, upper)
    return tensor + tensor.T


def check_one(matrix, target_diagonal, parameter, label):
    reduced = smith_normal_form(matrix, domain=sp.ZZ)
    actual = [abs(int(reduced[i, i])) for i in range(matrix.rows)]
    expected = diagonal_smith(target_diagonal)
    assert actual == expected, (label, actual, expected)
    assert matrix.det() == sp.prod(target_diagonal), (label, "determinant mismatch")
    if parameter % 2 == 0:
        assert all(int(entry) % 2 == 0 for entry in matrix), label
        assert all(value % 2 == 0 and value % 4 != 0 for value in actual), label
    print(f"{label}: invariant factors {actual} PASS", flush=True)


def main():
    started = perf_counter()
    print(f"SymPy {sp.__version__}; exact integer Smith and gcd arithmetic", flush=True)
    cases = 0
    for r in range(4):
        for parameter in (0, 1, 2, 3):
            values = trace_values(r, parameter)
            diagonal = [2] + [value for value in values[1:] for _ in range(2)]
            check_one(polynomial_matrix(r, parameter), diagonal, parameter,
                      f"Sym^{2*r}, t={parameter}")
            cases += 1
    for n in (0, 2, 4):
        r = n//2
        for parameter in (0, 1, 2, 3):
            values = trace_values(r, parameter)
            diagonal = [2]*comb(n, r)
            for k in range(1, r+1):
                diagonal.extend([values[k]]*(2*comb(n, r-k)))
            assert len(diagonal) == 2**n
            check_one(tensor_matrix(n, parameter), diagonal, parameter,
                      f"tensor n={n}, t={parameter}")
            cases += 1
    print(f"ALL {cases} REQUESTED FULL-EVEN CASES PASSED "
          f"in {perf_counter()-started:.3f} seconds", flush=True)


if __name__ == "__main__":
    main()
