#!/usr/bin/env python3
"""Exact certificate for digits (p,p,1,p), p>=1; Python standard library only.

Finite cases p=3..14 are exact integer closure checks, not an extrapolation.
The infinite p>=15 range is checked as integer polynomial identities whose
coefficients after p=u+15 are strictly positive. See the accompanying proof.
The p=2 boundary is verified by polynomial identities and rational bounds.
The p=1 case is inherited from the earlier nonincreasing theorem.
"""

import json
import sys
from fractions import Fraction
from math import comb
from pathlib import Path


def trim(a):
    a = list(a)
    while len(a) > 1 and a[-1] == 0:
        a.pop()
    return a


def add(a, b):
    return trim([(a[i] if i < len(a) else 0) + (b[i] if i < len(b) else 0)
                 for i in range(max(len(a), len(b)))])


def neg(a):
    return [-x for x in a]


def sub(a, b):
    return add(a, neg(b))


def mul(a, b):
    c = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            c[i + j] += x * y
    return trim(c)


def evaluate(a, x):
    ans = 0
    for c in reversed(a):
        ans = ans * x + c
    return ans


def shift(a, x):
    """Coefficients in u of a(u+x), in increasing order."""
    return trim([sum(a[j] * comb(j, k) * x ** (j-k)
                     for j in range(k, len(a))) for k in range(len(a))])


def leading_negative_bound(a, x=15):
    d = len(a)-1
    return a[d]*x**d + sum(min(a[j], 0)*x**j for j in range(d))


def symbolic_sequences(stop):
    one, p = [1], [0, 1]
    digits = [p, p, one, p]
    P, Q = [one], [[0]]
    for n in range(1, stop+1):
        pn = [int(n < 4)]
        for j in range(1, min(n, 4)+1):
            pn = add(pn, mul(digits[j-1], P[n-j]))
        P.append(pn)
        qn = mul(p, P[n-1])
        if n >= 2:
            qn = add(qn, P[n-2])
        if n >= 3:
            qn = add(qn, add(mul(p, P[n-3]), Q[n-3]))
        Q.append(qn)
    return P, Q


def integer_sequences(p, stop):
    P, Q = [1], [0]
    digits = [p, p, 1, p]
    for n in range(1, stop+1):
        P.append(sum(digits[j-1]*P[n-j] for j in range(1, min(n,4)+1))
                 + int(n < 4))
        Q.append(p*P[n-1] + (P[n-2] if n >= 2 else 0)
                 + (p*P[n-3]+Q[n-3] if n >= 3 else 0))
    return P, Q


def boundary_p2_certificate():
    """Verify the exact identities underlying the infinite p=2 proof.

    Polynomial coefficient lists are in increasing powers of the displayed
    indeterminate. No numerical evaluation of beta is used.
    """
    cubic = [-2, 1, -3, 1]
    quartic = [-2, -1, -2, -2, 1]
    assert mul([1, 1], cubic) == quartic
    H, K = [1, -2, -2, -1, -2], [1, -3, 1, -2]
    assert mul([1, 1], K) == H
    assert mul([1, 1], [1, 0, 1]) == [1, 1, 1, 1]
    lower, upper = Fraction(14, 5), Fraction(3)
    assert evaluate(cubic, lower) == Fraction(-96, 125)
    assert evaluate(cubic, upper) == 1

    # Exact cancellation of the periodic correction, coefficient by
    # coefficient in z, for the part independent of V.
    R, ell18 = [0, 2, 1, 2], [20, 17, 23]
    residual_numerator18 = [-20, 7, -10]
    assert sub(neg(mul([18, 0, 18], R)), mul(ell18, K)) == \
        mul([1, 0, 0, -1], residual_numerator18)

    # Identity (18) implies 18(beta^2+1)V=20beta^2-7beta+10,
    # canceling the Perron factor in the numerator of X(z).
    vnum, vden = [2, 1, 2], [-1, 0, 0, 1]
    cancellation_identity = sub(mul([18, 0, 18], vnum),
                                mul([10, -7, 20], vden))
    cancellation_quotient = [-23, -17, -20]
    assert cancellation_identity == mul(cancellation_quotient, cubic)
    # beta times the z^2 coefficient discrepancy in the denominator
    # factorization is -h(beta); the other coefficients agree identically.
    denominator_discrepancy = [2, -1, 3, -1]
    assert denominator_discrepancy == neg(cubic)

    # V bounds: numerator >512/25, denominator <26, and the difference
    # denominator-numerator is beta^2-2beta-1 >31/25.
    v_lower = Fraction(512, 25) / 26
    assert v_lower == Fraction(256, 325) > Fraction(3, 4)
    assert lower**2-2*lower-1 == Fraction(31, 25) > 0
    x0_bound = Fraction(10, 9)-Fraction(3, 4)
    x1_bound = Fraction(53, 18)-3*Fraction(3, 4)
    assert x0_bound == Fraction(13, 36) < Fraction(25, 36)
    assert x1_bound == Fraction(25, 36)
    assert 3-Fraction(53, 18) == Fraction(1, 18) < x1_bound
    contraction = Fraction(1, 5)+Fraction(5, 7)
    assert contraction == Fraction(32, 35) < 1
    slack = Fraction(17, 18)-x1_bound
    assert slack == Fraction(1, 4) > 0
    return {
        "p1": "equality inherited from the nonincreasing theorem",
        "p2": "E=E*; every VP_n-Q_n is strictly larger than 1/4",
        "quartic": quartic, "cubic": cubic,
        "beta_open_interval": [[14, 5], [3, 1]],
        "cubic_endpoint_values": [[-96, 125], [1, 1]],
        "periodic_correction": [[10, 9], [17, 18], [23, 18]],
        "X_numerator_times18_V_independent_part": residual_numerator18,
        "Perron_cancellation_identity": cancellation_identity,
        "Perron_cancellation_quotient_by_cubic": cancellation_quotient,
        "second_order_recurrence": "X_n=(3-beta)X_(n-1)-(2/beta)X_(n-2)",
        "V_open_interval": [[3, 4], [1, 1]],
        "X_absolute_bound": [25, 36],
        "contraction_upper_bound": [32, 35],
        "unnormalized_slack_lower_bound": [1, 4],
        "status": "PASS"}


