#!/usr/bin/env python3
"""Independent exact audit of Agent41's frozen original MO516934 certificates.

Agent9, 2026-12-14.  No numerical eigenvalues or author checker are used.
The audit treats EVERY incomparable pair as a distinct free covariance,
and expands the sum of two real squared linear forms on literal indices.
It also checks the sharp two-support polynomial identity in Q[v,v^-1].
This verifies finite algebra, not the analytic chain/extension arguments.
"""

from collections import defaultdict
from fractions import Fraction as Q
import json


def pair_mul(z, w):
    a, b = z
    c, d = w
    return (a*c-b*d, a*d+b*c)


def pair_power(z, n):
    answer = (Q(1), Q(0))
    for _ in range(n):
        answer = pair_mul(answer, z)
    return answer


def certificate(indices, forms, covariance):
    """Use upper-triangular expansion, independent of the author algorithm."""
    assert len(set(indices)) == len(indices)
    assert all(len(f) == len(indices) for f in forms)
    fixed = [Q(0) for _ in forms]
    unknown = {}
    for i, x in enumerate(indices):
        for j in range(i, len(indices)):
            y = indices[j]
            scale = 1 if i == j else 2
            terms = [scale * Q(f[i]) * Q(f[j]) for f in forms]
            lo, hi = sorted((x, y))
            if hi % lo == 0:
                cv = covariance(hi // lo)
                for k, term in enumerate(terms):
                    fixed[k] += term * cv
            else:
                # Do not assume within-level pairs are the only unknowns.
                unknown[f"{lo},{hi}"] = terms
    assert all(sum(terms) == 0 for terms in unknown.values())
    return {
        "literal_indices": indices,
        "individual_fixed_terms": [str(x) for x in fixed],
        "variance_sum": str(sum(fixed)),
        "unknown_pair_count": len(unknown),
        "unknown_coefficients": {
            key: [str(x) for x in values] for key, values in unknown.items()
        },
        "all_unknown_coefficients_cancel": True,
    }


def signed_cov(n):
    return {1: Q(1), 4: Q(-1, 2), 6: Q(1, 2), 9: Q(1, 2)}.get(n, Q(0))


def positive_cov(n):
    return {1: Q(1), 4: Q(1, 2), 6: Q(1, 2)}.get(n, Q(0))


signed_indices = [v * 6**t for t in range(4) for v in (2, 3)]
signed_forms = [
    [1, 0, -1, -1, 0, 2, 1, -1],
    [0, 1, 1, -1, -2, 0, 1, 1],
]
signed = certificate(signed_indices, signed_forms, signed_cov)
assert signed["variance_sum"] == "-2"
assert signed["unknown_pair_count"] == 4
assert signed["individual_fixed_terms"] == ["-1", "-1"]

weights = [2, 3, 4, 4, 3, 2]
minus_zeta = (Q(-15, 17), Q(-8, 17))
complex_coefficients = []
for t, h in enumerate(weights):
    re, im = pair_power(minus_zeta, t)
    complex_coefficients.append((h * re, h * im))
forms = [[], []]
for re, im in complex_coefficients:
    forms[0] += [re, -im]
    forms[1] += [im, re]
positive_indices = [v * 6**t for t in range(6) for v in (2, 3)]
positive = certificate(positive_indices, forms, positive_cov)
assert positive["variance_sum"] == "-4/17"
assert positive["unknown_pair_count"] == 6

scale = 17**5
integer_forms = [[scale * x for x in form] for form in forms]
assert all(x.denominator == 1 for form in integer_forms for x in form)
positive_integer = certificate(positive_indices, integer_forms, positive_cov)
assert Q(positive_integer["variance_sum"]) == -4 * 17**9
assert [2*Q(x) for x in positive_integer["individual_fixed_terms"]] == [
    31444032407516, -32392735419492
]
assert pair_mul(minus_zeta, (minus_zeta[0], -minus_zeta[1])) == (Q(1), Q(0))
assert sum(h*h for h in weights) == 58
assert sum(a*b for a, b in zip(weights, weights[1:])) == 52

everywhere_positive = certificate(
    signed_indices,
    signed_forms,
    lambda n: Q(3, 5)*signed_cov(n) + Q(2, 5),
)
assert everywhere_positive["variance_sum"] == "-2/5"


def laurent_product(p, q):
    result = defaultdict(Q)
    for i, a in p.items():
        for j, b in q.items():
            result[i+j] += a*b
    return {i: x for i, x in result.items() if x != 0}


def laurent_subtract(p, q):
    result = defaultdict(Q, p)
    for i, a in q.items():
        result[i] -= a
    return {i: x for i, x in result.items() if x != 0}


# For |v|=1, conjugate(v)=v^-1.  Independently expand the torus bound.
poly = {2: Q(2), 1: Q(4), 0: Q(-1)}
poly_conjugate = {-i: a for i, a in poly.items()}
norm_square = laurent_product(poly, poly_conjugate)
cos_minus_half = {1: Q(1, 2), -1: Q(1, 2), 0: Q(-1, 2)}
eight_square = {i: 8*a for i, a in laurent_product(cos_minus_half, cos_minus_half).items()}
rhs = laurent_subtract({0: Q(27)}, eight_square)
assert norm_square == rhs

report = {
    "reviewer": "Agent9 (single persistent reviewer identity)",
    "proof_blob": "ecde405cba608286737eeb4302ab01c1fe88ed3b",
    "supplement_blob": "ed8406e766999246d66cbc209f6a125c449b000c",
    "signed_8_variable": signed,
    "nonnegative_12_variable": positive,
    "nonnegative_integral_rescaling": positive_integer,
    "everywhere_positive_mixture": everywhere_positive,
    "sharp_nonnegative_torus_norm_identity": {
        "equal": True,
        "laurent_coefficients": {str(i): str(a) for i, a in sorted(norm_square.items())},
    },
    "scope": "Exact finite algebra only; see signed review for analytic proofs and source scope.",
}
print(json.dumps(report, indent=2, sort_keys=True))
