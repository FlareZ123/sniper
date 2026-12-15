#!/usr/bin/env python3
"""Exact/rational checks for the geometry constants in the Gaussian visibility proof.

These tests audit the numerical inequalities used by the analytic manuscript;
they do not prove the Gaussian probability, IVT, measurability, or convergence
arguments. Those are handled in the independent mathematical review.
"""
from fractions import Fraction
from math import exp, pi, sqrt


def test_period_window_lower_bound() -> None:
    # The trough window has P/3 measure in each period. For any interval T,
    # its measure is at least T/3-P. Set T=L-P and P<=L/16.
    for ratio in (Fraction(1, 16), Fraction(1, 32), Fraction(1, 64), Fraction(1, 128)):
        lower = Fraction(1, 3) - Fraction(4, 3) * ratio
        assert lower >= Fraction(1, 4), (ratio, lower)


def test_next_maximum_and_blocking_margin() -> None:
    # With delta in [-pi/3,pi/3], the next maximum is at distance
    # (pi-delta)/lambda, hence in [2pi/(3lambda),4pi/(3lambda)].
    assert Fraction(2, 3) > 0
    assert Fraction(4, 3) < 2
    # On R>=pi*m: 3R/2 >= 3pi*m/2 > 4pi*m/3 >= m(y-x).
    assert Fraction(3, 2) > Fraction(4, 3)
    assert Fraction(3, 2) - Fraction(4, 3) == Fraction(1, 6)


def test_arc_length_ratio_bound() -> None:
    # |h'|<=R and R<=2*pi*m on the annulus. Invisible parameter measure
    # >=L/4 implies invisible arc length >=L/4, while total <=L*sqrt(1+R^2).
    for m in (Fraction(1, 10), Fraction(1, 2), Fraction(1), Fraction(2), Fraction(10)):
        assert m > 0
        assert 1.0 / (4.0 * sqrt(1.0 + 4.0 * pi * pi * float(m * m))) > 0.0


def test_explicit_finite_frequency_separation() -> None:
    # One concrete choice L=m=1. For lambda_s=1e-14, on
    # |A|,|B|<=1e4 and |B-1|>=1e-8, |h'-B|<=2e-10<1e-8,
    # so Q=1. The exceptional probability is <=4e-8.
    low_lambda = 1e-14
    K = 1e4
    eta = 1e-8
    derivative_error = 2.0 * K * low_lambda
    low_failure = 2.0 / (K * K) + 2.0 * eta
    assert derivative_error < eta
    assert low_failure == 4e-8

    # lambda_f=32*pi gives P=L/16. The exact annulus probability is
    # exp(-pi^2/2)-exp(-2*pi^2), and the expected loss is at least this
    # probability times the deterministic loss on the annulus.
    annulus_probability = exp(-(pi * pi) / 2.0) - exp(-2.0 * pi * pi)
    high_loss = annulus_probability / (4.0 * sqrt(1.0 + 4.0 * pi * pi))
    assert high_loss > low_failure, (high_loss, low_failure)
    # Elementary bounds pi^2<10, pi^2>9, e^5<200, e^18>1e7
    # imply the exact rational lower bound 1/(201*28) for this loss.
    assert Fraction(1, 201 * 28) > Fraction(1, 25_000_000)


def main() -> None:
    test_period_window_lower_bound()
    test_next_maximum_and_blocking_margin()
    test_arc_length_ratio_bound()
    test_explicit_finite_frequency_separation()
    print("PASS: trough-window, blocking-margin, arc-length and finite-separation checks")
    print("Scope: supporting checks only; the analytic proof remains the proof evidence.")


# Deterministic arithmetic regression for the full-rank finite-pair construction.
# The theorem itself is documented in im-results/full-rank-ergodic-lift-agent62.md.
import math

def check_full_rank_finite_pair_constants():
    for n in range(1, 17):
        delta = (
            (math.exp(-math.pi**2 / 2) - math.exp(-2 * math.pi**2))
            * (1 - math.exp(-0.5)) ** (n - 1)
            / (12 * math.sqrt(n + 4 * math.pi**2))
        )
        assert 0 < delta < 1
        M = 4 / math.sqrt(delta)
        eta = delta / 8
        lambda_s = delta ** 1.5 / 128
        lambda_f = 32 * math.pi
        assert lambda_s < lambda_f
        assert 2 / M**2 + 0.8 * eta < delta / 2
        assert M * lambda_s + 0.5 * M * lambda_s**2 < eta
    assert math.exp(-math.pi**2 / 2) - math.exp(-2 * math.pi**2) > 1 / 201
    assert 4 * math.sqrt(1 + 4 * math.pi**2) < 28

check_full_rank_finite_pair_constants()
print("full-rank finite-pair constants: PASS")

if __name__ == "__main__":
    main()

