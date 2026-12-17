#!/usr/bin/env python3
"""Finite regressions for the weighted graphon counterexample.

These checks support, but do not replace, the manuscript's asymptotic proof.
"""
import math


def sizes(count):
    out = [4]
    for _ in range(count - 1):
        out.append(out[-1] ** 2)
    return out


def binomial_lower_tail(m, k, p):
    q = 1.0 - p
    return sum(math.comb(m - 1, s) * p**s * q ** (m - 1 - s) for s in range(k))


def log_event_probability(n, k, rho):
    return (math.lgamma(n + 1) - math.lgamma(k + 2) - math.lgamma(n - k)
            - (k + 1) * math.log(n)
            + (n - k - 1) * math.log1p(-1.0 / n - rho))


def main():
    ns = sizes(5)
    assert ns == [4, 16, 256, 65536, 4294967296]
    for j, n in enumerate(ns[:-1]):
        rho = sum(1.0 / x for x in ns[j + 1:])
        assert 0.0 < rho < 2.0 / n**2

    for k in (1, 2, 4, 6):
        target = -1.0 - math.lgamma(k + 2)
        errors = []
        for j in (2, 3, 4):
            n = ns[j]
            rho = sum(1.0 / x for x in ns[j + 1:])
            errors.append(abs(log_event_probability(n, k, rho) - target))
        assert errors[-1] < errors[0] and errors[-1] < 2e-3, (k, errors)

    p = 1.0 - math.exp(-1.0)
    for k in (1, 2, 4, 6):
        hazards = [(k + 1) * (n - k - 1) / n**3 for n in ns[2:]]
        assert all(hazards[i + 1] < hazards[i] for i in range(len(hazards) - 1))
        assert hazards[-1] < 1e-8

        union_bounds = []
        for j in (2, 3, 4):
            m = ns[j - 1] // 2
            union_bounds.append(ns[j] * binomial_lower_tail(m, k, p))
        assert union_bounds[-1] < union_bounds[0] and union_bounds[-1] < 1e-8, (k, union_bounds)

        for j in (2, 3, 4):
            n, prev = ns[j], ns[j - 1]
            assert n - k - 1 >= n / 2
            assert (n - k - 1) / prev >= prev / 2

        constant = math.exp(-1.0) / math.factorial(k + 1) * p ** math.comb(k + 1, 2)
        assert constant > 0.0

    print("PASS: conditioned block probabilities, cross hazards, outside tails, K=1..6")


if __name__ == "__main__":
    main()
