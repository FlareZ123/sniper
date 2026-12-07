#!/usr/bin/env python3
"""Finite diagnostic for the q=1 rectangular terminal-block crossover.

Uses the exact integer square coefficients from naples_aggregate79.py and the
exact Borel--Tanner mass in log form. The omitted q_l tail is extrapolated from
q_l ~ A l^(-3/2); this is a diagnostic, not a proof or a certified interval.
"""

import argparse
import json
import math

from naples_aggregate79 import scalar_counts

TAU_Q1_APPROX = 0.40352331036


def log_borel_tanner(h: int, k: int, tau: float) -> float:
    if k == 0:
        return -h * tau
    radius = tau * math.exp(-tau)
    return (
        math.log(h)
        + (k - 1) * math.log(h + k)
        + k * math.log(radius)
        - math.lgamma(k + 1)
        - h * tau
    )


def normal_mass_two_sigma() -> float:
    return math.erf(2 / math.sqrt(2))


def run(h: int, d_target: float) -> dict:
    tau = TAU_Q1_APPROX
    a = tau / (1 - tau)
    v = tau / (1 - tau) ** 3
    radius = tau * math.exp(-tau)
    s = math.sqrt(h * v)
    mean_s = h * a
    n = round(mean_s + d_target * s)
    delta = n - mean_s
    d = delta / s
    if delta <= 0:
        raise ValueError("this diagnostic is for the positive two-saddle regime")

    # Eight standard deviations below the central S_h peak make the omitted
    # lower tail negligible for this finite diagnostic.
    cutoff = min(n, math.ceil(delta + 8 * s))
    coeffs = scalar_counts(cutoff, 1)
    log_q = [
        math.log(value) - math.lgamma(ell + 1) + ell * math.log(radius)
        for ell, value in enumerate(coeffs)
    ]
    q = [math.exp(value) for value in log_q]

    c = math.sqrt(tau / (2 * math.pi * (1 - tau)))
    partial_b = sum(q)
    tail_denominator = 1 - 2 * c / math.sqrt(cutoff)
    if tail_denominator <= 0:
        raise ValueError("increase h: the asymptotic tail correction is not useful yet")
    b_est = partial_b / tail_denominator
    a_est = c * b_est
    a_tail = q[-1] * cutoff ** 1.5

    log_p0 = log_borel_tanner(h, n, tau)
    log_lambda = math.log(c) - 1.5 * math.log(delta) - log_p0
    lam = math.exp(log_lambda) if log_lambda < 700 else math.inf
    if log_lambda >= 0:
        bulk_fraction = 1 / (1 + math.exp(-log_lambda))
    else:
        exp_lambda = math.exp(log_lambda)
        bulk_fraction = exp_lambda / (1 + exp_lambda)
    endpoint_fraction = 1 - bulk_fraction

    log_w = [
        log_q[ell] + log_borel_tanner(h, n - ell, tau)
        for ell in range(cutoff + 1)
    ]
    top = max(log_w)
    unnormalized = [math.exp(value - top) for value in log_w]
    total = sum(unnormalized)
    probs = [value / total for value in unnormalized]

    endpoint_cut = int(delta / 2)
    bulk_lo = max(0, int(delta - 2 * s))
    bulk_hi = min(cutoff, int(delta + 2 * s))
    endpoint_mass = sum(probs[:endpoint_cut + 1])
    bulk_mass = sum(probs[bulk_lo:bulk_hi + 1])
    mean_l = sum(ell * probability for ell, probability in enumerate(probs))
    return {
        "h": h,
        "n": n,
        "delta": delta,
        "s": s,
        "d": d,
        "cutoff": cutoff,
        "A_tail_estimate": a_tail,
        "A_from_cB_estimate": a_est,
        "B_estimate": b_est,
        "lambda_from_exact_p0_and_tau_approx": lam,
        "endpoint_mass_L_le_delta_over_2": endpoint_mass,
        "predicted_endpoint_fraction": endpoint_fraction,
        "bulk_mass_within_2s": bulk_mass,
        "predicted_bulk_mass_within_2s": bulk_fraction * normal_mass_two_sigma(),
        "mean_L": mean_l,
        "predicted_mean_L": bulk_fraction * delta,
        "interpretation": "diagnostic only; tau and the B_* tail correction are numerical estimates",
    }


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--h", type=int, default=5000)
    parser.add_argument("--d", type=float, default=3.5)
    args = parser.parse_args()
    print(json.dumps(run(args.h, args.d), indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
