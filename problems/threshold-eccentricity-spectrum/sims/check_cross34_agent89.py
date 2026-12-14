#!/usr/bin/env python3
"""Exact all-order exclusion of the exceptional three/four-pair comparison.

Requires Python 3 and SymPy 1.14.0. No floating point, word enumeration,
Groebner basis, factorization oracle, or SymPy resultant is used by this checker.
It verifies the transfer identities, computes two successive resultants via
an explicit linear-resultant formula and a fraction-free Sylvester determinant,
and checks the declared univariate factorization and integer-root obstructions.
"""

from __future__ import annotations

import argparse
from fractions import Fraction
import json
from pathlib import Path
import time

import sympy as sp


b, c, d, e, u, v, w, z, p = sp.symbols("b c d e u v w z p")
SMALL = (b, c, d, e)
SYMBOL = {str(x): x for x in SMALL}


def transfer(runs):
    matrix = sp.eye(2)
    for i, length in enumerate(runs):
        shear = (
            sp.Matrix([[1, 0], [2 * length, 1]])
            if i % 2 == 0
            else sp.Matrix([[1, -2 * length * p], [0, 1]])
        )
        matrix = shear * matrix
    return matrix.applyfunc(sp.expand)


def scalar_parts(matrix):
    aa, bb, cc, dd = matrix[0, 0], matrix[0, 1], matrix[1, 0], matrix[1, 1]
    # t=4, c_border=t/2=2, with x^2=x(x+2)-2x and 1/x=p(x+2).
    ff = sp.Poly(sp.expand(aa - 3 * bb - 2 * p * cc), p)
    gg = sp.Poly(sp.expand(-aa - 2 * dd + bb / p - 4 * p * cc), p)
    return ff, gg


def zero(expression):
    assert sp.expand(expression) == 0, expression


def problem_polynomials():
    ss, dd = scalar_parts(transfer([2, b, c, d, e, 16]))
    sl, dl = scalar_parts(transfer([1, 1, u, v, w, z, 1, 2]))
    substitution = {u: c + e - w, z: b + d + 13 - v}
    ff = sp.Poly((ss - sl).as_expr().subs(substitution), p)
    gg = sp.Poly((dd - dl).as_expr().subs(substitution), p)
    zero(ff.nth(0))
    zero(gg.nth(0))
    zero(ff.nth(4))
    zero(gg.nth(4))
    f1 = sp.expand(-ff.nth(1) / 4)
    f2 = sp.expand(-ff.nth(2) / 8)
    f3 = sp.expand(ff.nth(3) / 160)
    g1 = sp.expand(gg.nth(1) / 4)
    g2 = sp.expand(gg.nth(2) / 16)
    zero(gg.nth(3) + 448 * f3)

    n = c + e
    zz = b + d
    moment1 = b * c + zz * e
    moment2 = b * b * c + zz * zz * e
    rr = moment1 - n - zz - 14
    vv = moment2 - n - (zz + 14) ** 2 - 2 * rr
    offset = -b * c * d - 15 * b * n - 34 * c * d * e + 5 * c * d - 15 * d * e + 65 * n
    ww6 = 8 * b * c * d * e + offset + (6 * n - zz - 18) * rr + vv
    hh = (
        c * d * (-30 * b * e + 20 * e + 7 * b - 6)
        + (104 * b - 84) * (c + e)
        + 104 * d * e - 6 * b - 6 * d - 84
    )

    r_actual = v * w
    v_actual = v * v * w
    w_actual = v * w * w
    product_actual = (n - w) * v * w * (zz + 13 - v)
    zero(f1 - (r_actual - rr))
    zero(vv - ((zz - 1) * rr - c * d * (b - 1) - 13 * zz - 182))
    zero(g1 - (2 * (v_actual - ((zz - 1) * r_actual - c * d * (b - 1) - 13 * zz - 182)) - 31 * f1))
    zero(f3 - (product_actual - 4 * b * c * d * e))
    zero(f2 - (2 * product_actual + offset + (6 * n - zz - 18) * r_actual + v_actual - 6 * w_actual))
    zero(hh - (g2 - f2 - f3 + 4 * g1 + 14 * f1))
    zero(v_actual * w_actual - r_actual ** 3)
    zero(product_actual - (r_actual * n * (zz + 13) - n * v_actual - (zz + 13) * w_actual + r_actual ** 2))

    aa = sp.expand(vv * ww6 - 6 * rr ** 3)
    bb = sp.expand(6 * rr * n * (zz + 13) - 6 * n * vv - (zz + 13) * ww6 + 6 * rr ** 2 - 24 * b * c * d * e)

    shifted = sp.Poly(-hh.subs({x: x + 4 for x in SMALL}, simultaneous=True), *SMALL)
    assert len(shifted.terms()) == 16
    assert all(value > 0 for value in shifted.coeffs())
    assert shifted.coeff_monomial(1) == 1860
    return aa, bb, sp.expand(hh), shifted


def linear_resultant(poly, linear, variable):
    """Res_variable(poly, linear), by its elementary coefficient formula."""
    aa = sp.Poly(poly, variable)
    hh = sp.Poly(linear, variable)
    assert hh.degree() == 1
    degree = aa.degree()
    assert degree >= 1
    leading, constant = hh.nth(1), hh.nth(0)
    answer = sum(
        aa.nth(i) * (-constant) ** i * leading ** (degree - i)
        for i in range(degree + 1)
    )
    return sp.expand((-1) ** degree * answer)


