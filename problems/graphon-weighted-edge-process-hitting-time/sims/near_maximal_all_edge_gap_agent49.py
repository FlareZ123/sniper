#!/usr/bin/env python3
"""Finite log-domain regression for the near-maximal graphon gap.

The checks cover parameter inequalities only; they do not prove probability
limits. See ../im-results/near-maximal-all-edge-gap-agent49.md.
"""
from __future__ import annotations

import math

N1 = 10**12
ALPHA_LOWER = 0.99999899
log_n = math.log(N1)


def check() -> None:
    global log_n
    # Core mass: sum b_j <= b_1 + 2 b_2 < 2e-6.
    tail_bound = 1.0 / math.sqrt(N1) + 2.0 / (N1 ** 1.5)
    assert tail_bound < 1.01e-6
    assert 1.0 - tail_bound > ALPHA_LOWER

    for j in range(3, 26):
        h = j + 2
        log_k = log_n / 2.0 - math.log(h)

        # p_j=4/h is a valid probability, bounded away from 1, and tends to zero.
        p = 4.0 / h
        assert 0.0 < p <= 0.8

        # A_j: mean internal degree >= 3.5 sqrt(n)/h >= 3 K_j.
        log_mu_a = math.log(3.5) + log_n / 2.0 - math.log(h)
        assert log_mu_a >= math.log(3.0) + log_k

        # Earlier blocks: mean internal degree >= n^(5/6)/h,
        # much larger than K_j; Chernoff exponent dominates log n.
        log_mu_old = 5.0 * log_n / 6.0 - math.log(h)
        assert log_mu_old - math.log(2.0) > log_k
        assert log_mu_old - math.log(8.0) > math.log(log_n)

        # A_j Chernoff exponent also dominates log(number of A_j vertices).
        assert log_mu_a - math.log(8.0) > math.log(log_n)

        # Later-block expected population and A_j crossing hazard to time n^2 vanish.
        assert math.log(2.0) - log_n / 2.0 < 0.0
        assert math.log(1.1) - log_n / 2.0 < 0.0

        # Core missing-edge mean is Theta(n^2); its Chernoff exponent dominates log n.
        log_y_exponent = 2.0 * log_n + 2.0 * math.log(ALPHA_LOWER) - math.log(80.0)
        assert log_y_exponent - math.log(8.0) > math.log(log_n)

        # The within-block maximum-clock tail is <= 1/(2 n^2).
        assert -2.0 * log_n - math.log(2.0) < 0.0

        log_n *= 3.0

    print("PASS: near-maximal all-edge gap parameter inequalities (j=3..25)")
    print("Finite regression only; asymptotic probability claims are proved in the manuscript.")


if __name__ == "__main__":
    check()
