#!/usr/bin/env python3
"""Exact finite certificate for an infinite positive-quaternary Parry family.

For every integer p >= 7, digits (p,1,p-1,p-1) have critical exponent
  2p-1 + Q_9(p)/P_9(p),
whose unique maximizing dominant-bispecial depth is nine. Parameters
p=4,5,6 have unique maximizing depths 327,31,18, respectively. Their
asymptotic critical exponent is also strictly smaller. This script checks the finite
coefficient inequalities used by the analytic recurrence induction; it
does not replace the word-theoretic reduction or the induction proof.

Only Python's standard library and integer arithmetic are used.
Coefficients are stored in ascending powers of x=p-7.
"""

from __future__ import annotations

import argparse
import hashlib
import json
from fractions import Fraction
from itertools import zip_longest


def trim(a):
    a = list(a)
    while len(a) > 1 and a[-1] == 0:
        a.pop()
    return a


def add(a, b):
    return trim(x + y for x, y in zip_longest(a, b, fillvalue=0))


def scale(a, k):
    return trim(k * x for x in a)


def mul(a, b):
    c = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            c[i + j] += x * y
    return trim(c)


def evaluate(a, x):
    value = 0
    for c in reversed(a):
        value = value * x + c
    return value


def shifted_polynomial(coefficients, shift):
    """Horner substitution p=x+shift in an integer polynomial."""
    result = [0]
    for coefficient in reversed(coefficients):
        result = add(mul(result, [shift, 1]), [coefficient])
    return result


def certify_fixed_parameter(p, maximum_index, tail_start):
    """Check a declared finite certificate, not an open-ended search."""
    stop = tail_start + 3
    digits = [p, 1, p - 1, p - 1]
    rewards = [1, p - 1, p]
    P, Q = [1], [0]
    for n in range(1, stop + 1):
        P.append(sum(digits[j - 1] * P[n - j]
                     for j in range(1, min(n, 4) + 1)) + int(n < 4))
        Q.append((Q[n - 3] if n >= 3 else 0)
                 + sum(rewards[j - 1] * P[n - j]
                       for j in range(1, min(n, 3) + 1)))
    a, b = Q[maximum_index], P[maximum_index]
    D = [a * pn - b * qn for pn, qn in zip(P, Q)]
    assert [n for n, value in enumerate(D) if value == 0] == [maximum_index]
    assert all(value >= 0 for value in D)
    assert all(D[n] > 2 * b for n in range(tail_start, stop + 1))
    for n in range(4, stop + 1):
        assert D[n] == sum(digits[j - 1] * D[n - j] for j in range(1, 5)) \
            - b * (2 * p + rewards[(n - 1) % 3])
    kappa = min(Fraction(D[n] - 2 * b, P[n])
                for n in range(tail_start, stop + 1))
    assert kappa > 0
    prefix = json.dumps(D, separators=(",", ":")).encode()
    return {
        "p": p,
        "unique_maximizing_depth": maximum_index,
        "checked_prefix_indices": [0, stop],
        "tail_seed_indices": [tail_start, stop],
        "P_at_maximum": b,
        "Q_at_maximum": a,
        "minimum_nonzero_prefix_D": min(x for x in D if x > 0),
        "tail_seed_D_minus_2P_at_maximum":
            [D[n] - 2 * b for n in range(tail_start, stop + 1)],
        "prefix_D_sha256": hashlib.sha256(prefix).hexdigest(),
        "critical_exponent": str(2 * p - 1 + Fraction(a, b)),
        "strict_gap_lower_bound": str(kappa / b),
    }


