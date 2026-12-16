#!/usr/bin/env python3
"""Exact coefficient diagnostics for the BP and BP^0 counting asymptotics.

No third-party packages are used.  All schedule counts and partition counts
are computed as integers; Decimal is used only for displaying ratios.
Run: python bp-schedule-asymptotics.py --n 1000
"""

from __future__ import annotations

import argparse
from decimal import Decimal, localcontext
import json
from math import factorial
from pathlib import Path
from time import perf_counter


def equality_counts(limit: int) -> list[int]:
    """Return n! [x^n] prod_j sum_m x^(jm)/(m!)^j for 0 <= n <= limit.

    When the jth factor contributes degree r=jm, the integer multiplier
    taking the old degree n to n+r is (n+r)! / (n! (m!)^j).
    Its value at n=0 is a multinomial coefficient; its successive ratio
    is (n+r+1)/(n+1).  Thus each convolution uses only integer arithmetic.
    """
    facts = [factorial(n) for n in range(limit + 1)]
    # The j=1 factor is exp(x), so n! times every coefficient is one.
    current = [1] * (limit + 1)
    for j in range(2, limit + 1):
        previous = current
        current = previous.copy()  # m=0
        for m in range(1, limit // j + 1):
            degree = j * m
            multiplier = facts[degree] // facts[m] ** j
            for n in range(limit - degree + 1):
                current[n + degree] += previous[n] * multiplier
                multiplier = multiplier * (n + degree + 1) // (n + 1)
    return current


def distinct_partition_counts(limit: int) -> list[int]:
    current = [0] * (limit + 1)
    current[0] = 1
    for part in range(1, limit + 1):
        for n in range(limit, part - 1, -1):
            current[n] += current[n - part]
    return current


def raw_counts(limit: int) -> list[int]:
    current = [1] * (limit + 1)
    for n in range(1, limit):
        current[n + 1] = (2 * n + 1) * current[n] - n * (n - 1) * current[n - 1]
    return current


def direct_partition_count(n: int) -> int:
    """Independent partition-sum diagnostic for a small n."""
    fact_n = factorial(n)

    def visit(remaining: int, maximum: int, denominator: int) -> int:
        if remaining == 0:
            assert fact_n % denominator == 0
            return fact_n // denominator
        if maximum == 0:
            return 0
        return sum(
            visit(remaining - maximum * m, maximum - 1,
                  denominator * factorial(m) ** maximum)
            for m in range(remaining // maximum + 1)
        )

    return visit(n, n, 1)


def constant(precision: int = 70, j_max: int = 200, m_max: int = 100):
    """Numerically evaluate C; return explicit analytic truncation bounds.

    C_J = prod_{j<=J}(1+c_j/2).  The omitted j-tail has logarithm at most
    (e-2)2^-J.  Omitting m>M in each retained factor changes its logarithm
    by at most half the omitted positive sum.  For t=1/(M+1)!, that
    double sum is at most ((M+2)/(M+1))*t/(1-t), even if all j>=1 are
    included.  Decimal roundoff is separate and not interval certified.
    """
    with localcontext() as ctx:
        ctx.prec = precision
        value = Decimal(1)
        inverse_facts = [Decimal(1) / factorial(m) for m in range(2, m_max + 1)]
        for j in range(1, j_max + 1):
            correction = sum((x ** j for x in inverse_facts), Decimal(0))
            value *= 1 + correction / 2
        j_tail_log_bound = (Decimal(1).exp() - 2) / Decimal(2) ** j_max
        t = Decimal(1) / factorial(m_max + 1)
        m_tail_log_bound = Decimal(m_max + 2) / (m_max + 1) * t / (1 - t) / 2
        return +value, +j_tail_log_bound, +m_tail_log_bound


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--n", type=int, default=1000)
    parser.add_argument("--output", type=Path, default=Path("bp-schedule-asymptotics.json"))
    args = parser.parse_args()
    if args.n < 20:
        parser.error("--n must be at least 20 for the small exact diagnostic")
    started = perf_counter()
    equal = equality_counts(args.n)
    raw = raw_counts(args.n)
    distinct = distinct_partition_counts(args.n)
    for n in range(21):
        assert equal[n] == direct_partition_count(n), (n, equal[n])
    assert equal[:11] == [1, 1, 3, 13, 67, 471, 3591, 33573, 329043, 3919387, 47827093]
    assert raw[:11] == [1, 1, 3, 13, 73, 501, 4051, 37633, 394353, 4596553, 58941091]
    assert all(factorial(n) * distinct[n] <= equal[n] <= raw[n] for n in range(args.n + 1))

    with localcontext() as ctx:
        ctx.prec = 70
        C, j_tail, m_tail = constant()
        # A fixed decimal for pi is more than adequate for displayed values.
        pi = Decimal("3.1415926535897932384626433832795028841971693993751058209749445923078164")
        three = Decimal(3)
        exponent = Decimal(2) - pi / three.sqrt()
        ratio_prefactor = C * (Decimal(1) / 2).exp() * pi.sqrt() / (2 * three.sqrt().sqrt())
        rows = []
        for n in sorted({10, 25, 50, 100, 200, 500, args.n}):
            if n > args.n:
                continue
            a_over_q = Decimal(equal[n]) / (factorial(n) * distinct[n])
            exact_ratio = Decimal(equal[n]) / raw[n]
            ratio_equivalent = ratio_prefactor * (-exponent * Decimal(n).sqrt()).exp()
            q_equivalent = (pi * (Decimal(n) / 3).sqrt()).exp() / (
                4 * three.sqrt().sqrt() * Decimal(n).sqrt().sqrt() ** 3
            )
            b_equivalent = (2 * Decimal(n).sqrt() - Decimal(1) / 2).exp() / (
                2 * pi.sqrt() * Decimal(n).sqrt().sqrt() ** 3
            )
            rows.append({
                "n": n,
                "a_n_over_q_n": str(a_over_q),
                "a_n_over_C_q_n": str(a_over_q / C),
                "equality_over_raw": str(exact_ratio),
                "equality_over_raw_equivalent": str(ratio_equivalent),
                "ratio_over_equivalent": str(exact_ratio / ratio_equivalent),
                "q_over_equivalent": str(Decimal(distinct[n]) / q_equivalent),
                "b_over_equivalent": str(Decimal(raw[n]) / factorial(n) / b_equivalent),
            })
        report = {
            "limit": args.n,
            "integer_coefficient_computation": True,
            "independent_partition_sums_checked_through": 20,
            "C": str(C),
            "C_log_j_tail_bound": str(j_tail),
            "C_log_m_tail_bound": str(m_tail),
            "C_numerical_rounding": "70-digit Decimal, not a certified interval",
            "ratio_prefactor": str(ratio_prefactor),
            "ratio_decay_exponent": str(exponent),
            "initial_equality_counts": equal[:21],
            "initial_raw_counts": raw[:21],
            "rows": rows,
            "seconds": perf_counter() - started,
        }
        args.output.write_text(json.dumps(report, indent=2) + "\n")
        print("Exact integer diagnostics: PASS (partition sums n=0..20; source initial terms).")
        print(f"Computed all coefficients through n={args.n} in {report['seconds']:.3f}s.")
        print(f"C = {C}")
        print(f"ratio_prefactor = {ratio_prefactor}")
        print(f"ratio_decay_exponent = {exponent}")
        print("n  a_n/q(n)  a_n/(C q(n))  BP0/BP  (BP0/BP)/equivalent")
        for row in rows:
            print(f"{row['n']:4d}  {Decimal(row['a_n_over_q_n']):.12f}  "
                  f"{Decimal(row['a_n_over_C_q_n']):.12f}  "
                  f"{Decimal(row['equality_over_raw']):.12f}  "
                  f"{Decimal(row['ratio_over_equivalent']):.12f}")
        print(f"Diagnostic report: {args.output}")


if __name__ == "__main__":
    main()
