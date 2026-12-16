#!/usr/bin/env python3
"""Exact finite certificates for endpoint-weighted Gaussian coefficient cones.

Run without arguments for the two manuscript certificates. To check another row:

  python endpoint_weighted_gaussian37.py --json row.json

The JSON object has ordinary polynomial coefficients z_j (not normalized g_j):
  {"n":8,"s":0,"t":1,"coefficients":[1,5,8,-1,6,7,4,1,0],
   "c":"6/35","defects":[{"j":3,"b":"1/56","L":"15/16"}]}

Rational inputs must be integers or strings, never floating-point numbers.
The program verifies finite premises of the analytic theorem; it does not
formalize Gaussian Holder or the central-window asymptotic proof.
"""

import argparse
import json
from fractions import Fraction as Q
from math import comb, lcm, prod


def rational(x):
    if not isinstance(x, (int, str)) or isinstance(x, bool):
        raise ValueError("a rational must be an integer or rational string")
    return Q(x)


def falling(n, k):
    assert n >= 0 and k >= 0
    return 0 if k > n else prod(range(n - k + 1, n + 1))


def cylinder_weight(n, j, s, t):
    d = s + t
    w = Q(falling(j, s) * falling(n - j, t), falling(n, d))
    numerator = comb(n - d, j - s) if 0 <= j - s <= n - d else 0
    assert w == Q(numerator, comb(n, j))
    assert 0 <= w <= 1
    return w


def exact_powered_maximum(n, j, s, t):
    """Return M and the exact rational (L_(n,j)^(s,t))**M."""
    d = s + t
    assert 1 <= d < n
    alpha, beta = Q(n - 1, n), Q(n - 1, n - d)
    a, b = alpha * j - s * beta, alpha * (n - j) - t * beta
    assert a >= 0 and b >= 0, "this Holder ratio is unbounded at an endpoint"
    if a + b == 0:
        return 1, Q(comb(n, j)), a, b
    m = lcm(a.denominator, b.denominator)
    ma, mb = a * m, b * m
    assert ma.denominator == mb.denominator == 1
    value = Q(comb(n, j)) ** m
    if a:
        value *= (a / (a + b)) ** int(ma)
    if b:
        value *= (b / (a + b)) ** int(mb)
    return m, value, a, b


def certify(case):
    n, s, t = case["n"], case["s"], case["t"]
    assert all(isinstance(v, int) and not isinstance(v, bool) for v in (n, s, t))
    assert s >= 0 and t >= 0 and 1 <= s + t < n
    z = [rational(v) for v in case["coefficients"]]
    assert len(z) == n + 1
    g = [zj / comb(n, j) for j, zj in enumerate(z)]
    w = [cylinder_weight(n, j, s, t) for j in range(n + 1)]
    assert sum(comb(n, j) * w[j] for j in range(n + 1)) == 2 ** (n - s - t)
    c = rational(case["c"])
    assert c >= 0
    defects = {}
    for defect in case["defects"]:
        j = defect["j"]
        assert isinstance(j, int) and not isinstance(j, bool) and 0 <= j <= n
        assert j not in defects
        b, ell = rational(defect["b"]), rational(defect["L"])
        assert b >= 0 and ell >= 0 and g[j] >= -b
        m, value, a, bb = exact_powered_maximum(n, j, s, t)
        assert value <= ell ** m, "proposed rational upper bound is too small"
        defects[j] = (b, ell)
    for j in range(n + 1):
        if j not in defects:
            assert g[j] >= c * w[j], (j, g[j], c * w[j])
    delta = c - sum((c * w[j] + b) * ell for j, (b, ell) in defects.items())
    assert delta >= 0, "coefficient cone gives no nonnegative margin"
    return {
        "n": n, "s": s, "t": t, "margin": str(delta),
        "defect_positions": sorted(defects),
        "status": "exact finite premises PASS",
    }


def builtins():
    actual = {
        "n": 8, "s": 0, "t": 1,
        "coefficients": [1, 5, 8, -1, 6, 7, 4, 1, 0],
        "c": "6/35", "defects": [{"j": 3, "b": "1/56", "L": "15/16"}],
    }
    abstract = {
        "n": 8, "s": 1, "t": 1,
        "coefficients": [0, 1, 6, 15, "-35/8", 15, 6, 1, 0],
        "c": 1, "defects": [{"j": 4, "b": "1/16", "L": "14/5"}],
    }
    a32 = certify(actual)
    two_endpoints = certify(abstract)
    assert a32["margin"] == "243/4480"
    assert two_endpoints["margin"] == "1/40"
    # Independently transparent integer forms of the two analytic maxima.
    assert 56 ** 8 * 7 ** 21 * 9 ** 27 < 15 ** 8 * 16 ** 40
    assert 25 ** 3 < 2 ** 14
    # The second row is exactly xy(x+y)^6 - (195/8)x^4y^4.
    for j, zj in enumerate(abstract["coefficients"]):
        expected = Q(comb(6, j - 1)) if 1 <= j <= 7 else Q(0)
        if j == 4:
            expected -= Q(195, 8)
        assert rational(zj) == expected
    return {"A32_actual_row": a32, "abstract_two_endpoint_row": two_endpoints}


def main():
    parser = argparse.ArgumentParser(description=__doc__,
                                     formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--json", help="path to another rational row certificate")
    args = parser.parse_args()
    if args.json:
        with open(args.json, encoding="utf-8") as handle:
            result = certify(json.load(handle))
    else:
        result = builtins()
    print(json.dumps(result, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
