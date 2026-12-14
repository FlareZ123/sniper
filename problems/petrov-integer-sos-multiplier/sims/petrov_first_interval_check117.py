#!/usr/bin/env python3
"""Exact identity and witness checks for the two new first-interval rows.

Run from this directory or by its path. Uses the sparse polynomial operations
in petrov_min_squares_check117.py and only the Python standard library.
"""

import argparse
import json
from collections import Counter
from math import isqrt
from petrov_min_squares_check117 import add, scale, mul, square, const, expected_count


def polynomial_squares(polys):
    result = [{} for _ in range(5)]
    for poly in polys:
        for i, a in enumerate(poly):
            for j, b in enumerate(poly):
                result[i + j] = add(result[i + j], mul(a, b))
    return result


def check_symbolic_identities():
    # Here the sparse variables are (m,t,s); X is the outer polynomial variable.
    m, t, s = ({(1, 0, 0): 1}, {(0, 1, 0): 1}, {(0, 0, 1): 1})
    one = const(1)
    d = add(square(m), const(-1))
    q_sq = [square(d), {}, scale(-2, d), {}, one]
    f = [add(square(d), m), one, scale(-2, d), {}, one]

    def g(a, v, u):
        return [add(u, scale(-1, mul(a, d))), v, a]

    middle = [
        g(t, one, m), g(scale(-1, t), one, m),
        g(s, {}, one), g(scale(-1, add(s, one)), {}, one),
    ]
    middle_r = add(scale(4, m), const(-1), scale(-2, square(t)),
                   scale(-2, square(s)), scale(-2, s))
    middle_rhs = [add(a, mul(middle_r, b))
                  for a, b in zip(polynomial_squares(middle), q_sq)]
    assert middle_rhs == [mul(scale(4, m), c) for c in f]

    endpoint = [
        g(t, one, add(m, one)), g(scale(-1, t), one, m),
        g(scale(-1, add(t, one)), {}, one),
    ]
    endpoint_r = add(scale(4, m), one, scale(-3, square(t)), scale(-2, t))
    endpoint_rhs = [add(a, mul(endpoint_r, b))
                    for a, b in zip(polynomial_squares(endpoint), q_sq)]
    assert endpoint_rhs == [mul(add(scale(4, m), const(2)), c) for c in f]


def check_integral_polynomials(m, n, rows):
    d = m * m - 1
    polys = [(u - a * d, v, a) for a, v, u in rows]
    assert all(any(poly) for poly in polys)
    actual = [0] * 5
    for poly in polys:
        for i, a in enumerate(poly):
            for j, b in enumerate(poly):
                actual[i + j] += a * b
    assert actual == [n * (d * d + m), n, -2 * n * d, 0, n]


def middle_witness(m):
    bound = isqrt(2 * m) + 1
    for t in range(1, bound + 1, 2):
        for s in range(-bound, bound + 1):
            residual = 4 * m - 1 - 2 * t * t - 2 * s * s - 2 * s
            if residual < 0:
                continue
            y = isqrt(residual)
            if y * y == residual:
                assert y % 2 == 1
                return t, s, y
    raise AssertionError(("No middle witness", m))


def run(limit):
    assert limit >= 2
    check_symbolic_identities()
    bound = 4 * limit + 1
    squares = {a * a: a for a in range(isqrt(bound) + 1)}
    two = {}
    for a in range(isqrt(bound) + 1):
        for b in range(a, isqrt(bound - a * a) + 1):
            two.setdefault(a * a + b * b, (a, b))
    endpoint_histogram = Counter()
    for m in range(2, limit + 1):
        t, s, y = middle_witness(m)
        check_integral_polynomials(m, 4 * m, [
            (t, 1, m), (-t, 1, m), (s, 0, 1), (-s - 1, 0, 1), (y, 0, 0),
        ])
        root = isqrt(4 * (3 * m + 1))
        best = None
        for t in range(-((root + 1) // 3), (root - 1) // 3 + 1):
            residual = 4 * m + 1 - 3 * t * t - 2 * t
            assert residual >= 0
            if residual == 0:
                extra = ()
            elif residual in squares:
                extra = (squares[residual],)
            elif residual in two:
                extra = two[residual]
            else:
                continue
            candidate = (3 + len(extra), t, extra)
            if best is None or candidate < best:
                best = candidate
        assert best is not None
        count, t, extra = best
        assert count == expected_count(m + 1)
        check_integral_polynomials(m, 4 * m + 2, [
            (t, 1, m + 1), (-t, 1, m), (-t - 1, 0, 1),
            *((a, 0, 0) for a in extra),
        ])
        endpoint_histogram[count] += 1
    return {
        "symbolic_identities_over_Z_m_t_s_X": "PASS",
        "range": [2, limit],
        "middle_five_square_constructions": limit - 1,
        "endpoint_optimal_constructions": limit - 1,
        "coefficient_checks": 2 * (limit - 1),
        "endpoint_length_histogram": dict(sorted(endpoint_histogram.items())),
        "scope": "Finite witness checks; lower bounds and general existence are proved in the note.",
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--limit", type=int, default=1000)
    args = parser.parse_args()
    print(json.dumps(run(args.limit), indent=2, sort_keys=True))
