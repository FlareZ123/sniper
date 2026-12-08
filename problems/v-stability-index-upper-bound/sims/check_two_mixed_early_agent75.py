#!/usr/bin/env python3
"""Exact checks for the two-mixed early-defect counterexample (Agent 75).

Only Python's standard library is used. The Lean file proves the all-k sumset
identity and exact defect classification; this script independently checks
literal products, socles, the reduction number, and the smallest bivariate
example through degree four.
"""
from itertools import combinations


def k_sumset(A, k):
    out = {0}
    for _ in range(k):
        out = {x + y for x in out for y in A}
    return out


def gap_defects(S):
    xs = sorted(S)
    return {b - a - 1 for a, b in zip(xs, xs[1:])}


def product_exponents(generators, k):
    out = {(0, 0)}
    for _ in range(k):
        out = {(a + x, b + y) for a, b in out for x, y in generators}
    return out


def direct_socle_defects(generators, d, k):
    products = product_exponents(generators, k)

    def member(a, b):
        return any(x <= a and y <= b for x, y in products)

    defects = set()
    socles = []
    # The proved interval property implies every socle has degree <= dk-1;
    # this slightly larger square also checks the boundary.
    for a in range(d * k + 2):
        for b in range(d * k + 2):
            if not member(a, b) and member(a + 1, b) and member(a, b + 1):
                E = a + b - d * k + 1
                assert E >= 0, (a, b, d, k, E)
                defects.add(E)
                socles.append((a, b, E))
    return defects, socles


def reduction_number(two_mixed, d):
    """Least r for which every (r+1)-mixed product reduces to <=r mixed factors."""
    lower = [(0, 0)]

    def exponent(h):
        return tuple(sum(h[i] * two_mixed[i][j] for i in range(2)) for j in range(2))

    for r in range(2 * (d - 1) + 1):
        current = [(i, r + 1 - i) for i in range(r + 2)]
        all_reduce = True
        for h in current:
            a = exponent(h)
            if not any(
                all(a[j] >= b[j] and (a[j] - b[j]) % d == 0 for j in range(2))
                for b in map(exponent, lower)
            ):
                all_reduce = False
                break
        if all_reduce:
            return r
        lower.extend(current)
    raise AssertionError("reduction number not found")


def main():
    d = 4
    generators = [(4, 0), (0, 4), (1, 3), (3, 1)]
    A = {0, 1, 3, 4}

    # The exact x-degree sumsets: S_1={0,1,3,4}, S_k=[0,4k] for k>=2.
    assert k_sumset(A, 1) == {0, 1, 3, 4}
    assert k_sumset(A, 2) == set(range(9))
    for k in range(2, 13):
        assert k_sumset(A, k) == set(range(4 * k + 1))

    expected = {1: {0, 1}}
    for k in range(2, 9):
        expected[k] = {0}
    for k, defects_expected in expected.items():
        direct, socles = direct_socle_defects(generators, d, k)
        gaps = gap_defects(k_sumset(A, k))
        assert direct == defects_expected, (k, direct, defects_expected)
        assert gaps == direct, (k, gaps, direct)
        assert all(E == 0 for _, _, E in socles) if k >= 2 else True

    # J=(x^4,y^4): I^2 != JI but I^3=JI^2, so r_J(I)=2.
    J = [(4, 0), (0, 4)]
    I2 = product_exponents(generators, 2)
    I3 = product_exponents(generators, 3)
    JI = {(a + x, b + y) for a, b in generators for x, y in J}
    JI2 = {(a + x, b + y) for a, b in I2 for x, y in J}
    assert not any(x <= 2 and y <= 6 for x, y in JI)  # (xy^3)^2
    assert all(any(x <= a and y <= b for x, y in JI2) for a, b in I3)
    assert reduction_number([(1, 3), (3, 1)], 4) == 2

    # Exhaust all bivariate pairs of distinct mixed generators through degree 4.
    counterexamples = []
    for degree in range(2, 5):
        for a, b in combinations(range(1, degree), 2):
            values = {0, a, b, degree}
            D1 = gap_defects(k_sumset(values, 1))
            D2 = gap_defects(k_sumset(values, 2))
            if not D1 <= D2:
                counterexamples.append((degree, a, b, D1, D2))
    assert counterexamples == [(4, 1, 3, {0, 1}, {0})], counterexamples

    print("PASS: D_1={0,1}; D_k={0} for 2<=k<=8 by literal products")
    print("PASS: S_k=[0,4k] for 2<=k<=12")
    print("PASS: r_J(I)=2, I^2 != JI, I^3 = JI^2")
    print("PASS: first bivariate counterexample through degree 4 is d=4, {1,3}")


if __name__ == "__main__":
    main()
