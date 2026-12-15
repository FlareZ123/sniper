#!/usr/bin/env python3
"""Exact independent regressions for the all-odd shifted-polynomial proof."""
from fractions import Fraction as F
from math import comb


def p(k, t, d, sigma):
    B = comb(k + t, t)
    if sigma == 1:
        return comb(B + d - 1, d)
    return comb(B, d) if B >= d else 0


def h_coeffs(t, d, sigma):
    M = t * d
    return [sum((-1) ** j * comb(M + 1, j) * p(m - j, t, d, sigma)
                for j in range(min(m, M + 1) + 1))
            for m in range(M + 2)]


def check_reciprocity():
    cases = 0
    for t in (3, 5, 7, 9, 11):
        for d in range(2, 17):
            E = t * (d - 1)
            hp, hm = h_coeffs(t, d, 1), h_coeffs(t, d, -1)
            assert hp[E + 1] == hm[E + 1] == 0
            assert all(hp[k] == hm[E - k] for k in range(E + 1)), (t, d)
            assert all(x == 0 for x in hp[E + 1:] + hm[E + 1:])
            cases += 1
    return cases


def check_curvature_identity():
    cases = 0
    for t in range(3, 48, 2):
        for k in range(1, 41):
            bm, b, bp = comb(k - 1 + t, t), comb(k + t, t), comb(k + 1 + t, t)
            g = F(t, (k + 1) * (t + k))
            for i in range(33):
                x = F(i, b)
                f = (1 - (t - 1) * x) / (1 + x) ** 2
                lhs = F((bm + i) * (bp + i), (b + i) ** 2)
                assert lhs == 1 - f * g, (t, k, i)
                cases += 1
    return cases


def check_factor_envelope():
    cases = 0
    for t in range(3, 48, 2):
        x = F(4, 5 * t)
        f = (1 - (t - 1) * x) / (1 + x) ** 2
        assert f > F(1, 10), (t, f)
        cases += 1
    return cases


def check_seam_endpoint():
    w = F(10**6, 1)
    assert w**2 / (w / 3 + 60) ** 2 > F(89, 10)
    assert w / (w / 3 + 40) > F(29, 10)
    return 2


if __name__ == "__main__":
    r = check_reciprocity()
    c = check_curvature_identity()
    f = check_factor_envelope()
    s = check_seam_endpoint()
    print(f"PASS: {r} reciprocal-polynomial cases; {c} exact curvature identities; {f} factor envelopes; {s} seam endpoint bounds")
