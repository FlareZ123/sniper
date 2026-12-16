#!/usr/bin/env python3
"""Compute radix row lattices without enumerating the exponentially many rows.

Input: b, depth m, and weights W(s,d)=w_(d*b**s), 1<=d<b.
Only O(b*m) boundary polynomials are stored. At stage j the Hermite
calculation has j+1 rows and b*j generator columns.

Requirements: Python 3 and SymPy 1.14.0.
"""
import json
from math import gcd
from sympy import Matrix, ZZ, __version__ as sympy_version
from sympy.matrices.normalforms import hermite_normal_form, smith_normal_form


def add(left, right):
    result = [0]*max(len(left), len(right))
    for j, value in enumerate(left):
        result[j] += value
    for j, value in enumerate(right):
        result[j] += value
    while len(result) > 1 and result[-1] == 0:
        result.pop()
    return result


def shift_scale(poly, shift, scale):
    return [0]*shift + [scale*x for x in poly]


def transfer(poly, digit, level, boundary):
    result = [0]
    for j, coefficient in enumerate(poly):
        if coefficient:
            assert j <= level
            result = add(result, shift_scale(boundary[digit, level-j], j, coefficient))
    return result


def boundary_polynomials(b, m, weight):
    boundary = {}
    last = {0: [1]}
    if m == 0:
        return boundary, last
    boundary[0, 0] = [1]
    total = 0
    for digit in range(1, b):
        total += weight(0, digit)
        boundary[digit, 0] = [1, total]
    for level in range(1, m):
        last[level] = transfer(last[level-1], b-1, level-1, boundary)
        boundary[0, level] = [1]
        for digit in range(1, b):
            before = transfer(last[level], digit-1, level, boundary)
            increment = shift_scale(boundary[digit, level-1], 1, weight(level, digit))
            boundary[digit, level] = add(before, increment)
    return boundary, last


def lattice_basis(b, m, weight):
    boundary, last = boundary_polynomials(b, m, weight)
    basis = Matrix([[1]])
    trace = []
    for level in range(1, m+1):
        block_generators = []
        for digit in range(b):
            def entry(row, column):
                if row < column:
                    return 0
                poly = boundary[digit, level-1-column]
                offset = row-column
                return poly[offset] if offset < len(poly) else 0
            transform = Matrix(level+1, level, entry)
            block_generators.append(transform*basis)
        generators = Matrix.hstack(*block_generators)
        basis = hermite_normal_form(generators)
        assert basis.shape == (level+1, level+1)
        trace.append({"depth": level, "generator_rows": level+1,
                      "generator_columns": b*level, "index": abs(int(basis.det()))})
    smith = smith_normal_form(basis, domain=ZZ)
    factors = [abs(int(smith[i, i])) for i in range(m+1)]
    assert all(factors[i+1] % factors[i] == 0 for i in range(m))
    return basis, factors, trace, boundary


def direct_small_check(b, m, weight, expected_basis, boundary):
    def w(n):
        level = 0
        while n % b == 0:
            level += 1
            n //= b
        return weight(level, n % b)
    rows = [[1]]
    for n in range(1, b**m):
        rows.append(add(rows[-1], shift_scale(rows[n//b], 1, w(n))))
    direct = Matrix([[row[j] if j < len(row) else 0 for row in rows]
                     for j in range(m+1)])
    assert hermite_normal_form(direct) == expected_basis
    for (digit, level), polynomial in boundary.items():
        assert polynomial == rows[digit*b**level]
    return "PASS"


def run_case(name, b, m, weight, expected_factors=None):
    basis, factors, trace, boundary = lattice_basis(b, m, weight)
    if expected_factors is not None:
        assert factors == expected_factors
    return {
        "name": name, "b": b, "m": m,
        "hnf": [[int(x) for x in row] for row in basis.tolist()],
        "smith_factors": factors, "index": abs(int(basis.det())),
        "boundary_polynomials_stored": len(boundary),
        "maximum_generator_columns": b*m,
        "trace": trace,
        "independent_small_direct_check": direct_small_check(b, m, weight, basis, boundary),
    }


def main():
    binary = [6, 10, 15, 7]
    cases = [
        run_case("binary_depth_two_closed_formula", 2, 2,
                 lambda t,d: binary[t], [1, gcd(binary[0],binary[1]), binary[0]**2]),
        run_case("ternary_same_gcd_chain_index_two", 3, 2,
                 lambda t,d: [[6,10],[3,5]][t][d-1], [1,1,2]),
        run_case("ternary_same_gcd_chain_index_four", 3, 2,
                 lambda t,d: [[6,10],[3,2]][t][d-1], [1,1,4]),
        run_case("binary_four_levels", 2, 4,
                 lambda t,d: binary[t]),
    ]
    print(json.dumps({"status":"PASS", "sympy_version": sympy_version, "cases": cases}, indent=2))


if __name__ == "__main__":
    main()
