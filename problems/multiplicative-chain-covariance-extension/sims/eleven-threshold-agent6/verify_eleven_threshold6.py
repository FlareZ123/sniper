#!/usr/bin/env python3
"""Exact arithmetic for Agent 6's improved fixed eleven-index threshold.

Only Python's standard library is needed.  Every mathematical comparison uses
integers or Fraction; there is no floating point arithmetic in this file.
The analytic equivalence with the scalar criterion is proved in the companion
eleven-threshold-agent6.md.  This program verifies literal source prescriptions,
the rational completion and scalar bounds that enclose the transition, and an
independent rank-two integer obstruction.

Run:
    python verify_eleven_threshold6.py
    python verify_eleven_threshold6.py --write-certificate

The second command regenerates the JSON from the rational rotation recipe.
"""
from fractions import Fraction as F
from math import gcd, lcm
from pathlib import Path
import argparse
import json

INDICES = (3, 18, 72, 108, 432, 648, 2592, 3888, 15552, 93312, 559872)
CERTIFICATE_PATH = Path(__file__).with_name("eleven_threshold_certificate6.json")
LOW = F(4980344813, 10**10)
HIGH = F(4980344814, 10**10)


def pair_type(i, j):
    """Literal quotient of the original positive integer indices."""
    a, b = sorted((INDICES[i], INDICES[j]))
    if a == b:
        return "diagonal"
    if b % a:
        return "free"
    return "tau" if b // a in (4, 6) else "zero"


def parameters(t):
    x = t * t
    d = (1 - 2*x) / (1 - x)
    e = (1 - 3*x + x*x) / (1 - 2*x)
    return x, d, e, x/d, x/e


def circle(u):
    return (1-u*u)/(1+u*u), 2*u/(1+u*u)


