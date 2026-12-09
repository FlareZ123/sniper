#!/usr/bin/env python3
"""Exact completion of the (p,1,2,p-1) family for p=3,...,29.

For p=3,...,27, certify a rational-interval finite prefix and a common
512-step matrix contraction that proves every remaining slack positive.
For p=28,29, certify unique maximum at depth12 by finite crossproducts
and four tail seeds. Only standard-library integer arithmetic is used.
"""

from __future__ import annotations

import argparse
import json
from fractions import Fraction

DEN = 10**80
ZERO, ONE = (0, 0), (DEN, DEN)


def integer(n):
    return n*DEN, n*DEN


def rational(a, b=1):
    assert b > 0
    return a*DEN//b, -((-a*DEN)//b)


def add(a, b):
    return a[0]+b[0], a[1]+b[1]


def neg(a):
    return -a[1], -a[0]


def sub(a, b):
    return add(a, neg(b))


def mul(a, b):
    products = [a[i]*b[j] for i in (0, 1) for j in (0, 1)]
    return min(products)//DEN, -((-max(products))//DEN)


def div(a, b):
    assert b[0] > 0
    floors = [a[i]*DEN//b[j] for i in (0, 1) for j in (0, 1)]
    ceils = [-((-a[i]*DEN)//b[j]) for i in (0, 1) for j in (0, 1)]
    return min(floors), max(ceils)


def dot(a, b):
    result = ZERO
    for x, y in zip(a, b):
        result = add(result, mul(x, y))
    return result


def abs_bound(a):
    return max(abs(a[0]), abs(a[1]))


def norm_bound(matrix):
    return max(sum(abs_bound(x) for x in row) for row in matrix)


def beta_interval(p):
    def numerator(x):
        return x**4-p*x**3*DEN-x*x*DEN**2-2*x*DEN**3-(p-1)*DEN**4
    low, high = p*DEN, (p+1)*DEN
    assert numerator(low) < 0 < numerator(high)
    while high-low > 1:
        mid = (low+high)//2
        if numerator(mid) < 0:
            low = mid
        else:
            high = mid
    assert numerator(low) < 0 < numerator(high)
    return low, high


def certify_equality(p):
    beta = beta_interval(p)
    A = sub(beta, integer(p))
    C = div(integer(p-1), beta)
    B = div(add(integer(2), C), beta)
    top = [neg(A), neg(B), neg(C)]
    power = [[ONE, ZERO, ZERO], [ZERO, ONE, ZERO], [ZERO, ZERO, ONE]]
    powers = []
    max_norm = 0
    for r in range(512):
        powers.append(power)
        max_norm = max(max_norm, norm_bound(power))
        power = [[dot(top, [power[i][j] for i in range(3)]) for j in range(3)],
                 power[0], power[1]]
    M512 = power
    contraction = norm_bound(M512)
    assert max_norm < 2*DEN
    assert 5*contraction < 4*DEN

    beta2 = mul(beta, beta)
    V = div(add(add(beta2, mul(integer(2), beta)), integer(p)),
            sub(mul(beta2, beta), ONE))
    sum_K = Fraction(4*p+12, 2*p+1)
    K_exact = [(p+4-sum_K)/(2*p-2), (p+5-sum_K)/(2*p-2),
               (2*p+3-sum_K)/(2*p-2)]
    assert min(K_exact) > Fraction(1, 2)
    K = [rational(v.numerator, v.denominator) for v in K_exact]
    R = [V, sub(mul(V, integer(p+1)), ONE),
         sub(mul(V, integer(p*p+p+2)), integer(p+3))]
    state = [sub(R[2], K[2]), sub(R[1], K[1]), sub(R[0], K[0])]
    assert max(abs_bound(v) for v in state) < DEN
    min_slack, min_at = min((v[0], n) for n, v in enumerate(R))
    for block in range(7):
        for r in range(512):
            n = 2+512*block+r
            e = dot(powers[r][0], state)
            slack = add(e, K[n % 3])
            assert slack[0] > 0, (p, n, slack)
            if slack[0] < min_slack:
                min_slack, min_at = slack[0], n
        state = [dot(row, state) for row in M512]
    # For every n=2+512k+r with k>=7:
    # |e_n| < 2*(4/5)^k < 1/2 < K_(n mod3).
    assert 2*Fraction(4, 5)**7 < Fraction(1, 2)
    # A concise downward-rounded rational bound, verified positive exactly.
    display_den = 10**12
    lower_num = min_slack*display_den//DEN
    assert lower_num > 0
    return {
        "p": p,
        "beta_bracket_numerators": list(beta),
        "beta_bracket_denominator": str(DEN),
        "checked_slack_indices": [0, 3585],
        "prefix_slack_lower_bound": str(Fraction(lower_num, display_den)),
        "index_of_smallest_certified_lower_endpoint": min_at,
        "initial_state_norm_upper_bound": "1",
        "maximum_remainder_power_norm_upper_bound": "2",
        "M512_norm_upper_bound": "4/5",
        "periodic_slack_lower_bound": "1/2",
        "tail_slack_lower_bound": str(Fraction(1, 2)-2*Fraction(4, 5)**7),
    }


def certify_gap(p, tail_start):
    end = tail_start+3
    t, c = [p, 1, 2, p-1], [1, 2, p]
    P, Q = [1], [0]
    for n in range(1, end+1):
        P.append(sum(t[j-1]*P[n-j] for j in range(1, min(n, 4)+1))+int(n < 4))
        Q.append((Q[n-3] if n >= 3 else 0)+
                 sum(c[j-1]*P[n-j] for j in range(1, min(n, 3)+1)))
    a, b = Q[12], P[12]
    W = [a*pn-b*qn for pn, qn in zip(P, Q)]
    assert [n for n, value in enumerate(W) if value == 0] == [12]
    assert all(value >= 0 for value in W)
    assert all(value > 2*b for value in W[tail_start:])
    for n in range(4, end+1):
        assert W[n] == sum(t[j-1]*W[n-j] for j in range(1, 5))-b*(p+3+c[(n-1) % 3])
    kappa = min(Fraction(W[n]-2*b, P[n]) for n in range(tail_start, end+1))
    assert kappa > 0
    return {
        "p": p,
        "unique_maximizing_depth": 12,
        "checked_prefix_indices": [0, end],
        "tail_seed_indices": [tail_start, end],
        "P12": b,
        "Q12": a,
        "P_prefix": P,
        "Q_prefix": Q,
        "crossproduct_prefix": W,
        "critical_exponent": str(2*p-1+Fraction(a, b)),
        "strict_gap_lower_bound": str(kappa/b),
    }


def certify():
    equalities = []
    for p in range(3, 28):
        equalities.append(certify_equality(p))
    return {"status": "PASS", "digits": ["p", "1", "2", "p-1"],
            "equality_parameters": [3, 27], "equality_certificates": equalities,
            "exceptional_gap_certificates": [certify_gap(28, 15), certify_gap(29, 14)]}


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--json", help="Write the full exact certificate")
    args = parser.parse_args()
    record = certify()
    if args.json:
        with open(args.json, "w", encoding="utf-8") as handle:
            json.dump(record, handle, indent=2)
            handle.write("\n")
    print(json.dumps({"status": record["status"],
                      "equality_parameter_count": len(record["equality_certificates"]),
                      "equality_parameters": record["equality_parameters"],
                      "smallest_prefix_slack_lower_bound": str(min(
                          Fraction(row["prefix_slack_lower_bound"])
                          for row in record["equality_certificates"])),
                      "exceptional_gaps": [{k: row[k] for k in ["p", "unique_maximizing_depth",
                                                                "critical_exponent", "strict_gap_lower_bound"]}
                                           for row in record["exceptional_gap_certificates"]]}, indent=2))
