#!/usr/bin/env python3
"""Finite regression for the amplified graphon hitting-time gap.

This checks deterministic parameter inequalities in logarithmic scale only.
It is not a proof of any probabilistic limit; see the accompanying manuscript.
"""
from __future__ import annotations

import math

N1 = 10_000
ALPHA_LOWER = 0.98
log_n = math.log(N1)
log8 = math.log(8.0)


def logadd(a: float, b: float) -> float:
    m = max(a, b)
    return m + math.log(math.exp(a - m) + math.exp(b - m))


def check() -> None:
    global log_n
    for j in range(1, 21):
        # log(floor(sqrt(n)/8)); for j >= 2 the floor is negligible.
        log_k = math.log(max(1, math.floor(math.exp(log_n / 2) / 8))) if j == 1 else log_n / 2 - log8

        # The exceptional block has >= 0.9 sqrt(n) vertices, exceeding 4 K.
        assert math.log(0.9) + log_n / 2 > math.log(4.0) + log_k

        # Earlier blocks have minimum expected size n^(5/6).
        if j > 1:
            log_m = 5.0 * log_n / 6.0
            assert log_m - math.log(2.0) > logadd(math.log(4.0) + log_k, math.log(2.0))
            assert log_m - math.log(64.0) > math.log(log_n + log_k)

        # Later-block expected population and crossing hazard up to time n^2 vanish.
        assert math.log(2.0) - log_n / 2 < 0
        assert math.log(1.1) - log_n / 2 < 0

        # Uniform core-edge Chernoff exponent dominates log K for a union over K.
        log_exponent = 2.0 * log_n + 2.0 * math.log(ALPHA_LOWER) - math.log(256.0) - log_k
        assert log_exponent > math.log(log_k)

        log_n *= 3.0

    print("PASS: amplified graphon linear-order gap parameter inequalities (j=1..20)")
    print("Finite regression only; asymptotic probability claims are proved in the manuscript.")


if __name__ == "__main__":
    check()