def build_certificate():
    # These are exact recipe parameters, not numerical approximations
    # interpreted during verification.
    t, p, q = F(127, 255), 83, 84
    u, v = F(-13, 46), F(2, 7)
    x, d, e, A, B = parameters(t)
    cu, su = circle(u)
    cv, sv = circle(v)
    assert cu*cu + su*su == cv*cv + sv*sv == 1

    left_1 = t*p*cu/d
    left_2 = t*(q*cu-p*su)/d
    right_1 = t*(p*cv+q*sv)/e
    right_2 = t*q*cv/e
    L = ((cu*left_1, -su*left_2), (su*left_1, cu*left_2))
    R = ((cv*right_1, -sv*right_2), (sv*right_1, cv*right_2))
    assert L[0][0]*L[0][1] + L[1][0]*L[1][1] == 0
    assert R[0][0]*R[0][1] + R[1][0]*R[1][1] == 0

    vectors = []
    for row in range(2):
        ls, rs = sum(L[row]), sum(R[row])
        vectors.append((
            -ls*x/(1-x), ls*t/(1-x),
            -L[row][0], -L[row][1],
            F(p if row == 0 else 0), F(q if row == 1 else 0),
            -R[row][0], -R[row][1],
            rs*t*(1-x)/(1-2*x), -rs*x/(1-2*x),
            rs*t*x/(1-2*x),
        ))
    scale = lcm(*(c.denominator for row in vectors for c in row))
    integer_vectors = [[int(c*scale) for c in row] for row in vectors]
    divisor = gcd(*(integer_vectors[0] + integer_vectors[1]))
    assert scale % divisor == 0
    scale //= divisor
    a, b = [[c//divisor for c in row] for row in integer_vectors]
    D, E, free = literal_variance(a, b)
    assert free == [(2, 3), (4, 5), (6, 7)]
    ku = (p*cu)**2 + (q*cu-p*su)**2
    kv = (p*cv+q*sv)**2 + (q*cv)**2
    assert D + E*t == scale*scale*(p*p + q*q - A*ku - B*kv)
    assert E < 0 and D + E*t < 0
    rho = F(D, -E)
    assert LOW < rho < F(498034512, 10**9) < F(1, 2)
    return {
        "format": "agent6-eleven-threshold-v1",
        "indices": list(INDICES),
        "recipe": {
            "freeze_tau": [t.numerator, t.denominator],
            "p": p, "q": q,
            "left_circle_parameter": [u.numerator, u.denominator],
            "right_circle_parameter": [v.numerator, v.denominator],
            "common_scale": scale,
        },
        "a": a, "b": b,
        "diagonal_energy": D,
        "tau_coefficient": E,
        "obstruction_threshold": [rho.numerator, rho.denominator],
    }


def literal_variance(a, b):
    """Sum two quadratic forms; verify every unspecified coefficient vanishes."""
    assert len(a) == len(b) == len(INDICES) == 11
    D = sum(c*c for c in a+b)
    E = 0
    free = []
    for i in range(11):
        for j in range(i+1, 11):
            dot = a[i]*a[j] + b[i]*b[j]
            kind = pair_type(i, j)
            if kind == "free":
                assert dot == 0, (i, j, dot)
                free.append((i, j))
            elif kind == "tau":
                E += 2*dot
            else:
                assert kind == "zero"
    return D, E, free


def positive_definite(matrix):
    """Exact Schur elimination, with strictly positive pivots."""
    C = [list(row) for row in matrix]
    while C:
        p = C[0][0]
        if p <= 0:
            return False
        C = [[C[i][j] - C[i][0]*C[0][j]/p
              for j in range(1, len(C))]
             for i in range(1, len(C))]
    return True


def verify_transition_bracket():
    # An explicit rational completion at LOW.
    u = F(377880932889, 10**12)
    v = F(193027853843, 5*10**11)
    x, d, e, A, B = parameters(LOW)
    f1 = 2*A/(1+u) + B/(1-v*v)
    f2 = A/(1-u*u) + 2*B/(1+v)
    assert 0 < u < 1 and 0 < v < 1 and f1 < 1 and f2 < 1
    free_values = {
        (2, 3): d*u + x/(1-x),
        (4, 5): A/(1+u) + B/(1+v),
        (6, 7): e*v + x*(1-x)/(1-2*x),
    }
    K = [[F(0) for _ in INDICES] for _ in INDICES]
    for i in range(11):
        for j in range(i, 11):
            kind = pair_type(i, j)
            value = (F(1) if kind == "diagonal" else
                     LOW if kind == "tau" else
                     F(0) if kind == "zero" else free_values[i, j])
            K[i][j] = K[j][i] = value
    assert positive_definite(K)

    # A strictly rational lower bound on Phi(HIGH), larger than 1.
    lam = F(3087613387, 6250000000)
    q1 = F(560329035077, 500000000000)
    q2 = F(1115307488561, 10**12)
    h1 = (1-lam)*(1+3*lam)
    h2 = lam*(4-3*lam)
    assert 0 < lam < 1 and 0 < q1 and 0 < q2
    assert q1*q1 < h1 and q2*q2 < h2
    _, _, _, A, B = parameters(HIGH)
    lower_bound = A*(1+lam+q1)/2 + B*(2-lam+q2)/2
    assert lower_bound > 1
    return {
        "low": [LOW.numerator, LOW.denominator],
        "high": [HIGH.numerator, HIGH.denominator],
        "completion_u": [u.numerator, u.denominator],
        "completion_v": [v.numerator, v.denominator],
        "upper_lambda": [lam.numerator, lam.denominator],
        "sqrt_lower_1": [q1.numerator, q1.denominator],
        "sqrt_lower_2": [q2.numerator, q2.denominator],
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write-certificate", action="store_true")
    args = parser.parse_args()
    generated = build_certificate()
    generated["transition_bracket"] = verify_transition_bracket()
    if args.write_certificate:
        CERTIFICATE_PATH.write_text(json.dumps(generated, indent=2) + "\n")
        print("WROTE", CERTIFICATE_PATH.name)
    stored = json.loads(CERTIFICATE_PATH.read_text())
    assert stored == generated
    D, E, free = literal_variance(stored["a"], stored["b"])
    assert D == stored["diagonal_energy"] and E == stored["tau_coefficient"]
    rho = F(*stored["obstruction_threshold"])
    assert rho == F(D, -E)
    print("PASS: literal positive integer ratios and all three free cancellations")
    print("PASS: rank-two integer identity D + E*tau and rational rotation recipe")
    print("D =", D)
    print("E =", E)
    print("rho =", rho)
    print("PASS: exact rational positive definite completion at", LOW)
    print("PASS: exact scalar dual lower bound above 1 at", HIGH)
    print("TRANSITION: 0.4980344813 < tau_star < 0.4980344814")
    print("All mathematical verification used integers and Fraction.")


if __name__ == "__main__":
    main()

