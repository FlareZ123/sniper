"""Independent exact regression tests for UniformMiddle3's four-run certificates.

These finite checks corroborate the recurrence and integer constructors; they do
not replace the all-parameter analytic proof in the companion manuscript.
"""
from fractions import Fraction
from math import comb, factorial

from UniformMiddle3 import (
    coeffs, construct, inverse_moments, literal, residues, rising, val,
)


def test_literal_order_polynomial():
    cases = 0
    for r in range(1, 6):
        for s in range(1, 6):
            for c in range(1, 9):
                for t in range(1, r + s + c + 3):
                    assert val(r, s, c, t) == factorial(r + s + c) * literal(r, s, c, t), (r, s, c, t)
                    cases += 1
    print("PASS independent literal order-polynomial identities:", cases)


def test_vandermonde_inverse_moments():
    cases = 0
    for r in range(1, 15):
        for s in range(1, 15):
            for a in range(10):
                assert inverse_moments(r, s, a), (r, s, a)
                cases += 1
    print("PASS exact inverse-moment Vandermonde identities:", cases)


def test_unscaled_integer_certificates():
    cases = 0
    for c in range(1, 21):
        S = 4 * (c + 2) ** 2
        pairs = (
            (S, S), (S, S + 1), (S + 1, S),
            (S, S + 3), (S + 3, S),
            (2 * S, S), (S, 2 * S), (3 * S + 2, S),
        )
        for r, s in pairs:
            ok, detail = construct(r, s, c, check_margins=True)
            assert ok, (r, s, c, detail)
            cases += 1
    print("PASS exact unscaled integer certificates and coefficient margins:", cases)


def test_residue_integrality_and_degree():
    cases = 0
    for c in range(1, 14):
        for r in range(1, 18):
            for s in range(1, 18):
                C, p = coeffs(r, s, c)
                assert C > 0 and len(p) == c + 1
                assert all(isinstance(x, int) for x in p)
                hs = list(residues(r, s, c))
                assert len(hs) == min(r, s)
                assert all(k == i and H > 0 for i, (k, H) in enumerate(hs))
                cases += 1
    print("PASS integer polynomial-part and positive-residue checks:", cases)


if __name__ == "__main__":
    test_literal_order_polynomial()
    test_vandermonde_inverse_moments()
    test_unscaled_integer_certificates()
    test_residue_integrality_and_degree()
    print("ALL UNIFORM-MIDDLE REGRESSIONS PASSED")
