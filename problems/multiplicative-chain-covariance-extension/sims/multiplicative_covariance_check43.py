#!/usr/bin/env python3
"""Independent exact finite obstructions for the pinned Agent41 manuscript.

No author code is imported. Covariance entries are classified using the literal
integer divisibility relation. Unspecified covariances remain independent formal
variables, whose coefficients must cancel in the summed square certificate.
"""
from fractions import Fraction as F
import json


def pair_mul(x, y):
    return (x[0]*y[0]-x[1]*y[1], x[0]*y[1]+x[1]*y[0])


def certificate(indices, forms, covariance, expected):
    n = len(indices)
    assert len(set(indices)) == n
    assert all(len(form) == n for form in forms)
    constants = [F(0) for _ in forms]
    unknowns = {}
    known_pairs = []
    # Upper-triangular expansion of each real square, with symmetry factor.
    for i in range(n):
        for j in range(i, n):
            low, high = sorted((indices[i], indices[j]))
            coeff = [F((1 if i == j else 2)*f[i]*f[j]) for f in forms]
            if high % low == 0:
                quotient = high // low
                value = covariance(quotient)
                constants = [old+c*value for old, c in zip(constants, coeff)]
                known_pairs.append((i, j, quotient, str(value)))
            else:
                unknowns[f"{indices[i]},{indices[j]}"] = coeff
    assert all(sum(coeff) == 0 for coeff in unknowns.values())
    total = sum(constants)
    assert total == expected < 0
    # Q = sum f f^T is PSD by construction. Check its missing entries directly.
    Q = [[sum(f[i]*f[j] for f in forms) for j in range(n)] for i in range(n)]
    assert all(Q[i][j] == 0 for i in range(n) for j in range(i+1, n)
               if max(indices[i],indices[j]) % min(indices[i],indices[j]))
    # No unexpected incomparable pairs: precisely the two vertices at each level.
    assert set(unknowns) == {f"{indices[2*t]},{indices[2*t+1]}" for t in range(n//2)}
    return {
        "literal_indices": indices,
        "forms": [[str(x) for x in f] for f in forms],
        "known_upper_triangle_entries": len(known_pairs),
        "unknown_covariance_coefficients": {
            key: [str(x) for x in coeff] for key, coeff in unknowns.items()},
        "constant_parts": [str(x) for x in constants],
        "summed_variance": str(total),
        "unknowns_cancel": True,
        "gram_certificate_missing_entries_zero": True,
    }


def main():
    signed_indices = [mult*6**t for t in range(4) for mult in (2,3)]
    signed_forms = [[1,0,-1,-1,0,2,1,-1], [0,1,1,-1,-2,0,1,1]]
    signed_values = {1:F(1),4:F(-1,2),6:F(1,2),9:F(1,2)}
    signed = certificate(signed_indices, signed_forms,
                         lambda k: signed_values.get(k,F(0)), F(-2))
    assert signed["constant_parts"] == ["-1", "-1"]
    assert signed["unknown_covariance_coefficients"] == {
        "2,3": ["0","0"], "12,18": ["2","-2"],
        "72,108": ["0","0"], "432,648": ["-2","2"]}

    # Derive the two real coefficient forms from exact rational complex powers.
    zeta = (F(15,17),F(8,17))
    assert zeta[0]**2+zeta[1]**2 == 1
    power = (F(1),F(0))
    weights = (2,3,4,4,3,2)
    complex_coefficients = []
    for weight in weights:
        complex_coefficients.append((weight*power[0],weight*power[1]))
        power = pair_mul(power,(-zeta[0],-zeta[1]))
    real_form = [coord for re,im in complex_coefficients for coord in (re,-im)]
    imag_form = [coord for re,im in complex_coefficients for coord in (im,re)]
    positive_indices = [mult*6**t for t in range(6) for mult in (2,3)]
    positive_values = {1:F(1),4:F(1,2),6:F(1,2)}
    positive = certificate(positive_indices, [real_form,imag_form],
                           lambda k: positive_values.get(k,F(0)),F(-4,17))
    assert sum(w*w for w in weights) == 58
    assert sum(a*b for a,b in zip(weights,weights[1:])) == 52
    assert pair_mul((zeta[0],-zeta[1]),(F(1),F(1,2)))[0] == F(19,17)
    scaled_forms = [[17**5*x for x in form] for form in (real_form,imag_form)]
    assert all(x.denominator == 1 for form in scaled_forms for x in form)
    integral = certificate(positive_indices,scaled_forms,
                           lambda k: positive_values.get(k,F(0)),-4*17**9)
    assert [2*F(s) for s in integral["constant_parts"]] == [
        31444032407516,-32392735419492]

    # The strictly positive kernel in the manuscript is checked literally too.
    mixing = F(2,5)
    strictly_positive = certificate(signed_indices,signed_forms,
        lambda k: (1-mixing)*signed_values.get(k,F(0))+mixing,F(-2,5))
    assert all((1-mixing)*x+mixing > 0 for x in signed_values.values())
    assert mixing > 0

    report = {
        "status":"PASS",
        "scope":"Exact finite algebra only; no author program imports",
        "three_support_eight_indices":signed,
        "two_support_twelve_indices":positive,
        "two_support_integral_scaling":integral,
        "strictly_positive_mixture":strictly_positive,
    }
    print(json.dumps(report,indent=2))


if __name__ == "__main__":
    main()
