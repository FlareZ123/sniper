#!/usr/bin/env python3
"""Deterministic asymptotic-bound regressions for Agent 49's growing-K extension.

The proof uses n_1=1000, n_{j+1}=n_j^3, K_j=j+2,
mu(A_j)=lambda_j/n_j with lambda_j=K_j+3 K_j^(2/3), and
cross-block rate epsilon_j=n_j^-4. Logarithmic scale avoids materializing
the rapidly growing n_j.
"""
from __future__ import annotations
import math

def log_n(j: int) -> float:
    assert j >= 1
    return (3 ** (j - 1)) * math.log(1000.0)

def k(j: int) -> float:
    return float(j + 2)

def lam(j: int) -> float:
    x = k(j)
    return x + 3.0 * x ** (2.0 / 3.0)

def check() -> None:
    # The first block consumes <1% of the space; subsequent masses decay
    # super-geometrically, so the core has positive measure.
    masses = [lam(j) * math.exp(-log_n(j)) for j in range(1, 8)]
    assert sum(masses) < 0.011

    for j in range(70, 141):
        kj = k(j)
        lj = lam(j)
        ln_n = log_n(j)
        ln_prev = log_n(j - 1)

        # Chebyshev bound for N_j in [K_j+2K_j^(2/3), K_j+4K_j^(2/3)].
        cheb = lj / (kj ** (4.0 / 3.0))
        assert cheb < 0.5

        # Minimum expected earlier-block population:
        # m_j=lambda_{j-1} n_{j-1}^2 >> K_j, log(n_j).
        ln_m = math.log(lam(j - 1)) + 2.0 * ln_prev
        assert ln_m > math.log(16.0 * kj + 16.0)
        assert ln_m > math.log(256.0 * ln_n)

        # Later-block occupancy: n_j * sum_{l>j} mu_l
        # <= 2 lambda_{j+1} n_j/n_{j+1}.
        ln_later = math.log(2.0 * lam(j + 1)) + ln_n - log_n(j + 1)
        assert ln_later < -100.0

        # No cross edge from A_j by t_j=log K_j, using <=5K_j*n_j
        # candidate edges and rate epsilon_j=n_j^-4.
        ln_cross = math.log(5.0 * kj * math.log(kj)) - 3.0 * ln_n
        assert ln_cross < -100.0

        # Outside-degree union bound: n_j exp(-m_j/64) -> 0.
        assert ln_m - math.log(64.0) > math.log(2.0 * ln_n)

        # Inside A_j, missing degree X has mean <=2 and threshold
        # r_j=2K_j^(2/3)-1. Bound 5K_j*(2e/r_j)^r_j -> 0.
        r = 2.0 * kj ** (2.0 / 3.0) - 1.0
        ln_inside_union = math.log(5.0 * kj) + r * math.log(2.0 * math.e / r)
        assert ln_inside_union < -10.0

    print("PASS: parameter sequence, block-count, tail, outside-degree, "
          "inside-degree, and cross-edge asymptotic bounds (j=70..140)")

if __name__ == "__main__":
    check()