def certify():
    digits = [[7, 1], [1], [6, 1], [6, 1]]
    rewards = [[1], [6, 1], [7, 1]]
    P, Q = [[1]], [[0]]
    for n in range(1, 14):
        pn = [int(n < 4)]
        qn = Q[n - 3] if n >= 3 else [0]
        for j in range(1, min(n, 4) + 1):
            pn = add(pn, mul(digits[j - 1], P[n - j]))
        for j in range(1, min(n, 3) + 1):
            qn = add(qn, mul(rewards[j - 1], P[n - j]))
        P.append(pn)
        Q.append(qn)

    # Explicit closed polynomials in p, checked against the recurrence.
    P9_in_p = [2, -14, -25, 38, 26, 65, 13, 16, 1, 1]
    Q9_in_p = [1, -11, 6, 18, 71, 20, 26, 2, 2]
    assert P[9] == shifted_polynomial(P9_in_p, 7)
    assert Q[9] == shifted_polynomial(Q9_in_p, 7)

    a, b = Q[9], P[9]
    D = [add(mul(a, pn), scale(mul(b, qn), -1))
         for pn, qn in zip(P, Q)]
    assert D[9] == [0]

    rows = []
    for n in list(range(9)) + list(range(10, 14)):
        polynomial = D[n] if n < 9 else add(D[n], scale(b, -2))
        assert all(coefficient > 0 for coefficient in polynomial)
        rows.append({
            "n": n,
            "polynomial": "D_n" if n < 9 else "D_n-2P_9",
            "degree": len(polynomial) - 1,
            "minimum_coefficient": min(polynomial),
            "constant_coefficient": polynomial[0],
            "coefficients_ascending_in_p_minus_7": polynomial,
        })

    # Verify the forced recurrence algebraically in the entire initial range.
    # For n>=4, H Q has forcing 2p+c_n; c_n cycles 1,p-1,p.
    for n in range(4, 14):
        forcing = add([14, 2], rewards[(n - 1) % 3])
        rhs = scale(mul(b, forcing), -1)
        for j in range(1, 5):
            rhs = add(rhs, mul(digits[j - 1], D[n - j]))
        assert D[n] == rhs

    # Concrete smallest-p member: direct exact scalars independently agree.
    p7 = [poly[0] for poly in P]
    q7 = [poly[0] for poly in Q]
    d7 = [poly[0] for poly in D]
    assert p7[9] == 61_991_127 and q7[9] == 16_748_565
    assert d7 == [16_748_565, 71_997_393, 103_540_992, 46_148_514,
                  29_189_433, 63_882_315, 72_689_007, 94_866_141,
                  55_359_942, 0, 130_823_925, 577_301_433,
                  3_202_279_941, 22_848_337_665]
    critical = 13 + Fraction(q7[9], p7[9])
    assert critical == Fraction(274_211_072, 20_663_709)
    kappa = min(Fraction(d7[i] - 2 * p7[9], p7[i])
                for i in range(10, 14))
    assert kappa > 0

    canonical = json.dumps(rows, sort_keys=True, separators=(",", ":")).encode()
    return {
        "status": "PASS",
        "domain": "all integers p>=4; uniform polynomial proof for p>=7 and declared fixed certificates for p=4,5,6; all indices by induction",
        "digits": ["p", "1", "p-1", "p-1"],
        "uniform_p_ge_7_unique_maximizing_dominant_chain_depth": 9,
        "P9_coefficients_ascending_in_p": P9_in_p,
        "Q9_coefficients_ascending_in_p": Q9_in_p,
        "positive_polynomial_count": len(rows),
        "positive_coefficient_count": sum(len(row["coefficients_ascending_in_p_minus_7"])
                                          for row in rows),
        "coefficient_table_sha256": hashlib.sha256(canonical).hexdigest(),
        "certificate_rows": rows,
        "remaining_overshoot_parameters": [
            certify_fixed_parameter(4, 327, 331),
            certify_fixed_parameter(5, 31, 32),
            certify_fixed_parameter(6, 18, 19),
        ],
        "p7": {
            "P_0_through_13": p7,
            "Q_0_through_13": q7,
            "D_0_through_13": d7,
            "critical_exponent": str(critical),
            "strict_gap_lower_bound": str(kappa / p7[9]),
            "strict_gap_meaning": "Q9/P9 - V >= this positive rational lower bound",
        },
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--json", help="Write the full exact coefficient certificate")
    args = parser.parse_args()
    result = certify()
    if args.json:
        with open(args.json, "w", encoding="utf-8") as handle:
            json.dump(result, handle, indent=2)
            handle.write("\n")
    print(json.dumps({key: value for key, value in result.items()
                      if key != "certificate_rows"}, indent=2))
