#!/usr/bin/env python3
"""Diagnostic for the weighted balanced-hole local limit.

Uses the degree-ten positive trial profile from the central optimizer note as
an approximation to the continuum potential. It is NOT the exact finite-n
entropy optimizer and the output is diagnostic, not a proof certificate.
Only the Python standard library is used.
"""
from collections import defaultdict
from math import pi, sqrt

# Coefficients of 1e-10 * sum_j A_j x^j, the positive even trial profile.
A = (
    6933502552, 5937728634, 7136376541, 1758127658, 7923722665,
    -46327560096, 101007837954, -161228350504, 146660348751,
    -64919712584, 10839616875,
)


def trial_profile(x):
    return 1e-10 * sum(c * x**j for j, c in enumerate(A))


def subset_sum_weights(n, m):
    r = (n - 1) // 2
    labels = range(-r, r + 1)
    g = {i: 1.0 / trial_profile(abs(2 * i / n)) for i in labels}
    dp = [defaultdict(float) for _ in range(m + 1)]
    dp[0][0] = 1.0
    seen = 0
    for i in labels:
        seen += 1
        for k in range(min(m, seen), 0, -1):
            for s, weight in tuple(dp[k - 1].items()):
                dp[k][s + i] += weight * g[i]
    return dp[m], g


def zero_sum_probability(coeff):
    convolution = defaultdict(float)
    for s, a in coeff.items():
        for t, b in coeff.items():
            convolution[s + t] += a * b
    numerator = sum(a * convolution.get(-s, 0.0) for s, a in coeff.items())
    total = sum(coeff.values())
    return numerator / total**3


def saddlepoint_e_m(g, m):
    lo, hi = 0.0, 1.0

    def mean(tau):
        return sum(tau * x / (1.0 + tau * x) for x in g.values())

    while mean(hi) < m:
        hi *= 2.0
    for _ in range(100):
        mid = (lo + hi) / 2.0
        if mean(mid) < m:
            lo = mid
        else:
            hi = mid
    tau = (lo + hi) / 2.0
    q = [tau * x / (1.0 + tau * x) for x in g.values()]
    variance = sum(x * (1.0 - x) for x in q)
    product = 1.0
    for x in g.values():
        product *= 1.0 + tau * x
    estimate = product / (tau**m * sqrt(2.0 * pi * variance))
    return estimate


def check(n, m):
    coeff, g = subset_sum_weights(n, m)
    probability = zero_sum_probability(coeff)
    total = sum(coeff.values())
    sigma2 = sum(i * i * g[i] for i in g) / sum(g.values())
    gaussian = 1.0 / sqrt(2.0 * pi * 3.0 * m * sigma2)
    saddle = saddlepoint_e_m(g, m)
    return {
        "n": n,
        "m": m,
        "P(sum=0)": probability,
        "Gaussian": gaussian,
        "ratio": probability / gaussian,
        "e_m": total,
        "saddlepoint_e_m": saddle,
        "e_m_ratio": total / saddle,
    }


if __name__ == "__main__":
    for n, m in ((21, 3), (21, 5), (51, 3), (51, 5), (51, 10),
                 (101, 3), (101, 5), (101, 10), (101, 20),
                 (201, 3), (201, 5), (201, 10), (201, 20)):
        print(check(n, m))
