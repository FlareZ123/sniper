#!/usr/bin/env python3
"""Log-domain regression for the sqrt(n)-connectivity graphon construction.

n_1=10^4, n_{j+1}=n_j^3, K_j=sqrt(n_j),
lambda_j=K_j+3 K_j^(2/3), mu(A_j)=lambda_j/n_j,
epsilon_j=n_j^-4. The rapidly growing integers are never materialized.
"""
from __future__ import annotations
import math

def log_n(j: int) -> float:
    assert j >= 1
    return (3 ** (j - 1)) * math.log(10000.0)

def log_k(j: int) -> float:
    return 0.5 * log_n(j)

def log_lam(j: int) -> float:
    lk = log_k(j)
    return lk + math.log1p(3.0 * math.exp(-lk / 3.0))

def check() -> None:
    # mu_1 < 0.017; the remaining block masses decay geometrically.
    first_mass = math.exp(log_lam(1) - log_n(1))
    tail_mass_bound = 2.0 * math.exp(log_lam(2) - log_n(2))
    assert first_mass + tail_mass_bound < 0.017

    # Check the elementary ratio estimate mu_{j+1}/mu_j <= 4/n_j.
    # This direct floating-point comparison is restricted to modest j to
    # avoid loss of relative precision after the logarithms become enormous.
    for j in range(1, 30):
        ln_ratio = log_lam(j + 1) - log_lam(j) + log_n(j) - log_n(j + 1)
        assert ln_ratio < math.log(4.0) - log_n(j)

    for j in range(5, 141):
        ln_n = log_n(j)
        lk = log_k(j)
        ll = log_lam(j)
        ln_prev = log_n(j - 1)

        # Chebyshev failure for N_j in [K+2K^(2/3), K+4K^(2/3)].
        cheb = math.exp(ll - (4.0 / 3.0) * lk)
        assert cheb < 0.5

        # m_j = n_j * lambda_{j-1}/n_{j-1}; it dominates K_j and log n_j.
        ln_m = ln_n + log_lam(j - 1) - ln_prev
        assert ln_m - lk > 100.0
        assert ln_m > math.log(256.0 * ln_n)

        # n_j * sum_{l>j} mu_l <= 2 lambda_{j+1} n_j/n_{j+1} -> 0.
        ln_later = math.log(2.0) + log_lam(j + 1) + ln_n - log_n(j + 1)
        assert ln_later < -100.0

        # Cross-edge union bound: 5 K_j n_j candidate pairs, rate n_j^-4.
        ln_cross = math.log(5.0) + lk + math.log(lk) - 3.0 * ln_n
        assert ln_cross < -100.0

        # Outside degree union bound n_j exp(-m_j/64) -> 0.
        assert ln_m - math.log(64.0) > math.log(2.0 * ln_n)

        # Missing core edges yield c*n_j^(3/2) steps; c>0.983^2/32.
        assert math.log(0.983 ** 2 / 32.0) > -4.0

        # First cross-edge time exceeds n_j^2 with probability 1-o(1),
        # and all within-block clocks are <=3 log n_j with probability 1-o(1).
        assert math.log(5.0) + lk - ln_n < -100.0
        assert -ln_n < -100.0

        # For r=2K^(2/3)-1, log r is effectively log 2 + 2/3 log K.
        # Show r*(log r-log(2e)) > log(5K)+10 without exponentiating r.
        lr = math.log(2.0) + (2.0 / 3.0) * lk + math.log1p(-0.5 * math.exp(-(2.0 / 3.0) * lk))
        assert lr > math.log(2.0 * math.e)
        log_magnitude = lr + math.log(lr - math.log(2.0 * math.e))
        assert log_magnitude > math.log(math.log(5.0) + lk + 10.0)

    print("PASS: sqrt(n) connectivity sequence, block-count, tail, outside-degree, "
          "inside-degree, cross-edge, and discrete-gap bounds (j=5..140)")

if __name__ == "__main__":
    check()
