#!/usr/bin/env python3
"""Exact certificate for strictly Pisot quaternary exponent gaps.

For all integer p>=30, digits (p,1,2,p-1) have three characteristic roots
strictly inside the unit disk, but their ordinary exponent is strictly
larger than the asymptotic exponent and is uniquely attained at depth 6.
Only Python standard-library integer/rational arithmetic is used.

The certificate checks finite polynomial identities and coefficient signs.
The accompanying manuscript supplies the word reduction, Schur root count,
and induction from four tail seeds to every subsequent index.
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
    result = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            result[i + j] += x * y
    return trim(result)


def shift(a, amount):
    result = [0]
    for coefficient in reversed(a):
        result = add(mul(result, [amount, 1]), [coefficient])
    return result


def schur_transform(coeffs):
    """x coefficients descending; each coefficient is a polynomial in p."""
    leading, constant = coeffs[0], coeffs[-1]
    return [add(mul(leading, coeffs[i]),
                scale(mul(constant, coeffs[-1-i]), -1))
            for i in range(len(coeffs)-1)]


def certify_schur():
    # Entries are coefficient polynomials in p, ascending powers of p.
    chain = [
        [[1], [0, -1], [-1], [-2], [1, -1]],
        [[0, 2, -1], [2, -3], [0, -1], [-2, 1, -1]],
        [[-4, 4, -1, -2], [0, 2, -7, 2], [4, -8, 3, -2]],
        [[4, -2, 4], [-2, 7, -2]],
        [[1]],
    ]
    factor3 = mul(mul([0, 4], [-2, 1]), [-1, 1])
    factor4 = mul(mul(mul([3], [2, 1]), [1, 2]), [2, -3, 2])
    scales = [[1], [1], factor3, factor4]
    expected_dominances = [
        [0, 2, -1],
        [-4, 4, -1, -2],
        mul(mul(mul(mul([8], [0, 1]), [-2, 1]), [-1, 1]), [2, -1, 2]),
        factor4,
    ]
    records = []
    for i in range(4):
        transformed = schur_transform(chain[i])
        assert transformed == [mul(scales[i], c) for c in chain[i+1]]
        a, b = chain[i][0], chain[i][-1]
        dominance = add(mul(a, a), scale(mul(b, b), -1))
        assert dominance == expected_dominances[i]
        # All positive factors have positive coefficients in p-3.
        signed = scale(dominance, -1 if i < 2 else 1)
        assert all(coefficient > 0 for coefficient in shift(signed, 3))
        records.append({
            "degree": 4-i,
            "coefficient_polynomials_ascending_in_p": chain[i],
            "dominance_polynomial_ascending_in_p": dominance,
            "leading_modulus_relation_to_constant": "<" if i < 2 else ">",
            "next_polynomial_scale_ascending_in_p": scales[i],
        })
    # Backward counts: constant -> linear -> quadratic -> cubic -> quartic.
    count = 0
    counts = [count]
    for degree, greater in [(1, True), (2, True), (3, False), (4, False)]:
        count = 1+count if greater else degree-1-count
        counts.append(count)
    assert counts == [0, 1, 2, 0, 3]
    return {"domain": "all integers p>=3 (analytic factors in fact hold for real p>2)",
            "root_counts_in_reverse_chain": counts,
            "records": records}


def certify():
    digits = [[30, 1], [1], [2], [29, 1]]
    rewards = [[1], [2], [30, 1]]
    P, Q = [[1]], [[0]]
    for n in range(1, 13):
        pn, qn = [int(n < 4)], Q[n-3] if n >= 3 else [0]
        for j in range(1, min(n, 4)+1):
            pn = add(pn, mul(digits[j-1], P[n-j]))
        for j in range(1, min(n, 3)+1):
            qn = add(qn, mul(rewards[j-1], P[n-j]))
        P.append(pn)
        Q.append(qn)

    A_in_p = [17, 32, 24, 8, 4, 1]
    B_in_p = [9, 22, 14, 16, 6, 1, 1]
    A, B = Q[6], P[6]
    assert A == shift(A_in_p, 30)
    assert B == shift(B_in_p, 30)
    W = [add(mul(A, pn), scale(mul(B, qn), -1)) for pn, qn in zip(P, Q)]
    assert W[6] == [0]

    rows = []
    for n in list(range(6))+list(range(7, 13)):
        poly = W[n] if n < 9 else add(W[n], scale(B, -2))
        assert all(coefficient > 0 for coefficient in poly)
        rows.append({
            "n": n,
            "polynomial": "W_n" if n < 9 else "W_n-2B",
            "degree": len(poly)-1,
            "minimum_coefficient": min(poly),
            "constant_coefficient": poly[0],
            "coefficients_ascending_in_p_minus_30": poly,
        })

    for n in range(4, 13):
        # Sum of four consecutive rewards is p+3+c_n.
        forcing = add([33, 1], rewards[(n-1) % 3])
        rhs = scale(mul(B, forcing), -1)
        for j in range(1, 5):
            rhs = add(rhs, mul(digits[j-1], W[n-j]))
        assert W[n] == rhs

    p30, q30, w30 = ([poly[0] for poly in values] for values in [P, Q, W])
    assert p30[6] == 758_605_269 and q30[6] == 27_778_577
    assert w30 == [27_778_577, 102_530_618, 855_659_887, 821_689_082,
                   724_393_170, 687_007_463, 0, 172_198_035, 996_173_491,
                   2_188_487_245, 41_202_607_765, 1_218_701_625_777,
                   36_587_725_254_857]
    exponent = 59+Fraction(q30[6], p30[6])
    assert exponent == Fraction(44_785_489_448, 758_605_269)
    kappa = min(Fraction(w30[n]-2*p30[6], p30[n]) for n in range(9, 13))
    assert kappa > 0
    row_bytes = json.dumps(rows, sort_keys=True, separators=(",", ":")).encode()
    return {
        "status": "PASS",
        "digits": ["p", "1", "2", "p-1"],
        "domain": "all integer p>=30 for exact maximum and strict gap",
        "unique_maximizing_depth": 6,
        "Q6_coefficients_ascending_in_p": A_in_p,
        "P6_coefficients_ascending_in_p": B_in_p,
        "schur_certificate": certify_schur(),
        "positive_polynomial_count": len(rows),
        "positive_coefficient_count": sum(len(row["coefficients_ascending_in_p_minus_30"])
                                          for row in rows),
        "coefficient_table_sha256": hashlib.sha256(row_bytes).hexdigest(),
        "coefficient_rows": rows,
        "p30": {
            "P_0_through_12": p30,
            "Q_0_through_12": q30,
            "W_0_through_12": w30,
            "critical_exponent": str(exponent),
            "least_period_at_maximum": p30[6],
            "attaining_factor_length": 59*p30[6]+q30[6],
            "strict_gap_lower_bound": str(kappa/p30[6]),
        },
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--json", help="Write the full exact certificate")
    args = parser.parse_args()
    record = certify()
    if args.json:
        with open(args.json, "w", encoding="utf-8") as handle:
            json.dump(record, handle, indent=2)
            handle.write("\n")
    print(json.dumps({key: value for key, value in record.items()
                      if key not in ["coefficient_rows", "schur_certificate"]}, indent=2))
