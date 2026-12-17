#!/usr/bin/env python3
"""Independent numerical regression for the sqrt(n) graphon construction."""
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
    b1 = math.exp(log_lambda(1) - log_n(1))
    tail = 2.0 * math.exp(log_lambda(2) - log_n(2))
    assert b1 + tail < 0.017
    for j in range(1, 30):
        log_ratio = (log_lambda(j + 1) - log_lambda(j)
                     + log_n(j) - log_n(j + 1))
        assert log_ratio <= math.log(4.0) - log_n(j)
    for j in range(5, 141):
        ln, lk, lp = log_n(j), log_k(j), log_n(j - 1)
        cheb_log = logadd(-lk / 3.0, math.log(3.0) - 2.0 * lk / 3.0)
        assert cheb_log < math.log(0.5)
        lm = ln + log_lambda(j - 1) - lp
        assert lm - lk > 100.0
        assert lm > math.log(256.0) + math.log(ln)
        assert lm - math.log(64.0) > math.log(2.0 * ln)
        later_log = math.log(2.0) + log_lambda(j + 1) + ln - log_n(j + 1)
        assert later_log < -100.0
        cross_log = math.log(5.0) + lk + math.log(lk) - 3.0 * ln
        assert cross_log < -100.0
        log_r = (math.log(2.0) + 2.0 * lk / 3.0
                 + math.log1p(-0.5 * math.exp(-2.0 * lk / 3.0)))
        assert log_r > math.log(2.0 * math.e)
        log_tail_exponent = log_r + math.log(log_r - math.log(2.0 * math.e))
        assert log_tail_exponent > math.log(math.log(5.0) + lk + 10.0)
        assert log_lambda(j - 1) - lp < math.log(0.1)

        # Quantitative discrete gap: core contributes >= alpha^2 n^(3/2)/32
        # missing rate-one edges; the exceptional cut's total rate is <=5n^-5/2.
        alpha = 0.983
        log_gap = math.log(alpha * alpha / 32.0) + 1.5 * ln
        assert log_gap > 100.0
        assert math.log(5.0) - 0.5 * ln < -100.0  # rate * n^2 -> 0
        assert math.log(3.0 * ln) < 2.0 * ln    # 3 log n < n^2
        assert -math.log(2.0) - ln < -100.0    # max rate-one clock > 3 log n
    print("PASS: independent block, degree, cross-edge, and n^(3/2) discrete-gap "
          "majorants (j=5..140)")

if __name__ == "__main__":
    audit()
