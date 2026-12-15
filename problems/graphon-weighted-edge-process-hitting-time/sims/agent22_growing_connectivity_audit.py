#!/usr/bin/env python3
"""Independent numerical regression for the sqrt(n) graphon construction.

This checks the displayed asymptotic majorants in logarithmic scale. It is
not a proof of the probabilistic estimates; those are derived in the review.
"""
import math

def log_n(j: int) -> float:
    return (3 ** (j - 1)) * math.log(10_000.0)

def log_k(j: int) -> float:
    return 0.5 * log_n(j)

def log_lambda(j: int) -> float:
    x = log_k(j)
    return x + math.log1p(3.0 * math.exp(-x / 3.0))

def logadd(x: float, y: float) -> float:
    m = max(x, y)
    return m + math.log1p(math.exp(min(x, y) - m))

def audit() -> None:
    # The first block and geometric tail leave a positive core.
    b1 = math.exp(log_lambda(1) - log_n(1))
    tail = 2.0 * math.exp(log_lambda(2) - log_n(2))
    assert b1 + tail < 0.017

    # b_(j+1)/b_j <= 4/n_j, hence the remaining tail is at most 2 b_(j+1).
    for j in range(1, 30):
        log_ratio = (log_lambda(j + 1) - log_lambda(j)
                     + log_n(j) - log_n(j + 1))
        assert log_ratio <= math.log(4.0) - log_n(j)

    for j in range(5, 141):
        ln = log_n(j)
        lk = log_k(j)
        lp = log_n(j - 1)

        # Chebyshev: Var(N_j)/K^(4/3) <= K^(-1/3)+3K^(-2/3).
        cheb_log = logadd(-lk / 3.0, math.log(3.0) - 2.0 * lk / 3.0)
        assert cheb_log < math.log(0.5)

        # Minimum expected population among earlier blocks.
        lm = ln + log_lambda(j - 1) - lp
        assert lm - lk > 100.0
        assert lm > math.log(256.0) + math.log(ln)
        assert lm - math.log(64.0) > math.log(2.0 * ln)

        # Later-block expected sample count <= 2/K + 6/K^2.
        later_log = math.log(2.0) + log_lambda(j + 1) + ln - log_n(j + 1)
        assert later_log < -100.0

        # Cross-edge union bound: 5 K n candidate pairs, rate n^-4, time log K.
        cross_log = math.log(5.0) + lk + math.log(lk) - 3.0 * ln
        assert cross_log < -100.0

        # Exceptional-block missing-edge tail. r=2K^(2/3)-1 and E[X]<=2.
        log_r = (math.log(2.0) + 2.0 * lk / 3.0
                 + math.log1p(-0.5 * math.exp(-2.0 * lk / 3.0)))
        assert log_r > math.log(2.0 * math.e)
        log_tail_exponent = log_r + math.log(log_r - math.log(2.0 * math.e))
        assert log_tail_exponent > math.log(math.log(5.0) + lk + 10.0)

        # The core mean dominates m_j eventually; b_(j-1) -> 0.
        assert log_lambda(j - 1) - lp < math.log(0.1)

    print("PASS: independent block-mass, tail, concentration, population, "
          "degree-tail and cross-edge majorant checks (j=5..140)")

if __name__ == "__main__":
    audit()
