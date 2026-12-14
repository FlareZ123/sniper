"""Exact-rational finite search for a K=5 Croft orientation switch.

This is a finite arithmetic certificate, not a proof for all denominators and
not a Lean formalization.  The accompanying note gives the reduction:
any switch forces j/n to be a lower continued-fraction convergent of
beta = acos(1/6)/(2*pi), and beta-j/n < pi/(6*m*m*n*n).

Only Python integer and Fraction arithmetic decide exclusions. Decimal values
are display-only. The analytic input is the standard alternating-series bounds,
the positive arcsine Taylor series, Machin's identity, and Legendre's criterion.
"""

from __future__ import annotations

import argparse
from decimal import Decimal, localcontext
from fractions import Fraction as F
import json
from pathlib import Path
import time


def atan_reciprocal_bounds(d: int, terms: int) -> tuple[F, F]:
    total = sum(
        (F((-1) ** k, (2 * k + 1) * d ** (2 * k + 1)) for k in range(terms)),
        F(0),
    )
    next_sum = total + F((-1) ** terms, (2 * terms + 1) * d ** (2 * terms + 1))
    return min(total, next_sum), max(total, next_sum)


def asin_sixth_bounds(terms: int) -> tuple[F, F]:
    # term_k = binom(2k,k)/(4^k(2k+1)6^(2k+1)). Every successive
    # term ratio is (2k+1)^2/[72(k+1)(2k+3)] < 1/36.
    term = F(1, 6)
    total = F(0)
    for k in range(terms):
        total += term
        term *= F((2 * k + 1) ** 2, 72 * (k + 1) * (2 * k + 3))
    return total, total + F(36, 35) * term


def critical_angle_bounds(terms: int) -> tuple[F, F, F, F]:
    a_lo, a_hi = atan_reciprocal_bounds(5, terms)
    b_lo, b_hi = atan_reciprocal_bounds(239, terms)
    pi_lo, pi_hi = 16 * a_lo - 4 * b_hi, 16 * a_hi - 4 * b_lo
    asin_lo, asin_hi = asin_sixth_bounds(terms)
    beta_lo = F(1, 4) - asin_hi / (2 * pi_lo)
    beta_hi = F(1, 4) - asin_lo / (2 * pi_hi)
    assert 3 < pi_lo < pi_hi < 4
    assert F(1, 5) < beta_lo < beta_hi < F(1, 4)
    return pi_lo, pi_hi, beta_lo, beta_hi


def decimal_display(value: F, precision: int = 24) -> str:
    with localcontext() as ctx:
        ctx.prec = precision
        return str(Decimal(value.numerator) / Decimal(value.denominator))


def finite_exclusion(limit_exponent: int, terms: int) -> dict:
    start = time.monotonic()
    limit = 10 ** limit_exponent
    pi_lo, pi_hi, beta_lo, beta_hi = critical_angle_bounds(terms)
    lo, hi = beta_lo, beta_hi
    p_old, p = 0, 1
    q_old, q = 1, 0
    coefficients: list[int] = []
    rows: list[dict] = []
    unresolved: list[dict] = []
    closest: tuple[F, dict] | None = None
    above_limit: dict | None = None

    while True:
        a = lo.numerator // lo.denominator
        if a != hi.numerator // hi.denominator:
            raise RuntimeError("Critical-angle interval does not fix the next CF coefficient; increase --terms")
        coefficients.append(a)
        p_old, p = p, a * p + p_old
        q_old, q = q, a * q + q_old
        candidate = F(p, q)
        if q > limit:
            above_limit = {"index": len(coefficients) - 1, "j": str(p), "n": str(q)}
            break

        if beta_lo <= candidate <= beta_hi:
            raise RuntimeError("Critical-angle interval does not separate this convergent; increase --terms")

        if q >= 3 and F(1, 5) < candidate < F(1, 4) and candidate < beta_lo:
            inverse = pow(p, -1, q)
            m_values = sorted(m if m >= 3 else m + q for m in (inverse, q - inverse))
            m_min = min(m_values)
            assert m_min >= 4  # Also follows from the K=5 Bezout constraints.
            gap_lower = beta_lo - candidate
            window_upper = pi_hi / (6 * m_min * m_min * q * q)
            ratio = gap_lower / window_upper
            excluded = gap_lower >= window_upper
            row = {
                "cf_index": len(coefficients) - 1,
                "j": str(p), "n": str(q), "previous_denominator": str(q_old),
                "base_m_values": [str(m) for m in m_values],
                "gap_lower_display": decimal_display(gap_lower),
                "window_upper_display": decimal_display(window_upper),
                "exclusion_ratio_lower_display": decimal_display(ratio),
                "excluded_by_exact_rational_comparison": excluded,
            }
            rows.append(row)
            if not excluded:
                unresolved.append(row)
            if closest is None or ratio < closest[0]:
                closest = (ratio, row)

        # Exact interval propagation: reciprocal reverses endpoint order.
        lo, hi = 1 / (hi - a), 1 / (lo - a)

    return {
        "schema": "croft-k5-cf-exclusion-agent69-v1",
        "status": "finite-exclusion-complete" if not unresolved else "candidate-requires-sign-evaluation",
        "scope": "K=5 only; no universal persistence conclusion",
        "denominator_limit_inclusive": str(limit),
        "series_terms_each": terms,
        "decision_arithmetic": "exact Python integers and fractions; decimals are display-only",
        "pi_interval_width_display": decimal_display(pi_hi - pi_lo),
        "beta_interval_width_display": decimal_display(beta_hi - beta_lo),
        "beta_lower_display": decimal_display(beta_lo, 100),
        "beta_upper_display": decimal_display(beta_hi, 100),
        "continued_fraction_prefix": coefficients,
        "first_convergent_above_limit": above_limit,
        "lower_convergents_checked": len(rows),
        "base_residue_classes_checked": 2 * len(rows),
        "closest_to_switch_window": None if closest is None else closest[1],
        "unresolved": unresolved,
        "rows": rows,
        "elapsed_seconds": time.monotonic() - start,
        "not_formally_kernel_checked": True,
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--limit-exponent", type=int, default=150)
    parser.add_argument("--terms", type=int, default=260)
    parser.add_argument("--output", type=Path, default=Path("croft-k5-cf-exclusion69.json"))
    args = parser.parse_args()
    result = finite_exclusion(args.limit_exponent, args.terms)
    args.output.write_text(json.dumps(result, indent=2) + "\n")
    summary = {k: v for k, v in result.items() if k not in {"rows", "continued_fraction_prefix"}}
    print(json.dumps(summary, indent=2))
