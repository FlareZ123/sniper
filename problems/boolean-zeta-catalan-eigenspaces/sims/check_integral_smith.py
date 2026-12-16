#!/usr/bin/env python3
"""Exact bounded checks of the integral Stern/Boolean Smith theorem.

Requires Python 3 and SymPy. Run from any directory:
  python3 check_integral_smith.py
This is an author-team implementation check, not an independent review.
"""
import json
from math import comb
from pathlib import Path
import sympy as sp
from sympy.matrices.normalforms import smith_normal_form


def choose(n, k):
    return comb(n, k) if 0 <= k <= n else 0


def polynomial_matrix(d):
    return sp.Matrix(d + 1, d + 1,
                     lambda i, j: choose(j, i) + choose(d - j, i - j))


def boolean_matrix(n):
    N = 1 << n
    return sp.Matrix(N, N, lambda s, t:
                     int((s & t) == s) + int((s & t) == t))


def expected_polynomial(d):
    if d % 2 == 0:
        r = d // 2
        a = 2 * (r // 3) + 1
        return [1] * (d + 1 - a) + [2] * a
    h, residue = divmod(d, 6)
    if residue == 1:
        return [1] * (4 * h + 1) + [3] + [0] * (2 * h)
    if residue == 3:
        return [1] * (4 * h + 2) + [0] * (2 * h + 2)
    return [1] * (4 * h + 4) + [0] * (2 * h + 2)


def expected_boolean(n):
    N = 1 << n
    if n % 2 == 0:
        return [1] * ((2 * N - 2) // 3) + [2] * ((N + 2) // 3)
    return [1] * ((2 * N - 1) // 3) + [3] + [0] * ((N - 2) // 3)


def snf_diagonal(A):
    D = smith_normal_form(A, domain=sp.ZZ)
    return [abs(int(D[i, i])) for i in range(A.rows)]


def tensor_power(A, n):
    result = sp.Matrix([[1]])
    for _ in range(n):
        result = sp.kronecker_product(result, A)
    return result


def main():
    report = {"sympy_version": sp.__version__, "polynomial": [],
              "boolean": [], "torsion_certificates": []}
    b = sp.Matrix([[-1, 1], [-1, 0]])
    basis = sp.Matrix.hstack(
        sp.Matrix([1, 0, 0, 0]),
        sp.Matrix([1, 1, 1, 1]),
        sp.Matrix([0, 0, 0, 1]),
        sp.Matrix([1, 1, 0, 1]),
    )
    cyclic_plus_fixed = sp.Matrix([[0, 0, 1, 0], [1, 0, 0, 0],
                                   [0, 1, 0, 0], [0, 0, 0, 1]])
    assert abs(basis.det()) == 1
    assert sp.kronecker_product(b, b) * basis == basis * cyclic_plus_fixed
    report["integral_tensor_basis_det"] = int(basis.det())

    for d in range(24):
        actual = snf_diagonal(polynomial_matrix(d))
        expected = expected_polynomial(d)
        assert actual == expected, (d, actual, expected)
        report["polynomial"].append({"degree": d, "smith": actual})

    for n in range(7):
        actual = snf_diagonal(boolean_matrix(n))
        expected = expected_boolean(n)
        assert actual == expected, (n, actual, expected)
        report["boolean"].append({"dimension": n, "smith": actual})

    w = sp.Matrix([1, 1, 0, 1])
    kw = sp.Matrix([1, 0, -1, 1])
    last = sp.Matrix([1, 1])
    for h in range(4):
        n = 2 * h + 1
        gamma = sp.kronecker_product(tensor_power(w, h), last)
        witness = sp.kronecker_product(tensor_power(kw, h), last)
        assert boolean_matrix(n) * witness == 3 * gamma
        report["torsion_certificates"].append({"dimension": n, "identity": "B*z=3*gamma",
                                                "status": "PASS"})

    report["status"] = "PASS"
    report["scope"] = {"polynomial_degrees": [0, 23], "boolean_dimensions": [0, 6],
                       "torsion_dimensions": [1, 3, 5, 7]}
    print(json.dumps(report, indent=2))


if __name__ == "__main__":
    main()

