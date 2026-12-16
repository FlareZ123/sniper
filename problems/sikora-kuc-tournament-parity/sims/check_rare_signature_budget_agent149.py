#!/usr/bin/env python3
"""Deterministic checks of the scalar rare-signature budget inequalities.

CI-triggered exact revision: the branch-push workflow is registered on main.

This does not test the probabilistic independence or analytic hypotheses in
rare-signature-conditioning-agent149.md.
"""
import math


def check_budget(alpha, beta, j1, c, eta):
    gamma = alpha * (-math.log1p(-beta)) / j1
    h = gamma / (4.0 * math.log(2.0))
    assert h * math.log(2.0) < gamma / 2.0
    ratio = h / (2.0 * c * eta)
    assert ratio >= math.exp(2.0)
    s = math.log(ratio)
    exponent_per_k = -s * h + c * eta * (2.0 * math.exp(s) - 1.0)
    assert exponent_per_k <= -h - c * eta + 1e-12
    low_per_k = h * math.log(2.0) - gamma
    assert low_per_k <= -gamma / 2.0 + 1e-12
    return gamma, h, exponent_per_k, low_per_k


def compatibility_ratio(alpha, j1, c, c0, power, eta):
    beta = c0 * eta**power
    gamma = alpha * (-math.log1p(-beta)) / j1
    required_rhs = gamma / (8.0 * math.exp(2.0) * math.log(2.0))
    return c * eta / required_rhs


def poisson_atoms(mu):
    e = math.exp(-mu)
    return (e, e * mu * mu / 2.0, e * mu, e * mu**3 / 6.0)


def main():
    checked = 0
    for alpha in (0.1, 0.25, 0.5, 0.9):
        for beta in (0.01, 0.05, 0.2, 0.45):
            for j1 in (1, 2, 4, 8, 16):
                for c in (0.25, 1.0, 3.0, 10.0):
                    gamma = alpha * (-math.log1p(-beta)) / j1
                    h = gamma / (4.0 * math.log(2.0))
                    eta = h / (4.0 * c * math.exp(2.0))
                    check_budget(alpha, beta, j1, c, eta)
                    checked += 1
    atom_checks = 0
    for lo, hi in ((0.01, 0.1), (0.1, 1.0), (0.5, 2.0), (1.0, 5.0)):
        minimum = math.inf
        for q in range(1001):
            mu = lo + (hi - lo) * q / 1000.0
            vals = poisson_atoms(mu)
            assert all(v > 0.0 for v in vals)
            minimum = min(minimum, *vals)
            atom_checks += 1
        assert minimum > 0.0
    power_checks = 0
    for power in (2, 4, 8):
        ratios = [compatibility_ratio(0.5, 4, 1.0, 0.1, power, eta)
                  for eta in (1e-2, 1e-3, 1e-4)]
        assert ratios[1] > ratios[0] * 5.0
        assert ratios[2] > ratios[1] * 5.0
        power_checks += len(ratios)
    for k in (1, 2, 7, 31, 100, 1000):
        for h in (0.001, 0.01, 0.1, 0.25):
            nmax = math.ceil(h * k) - 1
            for n in range(max(0, nmax + 1)):
                assert 2.0**n <= math.exp(h * k * math.log(2.0)) * (1.0 + 1e-12)
    print(f"PASS: {checked} fixed-beta parameter combinations; {atom_checks} raw Poisson-atom samples; {power_checks} eta-power obstruction checks; low-count weight bound.")


if __name__ == "__main__":
    main()