def sylvester_resultant(left, right, variable, remaining):
    """Fraction-free Bareiss determinant of the explicit Sylvester matrix."""
    aa, bb = sp.Poly(left, variable), sp.Poly(right, variable)
    mm, nn = aa.degree(), bb.degree()
    assert mm >= 1 and nn >= 1
    size = mm + nn
    zz = sp.Poly(0, remaining, domain=sp.ZZ)
    oo = sp.Poly(1, remaining, domain=sp.ZZ)
    matrix = [[zz for _ in range(size)] for _ in range(size)]
    ac = [sp.Poly(value, remaining, domain=sp.ZZ) for value in aa.all_coeffs()]
    bc = [sp.Poly(value, remaining, domain=sp.ZZ) for value in bb.all_coeffs()]
    for row in range(nn):
        matrix[row][row:row + mm + 1] = ac
    for row in range(mm):
        matrix[nn + row][row:row + nn + 1] = bc
    previous = oo
    sign = 1
    for step in range(size - 1):
        if matrix[step][step].is_zero:
            swap = next((i for i in range(step + 1, size) if not matrix[i][step].is_zero), None)
            if swap is None:
                return zz, size
            matrix[step], matrix[swap] = matrix[swap], matrix[step]
            sign *= -1
        pivot = matrix[step][step]
        for i in range(step + 1, size):
            for j in range(step + 1, size):
                numerator = pivot * matrix[i][j] - matrix[i][step] * matrix[step][j]
                # exquo rejects every nonexact division, including over ZZ.
                matrix[i][j] = numerator.exquo(previous)
        for i in range(step + 1, size):
            matrix[i][step] = zz
        previous = pivot
    return sign * matrix[-1][-1], size


def horner_mod(coefficients, residue, modulus):
    answer = 0
    for coefficient in coefficients:
        answer = (answer * residue + coefficient) % modulus
    return answer


def check_factor(factor, variable, previous_cases):
    coefficients = factor["coefficients"]
    assert coefficients and all(isinstance(value, int) for value in coefficients)
    polynomial = sp.Poly.from_list(coefficients, variable, domain=sp.ZZ)
    assert polynomial.degree() >= 1
    assert isinstance(factor["multiplicity"], int) and factor["multiplicity"] >= 1
    rule = factor["exclusion"]
    kind = rule["kind"]
    if kind == "positive-shift":
        shifted = [int(value) for value in polynomial.shift(1).all_coeffs()]
        assert shifted == rule["shift_coefficients"]
        assert all(value >= 0 for value in shifted) and shifted[-1] > 0
    elif kind == "linear-nonpositive-or-nonintegral":
        assert polynomial.degree() == 1
        root = Fraction(-coefficients[1], coefficients[0])
        assert root <= 0 or root.denominator != 1
        assert str(root) == rule["root"]
    elif kind == "no-root-modulo":
        modulus = rule["modulus"]
        assert isinstance(modulus, int) and 2 <= modulus <= 1000
        residues = [horner_mod(coefficients, value, modulus) for value in range(modulus)]
        assert residues == rule["residues"] and all(value != 0 for value in residues)
    elif kind == "earlier-case":
        assert polynomial.degree() == 1
        root = Fraction(-coefficients[1], coefficients[0])
        assert root.denominator == 1 and root > 0
        assert str(variable) == rule["fixed"] and root == rule["value"]
        assert (rule["fixed"], rule["value"]) in previous_cases
    else:
        raise AssertionError(f"Unknown exclusion rule: {kind}")
    return polynomial ** factor["multiplicity"]


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("certificate", nargs="?", type=Path, default=Path(__file__).with_name("cross34_certificate_agent89.json"))
    parser.add_argument("--residues-only", action="store_true", help="Check only univariate factor exclusions; not the complete certificate.")
    arguments = parser.parse_args()
    document = json.loads(arguments.certificate.read_text())
    assert document["version"] == 1 and len(document["cases"]) == 12
    aa, bb, hh, shifted = problem_polynomials()
    print("TRANSFER_IDENTITIES_PASS; H_SHIFT_POSITIVE", len(shifted.terms()), "constant", shifted.coeff_monomial(1), flush=True)
    checked = set()
    for case in document["cases"]:
        start = time.monotonic()
        fixed, value = SYMBOL[case["fixed"]], case["value"]
        assert (case["fixed"], value) not in checked and value in (1, 2, 3)
        eliminate1, eliminate2 = [SYMBOL[name] for name in case["eliminate"]]
        remaining = SYMBOL[case["remaining"]]
        assert {fixed, eliminate1, eliminate2, remaining} == set(SMALL)
        varlist = (eliminate1, eliminate2, remaining)
        declared = sp.Poly(case["constant"], remaining, domain=sp.ZZ)
        assert not declared.is_zero
        for factor in case["factors"]:
            declared *= check_factor(factor, remaining, checked)
        if not arguments.residues_only:
            original = [sp.Poly(expr.subs(fixed, value), *varlist).primitive()[1].as_expr() for expr in (aa, bb, hh)]
            first = linear_resultant(original[0], original[2], eliminate1)
            second = linear_resultant(original[1], original[2], eliminate1)
            actual, size = sylvester_resultant(first, second, eliminate2, remaining)
            assert actual == declared, (case["fixed"], value, actual - declared)
        else:
            size = None
        checked.add((case["fixed"], value))
        print("CASE_PASS", case["fixed"], value, "remaining", remaining, "degree", declared.degree(), "Sylvester", size, "seconds", round(time.monotonic() - start, 3), flush=True)
    assert checked == {(str(variable), value) for variable in SMALL for value in (1, 2, 3)}
    print("RESIDUE_CHECKS_ONLY_PASS" if arguments.residues_only else "ALL_ORDER_CROSS34_EXCLUSION_PASS", flush=True)


if __name__ == "__main__":
    main()
