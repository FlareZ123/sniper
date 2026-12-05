#!/usr/bin/env python3
"""Numerical diagnostics for the theta=0 trace-period companion.

The proof is analytic. These finite sums and quadratures are diagnostics,
not interval-certified proofs of the displayed decimal constants.
"""

import json
import math
import time

import mpmath as mp
import numpy as np


def kernel_integral(dps):
    with mp.workdps(dps):
        epsilon = mp.mpf("0.005")
        endpoint = mp.mpf(160)
        area = mp.pi**2 / 12

        def occupancy(u):
            q = mp.exp(-u)
            return 1 - mp.qp(q, q*q, maxterms=100000)

        points = [epsilon, mp.mpf(".02"), mp.mpf(".05"), mp.mpf(".1"),
                  mp.mpf(".25"), mp.mpf(".5"), 1, 2, 4, 8, 16, 32, 64, 100,
                  endpoint]
        value = epsilon + mp.quad(occupancy, points)
        return {
            "dps": dps,
            "J": mp.nstr(value, dps-5),
            "kappa": mp.nstr(value/mp.sqrt(area), dps-5),
            "omitted_near_zero_bound":
                mp.nstr(2*epsilon*mp.exp(-area/epsilon), 8),
            "omitted_tail_bound":
                mp.nstr(-mp.log1p(-mp.exp(-endpoint)), 8),
        }


def primes_up_to(limit):
    sieve = np.ones(limit+1, dtype=np.bool_)
    sieve[:2] = False
    for p in range(2, math.isqrt(limit)+1):
        if sieve[p]:
            sieve[p*p::p] = False
    return np.flatnonzero(sieve)


def logf_weights(r, limit, weighted):
    indices = np.arange(limit+1, dtype=np.float64)
    factors = np.log1p(np.exp(-indices/r))
    factors[0] = 0
    if weighted:
        for j in range(1, min(64, limit)+1):
            v = math.exp(-j/r)
            term = 1.0
            total = 1.0
            for m in range(1, 1000):
                term *= v / (m**j)
                total += term
                if term < 1e-19:
                    break
            factors[j] = math.log(total)
    return factors


def finite_boltzmann_mean(r, weighted):
    limit = math.ceil(40*r)
    factors = logf_weights(r, limit, weighted)
    mean = 0.0
    for p_value in primes_up_to(limit):
        p = int(p_value)
        power = p
        while power <= limit:
            log_absence = -float(np.sum(factors[power::power]))
            mean += math.log(p)*(-math.expm1(log_absence))
            if power > limit//p:
                break
            power *= p
    # log L of all omitted parts is bounded by the sum of their log sizes.
    # P(m_j>0) <= e*exp(-j/r), yielding this explicit integral bound
    # for the omitted expected log-LCM (j>=limit+1).
    tail_bound = math.e*r*(math.log(limit+1)+r/(limit+1))*math.exp(-limit/r)
    return {
        "r": r,
        "model": "factorial_weight" if weighted else "distinct_parts",
        "cutoff": limit,
        "mean_log_period": mean,
        "mean_over_r": mean/r,
        "omitted_mean_bound": tail_bound,
    }


def main():
    started = time.monotonic()
    result = {
        "constant": [kernel_integral(35), kernel_integral(55)],
        "finite_boltzmann_means": [
            finite_boltzmann_mean(r, weighted)
            for r in [10, 30, 100, 300, 1000, 3000, 10000]
            for weighted in [False, True]
        ],
        "notes": [
            "Boltzmann means are unconditioned; the proof separately conditions total size.",
            "At j>64 the weighted mean uses the distinct factor, with total error O(2^-64).",
            "Decimal quadrature is diagnostic; analytic endpoint bounds are reported.",
        ],
    }
    result["seconds"] = time.monotonic()-started
    with open("bp-trace-period-zero.json", "w", encoding="utf-8") as handle:
        json.dump(result, handle, indent=2)
        handle.write("\n")
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
