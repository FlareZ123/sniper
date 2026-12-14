#!/usr/bin/env python3
"""Exact finite checks for q-Gauss boundary inequalities.

Corroborative only: the infinite endpoint identity is proved analytically in
qgauss-beyond-kernel-agent133.md.
"""
from fractions import Fraction as F


def check_rank_m(m: int, q: F, t: F, cutoff: int = 150) -> None:
    if m == 2:
        S, v = 1 + q, t / q
    else:
        S = sum((q**i for i in range(1, m)), F(0)) / (m - 2)
        v = t / q ** (m - 1)
    endpoint = q ** (m - 1) / max(F(1), S)
    assert 0 < q < 1 and q * S < 1
    assert q**m <= t <= endpoint
    ratio, partial = F(1), F(0)
    for ell in range(1, cutoff + 1):
        ratio *= (v - q**ell) / (1 - q**ell)
        denominator = 1 - S * q**ell
        assert denominator > 0
        partial += ratio / denominator
        if S > 1:
            assert (S - 1) * partial <= 1
        else:
            assert (1 - q**ell) / denominator <= 1
    print(m, q, t, S, v, endpoint, cutoff)


if __name__ == "__main__":
    check_rank_m(2, F(1, 2), F(1, 3))
    check_rank_m(3, F(7, 10), F(41, 100))
    check_rank_m(3, F(3, 4), F(17, 40))
    check_rank_m(4, F(17, 20), F(14, 25))
    check_rank_m(5, F(9, 10), F(63, 100))
