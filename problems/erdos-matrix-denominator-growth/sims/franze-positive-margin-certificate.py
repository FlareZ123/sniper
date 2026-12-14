#!/usr/bin/env python3
"""Exact rational certificate for Franze's dimension-two positive margin.

No numerical integration, floating point, external package, or source-table
rounding is used.  The analytic identities and remainder estimates that this
finite certificate instantiates are proved in franze-endpoint-audit-agent122.md.

We certify J = exp(2 gamma) * (I1 - 2 I2 - 2 I3 - 2 I4) > 9/100000
for u = 17581/10000 and P(w) = w + 267671/1000000.
"""

from fractions import Fraction as Q
from math import factorial


def harmonic(n):
    return sum((Q(1, j) for j in range(1, n + 1)), Q(0))


def certify():
    u = Q(17581, 10000)
    a = Q(267671, 1000000)
    t = u - 1
    assert 0 < t < 1 and a > 0

    # log(t) = 2 sum_{j >= 0} r^(2j+1)/(2j+1), r=(t-1)/(t+1)<0.
    # Every omitted term is negative.  Its absolute sum is at most
    # 2 |r|^(2K+1) / ((2K+1)(1-r^2)).
    r = (t - 1) / (t + 1)
    K = 12
    log_approx = 2 * sum(
        (r ** (2 * j + 1) / (2 * j + 1) for j in range(K)), Q(0)
    )
    log_error = 2 * abs(r) ** (2 * K + 1) / ((2 * K + 1) * (1 - r * r))
    log_lo, log_hi = log_approx - log_error, log_approx
    assert -1 < r < 0 and log_lo < log_hi < 0

    # The uncorrected integral, with j2'(v) replaced by exp(-2 gamma)*v.
    J0 = (
        (2 * a + a * a) * t * t / 2
        + (1 + a) * t**3 / 3
        + t**4 / 12
        + Q(1, 8)
        - 2 * (u + a) / 9
        - u * a * a
    )

    # A(p,n)=integral_0^t w^p(t-w)^n dw.
    # The corresponding log(w) integral is
    # A(p,n) * (log(t) + H_p - H_(p+n+1)).
    def A(p, n):
        return t ** (p + n + 1) * Q(
            factorial(p) * factorial(n), factorial(p + n + 1)
        )

    # Truncate h(1+s)=(1+s)log(1+s)-s at n=N, where
    # h(1+s)=sum_{n>=2} (-1)^n s^n/(n(n-1)).
    # Integral of F(w) h(u-w) is affine in log(t).
    N = 40
    correction_const = Q(0)
    correction_log = Q(0)
    for n in range(2, N + 1):
        A0, A1, A2 = (A(p, n) for p in range(3))
        coeff = Q((-1) ** n, n * (n - 1))
        correction_const += coeff * (
            2 * a * A1
            + a * a * A0
            + 2 * A2 * (harmonic(2) - harmonic(n + 3))
            + 4 * a * A1 * (harmonic(1) - harmonic(n + 2))
            + 2 * a * a * A0 * (harmonic(0) - harmonic(n + 1))
        )
        correction_log += coeff * (2 * A2 + 4 * a * A1 + 2 * a * a * A0)

    J_const = J0 - 2 * correction_const
    J_log = -2 * correction_log
    J_at_lo = J_const + J_log * log_lo
    J_at_hi = J_const + J_log * log_hi

    # Alternating remainder is <= t^(N+1)/(N(N+1)) pointwise.
    # Integral_0^t |F(w)| dw <= 2a+3a^2+2/9, using t<1.
    h_error = (
        2 * t ** (N + 1) / (N * (N + 1)) * (2 * a + 3 * a * a + Q(2, 9))
    )
    J_lo = min(J_at_lo, J_at_hi) - h_error
    J_hi = max(J_at_lo, J_at_hi) + h_error

    # These are exact comparisons of rational integers, not decimal tests.
    assert J_lo > Q(9, 100000)
    assert J_hi < Q(1, 10000)
    assert h_error < Q(1, 50000000)

    # Safe fixed sieve level.  It leaves a positive power, not just log slack.
    b = Q(4517, 1000)
    level_exponent = (1 + 2 * u) / b
    epsilon = 1 - level_exponent
    assert level_exponent == Q(22581, 22585)
    assert epsilon == Q(4, 22585) > 0

    print("PASS: 9/100000 < exp(2 gamma) * I < 1/10000")
    print("PASS: exact rational Taylor-integral enclosure; N=40, K=12")
    print("PASS: h remainder < 1/50000000")
    print("PASS: b=4517/1000, level exponent=22581/22585, epsilon=4/22585")


if __name__ == "__main__":
    certify()