def main():
    result = {"theorem": "exact ordinary exponent for (p,p,1,p), p>=1; E=E* iff p<=2",
              "coefficient_order": "increasing powers", "finite": [],
              "uniform": {"range": "p>=15", "maximizer": 5,
                          "shift": "p=u+15, u>=0"}}
    result["boundary"] = boundary_p2_certificate()
    # These are the theorem's stated twelve finite cases, not a search for maxima.
    for p in range(3, 15):
        N = 25 if p == 3 else 13 if p <= 5 else 7
        end = N+4
        P, Q = integer_sequences(p, end)
        ratio = Fraction(Q[N], P[N])
        a, b = ratio.numerator, ratio.denominator
        T = [a*x-b*y for x,y in zip(P,Q)]
        assert T[N] == 0 and all(x > 0 for i,x in enumerate(T) if i != N)
        margins = [9*p*T[n] - b*(8*p+4, 5*p+7, 11*p+1)[n%3]
                   for n in range(end-3, end+1)]
        assert min(margins) > 0
        # Verify the exact inhomogeneous recurrence and periodic correction too.
        ell = [Fraction(x, 9*p) for x in (8*p+4, 5*p+7, 11*p+1)]
        X = [Fraction(T[n], b)-ell[n%3] for n in range(end+1)]
        for n in range(4, end+1):
            assert X[n] == p*X[n-1]+p*X[n-2]+X[n-3]+p*X[n-4]
        gap = min(X[n]/P[n] for n in range(end-3, end+1))
        assert gap > 0
        result["finite"].append({"p": p, "maximizer": N, "closure_end": end,
            "ratio_numerator": a, "ratio_denominator": b,
            "minimum_nonzero_prefix_crossproduct": min(x for i,x in enumerate(T) if i != N),
            "closure_margins": margins,
            "strict_E_minus_Estar_lower_bound": [gap.numerator, gap.denominator]})

    P, Q = symbolic_sequences(9)
    assert P[5] == [1,6,9,7,5,1]
    assert Q[5] == [3,5,11,6,4,1]
    prefix = []
    for n in range(10):
        poly = sub(mul(Q[5], P[n]), mul(P[5], Q[n]))
        shifted = shift(poly, 15)
        if n == 5:
            assert poly == [0]
        else:
            assert all(x > 0 for x in shifted)
            assert leading_negative_bound(poly) > 0
        prefix.append({"n": n, "polynomial": poly, "shifted_coefficients": shifted,
                       "leading_negative_bound_at_15": leading_negative_bound(poly)})
    closure = []
    periods = [[4,8], [7,5], [1,11]]
    for n in range(6,10):
        poly = sub(mul([0,9], prefix[n]["polynomial"]), mul(P[5], periods[n%3]))
        shifted = shift(poly, 15)
        assert all(x > 0 for x in shifted)
        assert leading_negative_bound(poly) > 0
        closure.append({"n": n, "polynomial": poly, "shifted_coefficients": shifted,
                        "leading_negative_bound_at_15": leading_negative_bound(poly)})
    assert [prefix[n]['leading_negative_bound_at_15'] for n in (4,6,7,8,9)] == [
        1467900, 2861325, 3016350, 77217193, 1158607230]
    assert [x['leading_negative_bound_at_15'] for x in closure] == [
        257541521, 322087823, 10251973049, 156283234571]
    result["uniform"].update({"P5": P[5], "Q5": Q[5], "prefix": prefix,
                              "closure": closure})
    result["status"] = "PASS"
    out = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(__file__).with_suffix('.json')
    out.write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps({"status":"PASS", "finite_cases":len(result['finite']),
                      "uniform_prefix_polynomials":len(prefix),
                      "uniform_closure_polynomials":len(closure),
                      "p2_boundary":result['boundary']['status'],
                      "output":str(out)}, indent=2))


if __name__ == '__main__':
    main()
