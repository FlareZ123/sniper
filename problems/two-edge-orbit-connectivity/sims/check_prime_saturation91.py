#!/usr/bin/env python3
"""Exact arithmetic witnesses for the Agent91 shape-(L) rough-label criterion.

No graph enumeration is claimed. This checks only the stated integer hypotheses
and all finite local arc-orbit possibilities after the analytic reduction.
Standard library only; deterministic and self-contained.
"""

import json
from math import isqrt, lcm


def factor(n):
    out = []
    q = 2
    while q * q <= n:
        exponent = 0
        while n % q == 0:
            n //= q
            exponent += 1
        if exponent:
            out.append([q, exponent])
        q += 1
    if n > 1:
        out.append([n, 1])
    return out


def prime(n):
    return n >= 2 and all(n % q for q in range(2, isqrt(n) + 1))


def criterion(p, t):
    assert prime(p)
    bound = p * (p + 1) - 1
    assert t > bound
    tf = factor(t)
    assert all(q > bound for q, _ in tf)
    rows = []
    tested = 0
    bad = []
    for b in range(1, p):
        degree = p * t - b
        limit = bound // b - 1
        for epsilon in (1, 2):
            divisors = []
            for ell in range(1, limit + 1):
                tested += 1
                if degree % (epsilon * ell) == 0:
                    divisors.append(ell)
                    if degree <= epsilon * ell * t:
                        bad.append([b, epsilon, ell])
            rows.append({"b": b, "epsilon": epsilon,
                         "degree": degree, "degree_factorization": factor(degree),
                         "ell_bound": limit, "dividing_ell": divisors})
    assert not bad, bad
    return {"p": p, "T": t, "T_factorization": tf, "d": p * t,
            "exact_connectivity": p * (p + 1),
            "construction_order": p * (p + 1) * (t + 1),
            "local_pairs_tested": tested, "bad_pairs": bad, "rows": rows}


def main():
    selected = [(3, 13), (3, 29), (3, 41), (5, 43), (7, 1697), (11, 3361)]
    data = {"scope": "Finite arithmetic obligations only; graph reduction is analytic",
            "cases": [criterion(p, t) for p, t in selected],
            "moduli": {str(p): str(2 * lcm(*range(1, p * (p + 1))))
                       for p in (2, 3, 5, 7, 11)}}
    print(json.dumps(data, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
