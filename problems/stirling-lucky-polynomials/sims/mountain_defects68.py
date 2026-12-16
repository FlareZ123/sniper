#!/usr/bin/env python3
"""Exact full mountain-excursion kernels and fixed-defect checks.

Standard library only.  The analytic degree theorem is in the companion note;
finite interpolation alone is not the reason extrapolation is valid.
"""
from collections import defaultdict
from fractions import Fraction
from math import comb, factorial, prod
from pathlib import Path
import argparse
import json


def excursion_counts(m, defect_cap):
    """Count full primitive returns, omitting the common low-token factors.

    Keys are (B-defect, half-length).  High multisets are literal colors >=2.
    All base colors, repeated colors and all high-token multiplicities occur.
    Low-color1 returns have weight1 here; multiply by odd_rising(m,s).
    """
    assert m >= 1 and defect_cap >= 1
    current = {(0, (v,)): 1 for v in range(2, m + 2)}
    out = defaultdict(int)
    for t in range(1, 2 * defect_cap):
        following = defaultdict(int)
        for (b, high), mass in current.items():
            h = len(high)
            maximum = high[-1]
            if b + h + 1 <= defect_cap:
                # Lucky base choice: append v >= old maximum.
                for v in range(maximum, m + t + 2):
                    following[b, high + (v,)] += mass
            if b < defect_cap:
                # Color1 base/high choices all have the same low factor,
                # removed from this normalized kernel.
                low_child = high[:-1]
                if not low_child:
                    assert (t + 1) % 2 == 0
                    out[b + 1, (t + 1) // 2] += mass
                else:
                    following[b + 1, low_child] += mass
                # Unlucky high-color token.  At the maximum only high
                # copies count; below it the one base token also counts.
                if b + 1 + h + 1 <= defect_cap:
                    multiplicities = {v: high.count(v) for v in set(high)}
                    for v in range(2, maximum + 1):
                        weight = multiplicities.get(v, 0) + (v < maximum)
                        if weight:
                            child = tuple(sorted(high[:-1] + (v, v)))
                            following[b + 1, child] += mass * weight
        current = following
    assert not current
    return dict(out)


def odd_rising(m, s):
    return prod(m + 2 * j + 1 for j in range(s))


def differences(values):
    result = []
    values = list(values)
    while values:
        result.append(values[0])
        values = [b - a for a, b in zip(values, values[1:])]
    return result


def evaluate_kernel(coeffs, m):
    assert m >= 1
    return sum(c * comb(m - 1, i) for i, c in enumerate(coeffs) if i <= m - 1)


def construct_kernels(defect_cap):
    # C_(b,s) has degree <=s; cap+1 samples suffice for every kernel.
    samples = {m: excursion_counts(m, defect_cap)
               for m in range(1, defect_cap + 5)}
    keys = sorted(set().union(*(set(row) for row in samples.values())))
    kernels = {}
    for b, s in keys:
        coeffs = differences(samples[m].get((b, s), 0)
                             for m in range(1, s + 2))
        assert all(c >= 0 for c in coeffs)
        assert len(coeffs) <= s + 1
        assert s <= b <= 2 * s - 1
        for m, row in samples.items():
            assert evaluate_kernel(coeffs, m) == row.get((b, s), 0)
        kernels[b, s] = coeffs
    return kernels, samples


def mountain_rows(kernels, nmax, dmax):
    rows = [[0] * (dmax + 1) for _ in range(nmax + 1)]
    rows[0][0] = 1
    for n in range(1, nmax + 1):
        for d in range(dmax + 1):
            value = rows[n - 1][d]  # lucky color1 wait
            if d:
                value += (n - 1) * rows[n - 1][d - 1]
            for (b, s), coeffs in kernels.items():
                m = n - 2 * s
                if b <= d and m >= 1:
                    value += (rows[m][d - b] * odd_rising(m, s)
                              * evaluate_kernel(coeffs, m))
            rows[n][d] = value
    return rows


def literal_mountain_rows(nmax):
    # Independent physical binary-gap insertion, with full q-coefficients.
    states = {"": [1]}
    result = [[1]]
    for n in range(1, nmax + 1):
        nxt = {}
        for word, coeffs in states.items():
            for gap in range(len(word) + 1):
                expanded = word[:gap] + "11" + word[gap:]
                first = expanded.index("1")
                child = expanded[:first] + "0" + expanded[first + 1:]
                lucky = int(first == gap)
                dest = nxt.setdefault(child, [0] * (n + 1))
                for k, count in enumerate(coeffs):
                    dest[k + lucky] += count
        states = nxt
        result.append(states["0" * n + "1" * n])
    return result


def mul_poly(a, b):
    out = [Fraction(0)] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            out[i + j] += x * y
    return out


def interpolate_integer_start(values, start):
    # Exact Newton interpolation in ordinary powers of n.
    ds = differences(values)
    out = [Fraction(0)] * len(ds)
    basis = [Fraction(1)]
    for j, v in enumerate(ds):
        for i, c in enumerate(basis):
            out[i] += v * c
        basis = [c / (j + 1) for c in mul_poly(basis, [-start - j, 1])]
    while len(out) > 1 and not out[-1]:
        out.pop()
    return out


def eval_poly(p, n):
    value = Fraction(0)
    for c in reversed(p):
        value = value * n + c
    return value


def sub_poly(a, b):
    out = [Fraction(0)] * max(len(a), len(b))
    for i, c in enumerate(a):
        out[i] += c
    for i, c in enumerate(b):
        out[i] -= c
    while len(out) > 1 and not out[-1]:
        out.pop()
    return out


def shift_poly(p, shift):
    return [sum(c * comb(j, i) * shift**(j-i)
                for j, c in enumerate(p) if j >= i)
            for i in range(len(p))]


def top_one(n):
    return n * (n - 1) * (2 * n - 1) // 6


def top_two(n):
    numerator = ((n - 2) * (10 * n**5 - 46 * n**4 + 53 * n**3
                           - 14 * n**2 + 87 * n + 90))
    assert numerator % 180 == 0
    return numerator // 180


def run(defect_cap, literal_order):
    assert defect_cap >= 2
    kernels, samples = construct_kernels(defect_cap)
    nmax = max(5 * defect_cap + 12, 100)
    rows = mountain_rows(kernels, nmax, defect_cap)
    literal = literal_mountain_rows(literal_order)
    literal_checks = 0
    for n, coeffs in enumerate(literal):
        for d in range(min(defect_cap, n) + 1):
            assert rows[n][d] == coeffs[n - d]
            literal_checks += 1
    polynomial_records = {}
    polynomials = {0: [Fraction(1)]}
    for d in range(1, defect_cap + 1):
        start = 2 * d + 1
        p = interpolate_integer_start([rows[n][d] for n in range(start, 5 * d + 2)], start)
        assert len(p) == 3 * d + 1
        leading = Fraction(1, 3**d * factorial(d))
        assert p[-1] == leading
        assert p[-2] / leading == Fraction(-3 * d * (6 * d - 1), 10)
        for n in range(start, nmax + 1):
            assert eval_poly(p, n) == rows[n][d]
        polynomial_records[str(d)] = [str(x) for x in p]
        polynomials[d] = p
    for n in range(2, nmax + 1):
        assert rows[n][1] == top_one(n)
        assert rows[n][2] == top_two(n)
    for n in range(3, 1001):
        r1, r2 = top_one(n), top_two(n)
        assert (n - 2) * r1*r1 > 2 * (n - 1) * r2
        x = n - 3
        quartic = 52*x**4 + 543*x**3 + 2102*x*x + 3393*x + 1530
        assert 180 * ((n - 2) * r1*r1 - 2 * (n - 1) * r2) == (n - 2) * (n - 1) * quartic
    # Exact short full primitive kernels used in the proof.
    assert kernels[1, 1] == [1, 1]  # m
    assert kernels[2, 2] == [2, 3, 1]  # m(m+3)/2
    # Full algebraic certificates, not extrapolated inequalities: the
    # proved degree/onset theorem identifies these exact polynomials.
    # Positive ordinary coefficients after a shift prove the infinite
    # tail, and the remaining admissible orders are listed explicitly.
    ulc_certificates = {}
    for d in range(1, min(3, defect_cap - 1) + 1):
        first = mul_poly([-d*(d+1), d],
                         mul_poly(polynomials[d], polynomials[d]))
        second = mul_poly([-d*(d+1), d+1],
                          mul_poly(polynomials[d-1], polynomials[d+1]))
        delta = sub_poly(first, second)
        shift = 2*d + 3
        shifted = shift_poly(delta, shift)
        assert len(shifted) == 6*d + 1
        assert all(c > 0 for c in shifted)
        small_values = {}
        for n in range(d+2, shift):
            value = (d*(n-1-d)*rows[n][d]**2
                     - (d+1)*(n-d)*rows[n][d-1]*rows[n][d+1])
            assert value > 0
            small_values[str(n)] = value
        ulc_certificates[str(d)] = {
            "valid_all_orders_from": d+2,
            "positive_polynomial_shift": shift,
            "shifted_coefficients_ascending": [str(c) for c in shifted],
            "remaining_small_orders_exact_delta": small_values,
        }
    report = {
        "status": "PASS",
        "defect_cap": defect_cap,
        "literal_order": literal_order,
        "literal_coefficient_checks": literal_checks,
        "kernel_sample_orders": list(samples),
        "normalized_kernels_in_binomial_m_minus_one_basis": {
            f"{b},{s}": c for (b, s), c in kernels.items()},
        "eventual_polynomial_coefficients_ascending": polynomial_records,
        "onset": {str(d): 2 * d + 1 for d in range(1, defect_cap + 1)},
        "renewal_replay_through": nmax,
        "first_upper_ULC_integer_checks": 998,
        "all_order_ULC_polynomial_certificates": ulc_certificates,
        "scope": "Exact replay supports the analytic all-defect degree proof; no full unimodality claim."
    }
    return report


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--defect-cap", type=int, default=4)
    parser.add_argument("--literal-order", type=int, default=9)
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()
    result = run(args.defect_cap, args.literal_order)
    payload = json.dumps(result, indent=2) + "\n"
    if args.output:
        args.output.write_text(payload)
    print(payload)
