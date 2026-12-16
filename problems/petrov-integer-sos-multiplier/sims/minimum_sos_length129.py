#!/usr/bin/env python3
"""Exact constructor/checker for Agent129's sharp-multiplier SOS normal form.

No numerical optimizer or external package is used. Completeness of the
constructor follows from the separately cited ternary representation theorem;
the checks here do not substitute a finite sample for that theorem.
"""
from __future__ import annotations

import argparse
import json
from math import isqrt


def factor(n: int) -> dict[int, int]:
    out: dict[int, int] = {}
    p = 2
    while p * p <= n:
        while n % p == 0:
            out[p] = out.get(p, 0) + 1
            n //= p
        p = 3 if p == 2 else p + 2
    if n > 1:
        out[n] = out.get(n, 0) + 1
    return out


def predicted_length(m: int) -> int:
    if m < 2:
        raise ValueError("The manuscript assumes m >= 2")
    h = 3 * m - 2
    if isqrt(h) ** 2 == h:
        return 3
    return 4 if all(p % 3 != 2 or e % 2 == 0 for p, e in factor(h).items()) else 5


def parameter_range(m: int) -> range:
    bound = isqrt(4 * (3 * m - 2))
    # One spare endpoint on each side makes integer division conventions moot.
    return range((-bound - 1) // 3 - 1, (bound - 1) // 3 + 2)


def shortest_parameters(m: int) -> tuple[int, int, int]:
    wanted = predicted_length(m)
    for t in parameter_range(m):
        residual = 4 * m - 3 - 3 * t * t - 2 * t
        if residual < 0:
            continue
        if wanted == 3 and residual == 0:
            return t, 0, 0
        if wanted == 4 and isqrt(residual) ** 2 == residual:
            return t, isqrt(residual), 0
        if wanted == 5:
            for u in range(isqrt(residual) + 1):
                rest = residual - u * u
                if isqrt(rest) ** 2 == rest:
                    return t, u, isqrt(rest)
    raise AssertionError("No representation: contradicts the analytic theorem")


def polynomials(m: int, t: int, u: int, v: int) -> list[list[int]]:
    """Return coefficient lists in ascending order 1,X,X^2."""
    d = m * m - 1
    return [[m - t * d, 1, t],
            [m - 1 + t * d, 1, -t],
            [1 + (t + 1) * d, 0, -(t + 1)],
            [-u * d, 0, u], [-v * d, 0, v]]


def square_sum(ps: list[list[int]]) -> list[int]:
    coeff = [0] * 5
    for p in ps:
        for i, x in enumerate(p):
            for j, y in enumerate(p):
                coeff[i + j] += x * y
    return coeff


def check(m: int, params: tuple[int, int, int] | None = None,
          expected: int | None = None, factor_check: bool = True) -> dict:
    t, u, v = shortest_parameters(m) if params is None else params
    assert 3 * t * t + 2 * t + 1 + u * u + v * v == 4 * m - 2
    ps = [p for p in polynomials(m, t, u, v) if any(p)]
    n, d = 4 * m - 2, m * m - 1
    target = [n * (d * d + m), n, -2 * n * d, 0, n]
    assert square_sum(ps) == target
    if factor_check:
        assert len(ps) == predicted_length(m)
    if expected is not None:
        assert len(ps) == expected
    return {"m": m, "length": len(ps), "parameters": [t, u, v],
            "coefficients": ps, "target_coefficients": target}


def four_square_count(m: int) -> int:
    assert predicted_length(m) == 4
    h = 3 * m - 2
    product = 1
    for p, e in factor(h).items():
        if p % 3 == 1:
            product *= e + 1
    assert product % 2 == 0
    predicted = 3 * product // 2
    actual = sum(1 for t in parameter_range(m)
                 if (r := 4 * m - 3 - 3 * t * t - 2 * t) > 0
                 and isqrt(r) ** 2 == r)
    assert actual == predicted
    return actual


def focused_checks() -> dict:
    cases = {2: 3, 3: 4, 4: 5, 5: 4, 6: 3, 7: 4, 8: 5,
             9: 3, 10: 4, 12: 5, 17: 3, 18: 4, 22: 3,
             31: 4, 34: 3, 59: 4, 115: 4}
    reports = [check(m, expected=length) for m, length in cases.items()]
    counts = {m: four_square_count(m) for m in (3, 5, 10, 31, 59, 115)}
    # An explicit enormous example checks construction without a factoring or
    # search loop. Odd u makes m divisible by 4, so the analytic 2-adic
    # obstruction proves that five is minimal.
    u = 10 ** 30 + 1
    m = u * u + 3
    assert m % 4 == 0 and (3 * m - 2) % 4 == 2
    huge = check(m, (0, 2 * u, 3), expected=5, factor_check=False)
    residues = sorted({(3 * t * t + 2 * t + 1 + a * a) % 16
                       for t in range(16) for a in range(16)})
    assert 14 not in residues
    return {"status": "PASS", "focused_cases": len(reports),
            "shortest_lengths": cases, "four_square_counts": counts,
            "mod16_attainable": residues, "large_explicit_example": huge}


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("m", type=int, nargs="?")
    args = parser.parse_args()
    result = focused_checks() if args.m is None else check(args.m)
    print(json.dumps(result, indent=2, sort_keys=True))
