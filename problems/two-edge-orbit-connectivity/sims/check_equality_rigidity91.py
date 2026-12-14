#!/usr/bin/env python3
"""Finite arithmetic at kappa=p(p+1), not just kappa below that value."""

import json
from check_prime_saturation91 import factor, prime


def equality_case(p, t):
    assert prime(p)
    c = p * (p + 1)
    assert t > c and all(q > c for q, _ in factor(t))
    rows = []
    bad = []
    for b in range(1, p):
        r = p * t - b
        limit = c // b - 1
        for epsilon in (1, 2):
            divisors = [ell for ell in range(1, limit + 1)
                        if r % (epsilon * ell) == 0]
            for ell in divisors:
                if r <= epsilon * ell * t:
                    bad.append([b, epsilon, ell])
            rows.append({"b": b, "epsilon": epsilon,
                         "ell_bound": limit, "dividing_ell": divisors})
    return {"p": p, "T": t, "d": p * t,
            "connectivity": c, "minimum_order": c * (t + 1),
            "all_atoms_forced_b_equals_p_by_this_check": not bad,
            "residual_local_parameters": bad, "rows": rows}


cases = [equality_case(p, t) for p, t in
         [(3, 13), (3, 29), (3, 41), (5, 43), (7, 1697), (11, 3361)]]
for case in cases:
    if case["d"] == 87:
        assert case["residual_local_parameters"] == [[2, 1, 5]]
    else:
        assert not case["residual_local_parameters"]
print(json.dumps({"scope": "Exact equality-case arithmetic only; graph and group proofs analytic",
                  "cases": cases}, indent=2, sort_keys=True))
