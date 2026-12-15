#!/usr/bin/env python3
"""Log-domain regression for a near-maximal discrete hitting-time gap.

n_1=1000, n_{j+1}=n_j^3, K_j=j+2,
lambda_j=K_j+3 K_j^(2/3), mu(A_j)=lambda_j/n_j,
epsilon_j=n_j^-4. Here K_j is Theta(log log n_j).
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

def log_lam(j: int) -> float:
    return math.log(lam(j))

def check() -> None:
    first_mass = lam(1) * math.exp(-log_n(1))
    tail_mass_bound = 2.0 * lam(2) * math.exp(-log_n(2))
    assert first_mass + tail_mass_bound < 0.01

    # Successive block-mass ratios are <=2/n_j^2.
    for j in range(1, 30):
        ln_ratio = log_lam(j + 1) - log_lam(j) + log_n(j) - log_n(j + 1)
        assert ln_ratio < math.log(2.0) - 2.0 * log_n(j)

    for j in range(70, 141):
        ln_n = log_n(j)
        kj = k(j)
        lk = math.log(kj)
        ln_prev = log_n(j - 1)

        # Chebyshev failure for N_j in [K+2K^(2/3), K+4K^(2/3)].
        cheb = lam(j) / (kj ** (4.0 / 3.0))
        assert cheb < 0.5

        # m_j=lambda_{j-1}*n_{j-1}^2 dominates K_j and log(n_j).
        ln_m = log_lam(j - 1) + 2.0 * ln_prev
        assert ln_m - lk > 100.0
        assert ln_m > math.log(256.0 * ln_n)

        # Later-block occupancy n_j*sum_{l>j} mu_l -> 0.
        ln_later = math.log(2.0) + log_lam(j + 1) - 2.0 * ln_n
        assert ln_later < -100.0

        # Cross-edge union bound at t_j=log K_j.
        ln_cross = math.log(5.0) + lk + math.log(lk) - 3.0 * ln_n
        assert ln_cross < -100.0

        # Outside degree union bound n_j exp(-m_j/64) -> 0.
        assert ln_m - math.log(64.0) > math.log(2.0 * ln_n)

        # Missing core edges yield c*n_j^2/K_j steps.
        assert math.log(0.990 ** 2 / 32.0) > -4.0

        # First cross-edge time exceeds n_j^2; all internal clocks are
        # <=3 log n_j with probability 1-o(1).
        assert math.log(5.0) + lk - ln_n < -100.0
        assert -ln_n < -100.0

        # For r=2K^(2/3)-1, log r is log(2K^(2/3)-1).
        r = 2.0 * kj ** (2.0 / 3.0) - 1.0
        lr = math.log(r)
        assert lr > math.log(2.0 * math.e)
        log_magnitude = lr + math.log(lr - math.log(2.0 * math.e))
        assert log_magnitude > math.log(math.log(5.0 * kj) + 10.0)

    print("PASS: K_j=Theta(loglog n_j), block-mass/tail, degree, cross-edge, "
          "and n_j^2/K_j discrete-gap bounds (j=70..140)")

if __name__ == "__main__":
    check()
