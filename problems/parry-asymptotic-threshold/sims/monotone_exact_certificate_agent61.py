#!/usr/bin/env python3
"""Exact all-index scalar certificate for monotone positive Parry digits.

Python standard library only.  Every decision uses integers/Fraction; no floats.
See ../im-results/monotone-exponents-agent61.md for the renewal-matrix proof.

Examples:
  python monotone_exact_certificate_agent61.py 6 6 1 1 1
  python monotone_exact_certificate_agent61.py --scan --max-m 8 --max-digit 7

A CERTIFIED result proves C*P_n - T_n > 0 for every n >= 0.  A rejected
sufficient criterion is not a counterexample to that recurrence inequality.
"""

from __future__ import annotations

import argparse
from fractions import Fraction
from itertools import combinations_with_replacement
import json
from pathlib import Path
import time


def rational_text(x: Fraction) -> str:
    return str(x.numerator) if x.denominator == 1 else f"{x.numerator}/{x.denominator}"


def validate_digits(values) -> tuple[int, ...]:
    t = tuple(values)
    if len(t) < 2 or any(type(x) is not int or x < 1 for x in t):
        raise ValueError("Need at least two positive integer digits.")
    if any(t[i] < t[i + 1] for i in range(len(t) - 1)):
        raise ValueError("Digits must be nonincreasing.")
    return t


def fraction_solve(matrix, rhs) -> list[Fraction]:
    """Gaussian elimination with exact rational arithmetic and pivoting."""
    n = len(rhs)
    a = [[Fraction(x) for x in row] + [Fraction(y)]
         for row, y in zip(matrix, rhs)]
    for col in range(n):
        pivot = next((r for r in range(col, n) if a[r][col]), None)
        if pivot is None:
            raise ArithmeticError("Singular cyclic system.")
        a[col], a[pivot] = a[pivot], a[col]
        pivot_value = a[col][col]
        for j in range(col, n + 1):
            a[col][j] /= pivot_value
        for row in range(col + 1, n):
            factor = a[row][col]
            if factor:
                for j in range(col, n + 1):
                    a[row][j] -= factor * a[col][j]
    answer = [Fraction(0)] * n
    for row in range(n - 1, -1, -1):
        answer[row] = a[row][n] - sum(
            (a[row][j] * answer[j] for j in range(row + 1, n)), Fraction(0))
    # Validate the exact output, independently of the triangularized rows.
    if any(sum((Fraction(v) * x for v, x in zip(row, answer)), Fraction(0)) != y
           for row, y in zip(matrix, rhs)):
        raise ArithmeticError("Exact cyclic-system residual did not vanish.")
    return answer


def cyclic_solution(t: tuple[int, ...]) -> tuple[list[Fraction], list[Fraction]]:
    k = len(t) - 1
    a = [[0] * k for _ in range(k)]
    for r in range(k):
        a[r][r] -= 1
        for j, tj in enumerate(t, 1):
            a[r][(r - j) % k] += tj
    p = fraction_solve(a, list(t[:-1]))
    total = sum(p, Fraction(0))
    if total != Fraction(sum(t) - t[-1], sum(t) - 1):
        raise ArithmeticError("Cyclic sum identity failed.")
    return p, [total + x for x in p]


def initial_lengths(t: tuple[int, ...]) -> tuple[list[int], list[int]]:
    """Exact P_n and T_n for 0 <= n < m, using their defining recurrences."""
    m = len(t)
    rewards = t[1:-1] + t[:1]
    p = [1]
    q = [0]
    for n in range(1, m):
        p.append(1 + sum(t[i - 1] * p[n - i] for i in range(1, n + 1)))
        q.append(sum(rewards[j] * p[n - 1 - j] for j in range(n)))
    return p, q


def polynomial_numerator(t: tuple[int, ...], numerator: int, denominator: int) -> int:
    """denominator**m * (x**m - t1*x**(m-1) - ... - tm), x=num/den."""
    result, denominator_power = 1, denominator
    for digit in t:
        result = numerator * result - digit * denominator_power
        denominator_power *= denominator
    return result


def root_interval(t: tuple[int, ...], lower: Fraction, upper: Fraction,
                  completed: int, target: int) -> tuple[Fraction, Fraction, int]:
    """Maintain lower <= beta <= upper; signs are checked with integers."""
    while completed < target and lower != upper:
        mid = (lower + upper) / 2
        value = polynomial_numerator(t, mid.numerator, mid.denominator)
        if value < 0:
            lower = mid
        elif value > 0:
            upper = mid
        else:
            lower = upper = mid
        completed += 1
    return lower, upper, completed


def periodic_value(t: tuple[int, ...], x: Fraction) -> Fraction:
    """C(x)=sum_{j>=1} c_(j-1)*x**(-j), strictly decreasing for x>1."""
    if x <= 1:
        raise ValueError("Series argument must exceed one.")
    numerator = Fraction(0)
    rewards = t[1:-1] + t[:1]
    for digit in rewards:
        numerator = numerator * x + digit
    return numerator / (x ** (len(t) - 1) - 1)


def certify(values, start_bits: int = 24, max_bits: int = 4096) -> dict:
    t = validate_digits(values)
    if not (1 <= start_bits <= max_bits):
        raise ValueError("Require 1 <= start_bits <= max_bits.")
    m, k = len(t), len(t) - 1
    p, b = cyclic_solution(t)
    minimum_b = min(b)
    lengths, rewards = initial_lengths(t)
    lower, upper = Fraction(t[0]), Fraction(t[0] + 1)
    if polynomial_numerator(t, lower.numerator, lower.denominator) >= 0:
        raise ArithmeticError("Initial lower root bracket has the wrong sign.")
    if polynomial_numerator(t, upper.numerator, upper.denominator) <= 0:
        raise ArithmeticError("Initial upper root bracket has the wrong sign.")
    completed, target = 0, start_bits
    while True:
        lower, upper, completed = root_interval(t, lower, upper, completed, target)
        # This monotone-series bound is safe.  Do not substitute endpoints
        # naively into (beta-t1)+(beta-tm)/(beta**k-1): that identity uses
        # the root equation and is not an identity in a free variable.
        value_lower = periodic_value(t, upper)
        value_upper = periodic_value(t, lower) if lower > 1 else None
        h_lower = [value_lower * lengths[n] - rewards[n] - b[n % k]
                   for n in range(m)]
        margin_lower = minimum_b + min(h_lower)
        margin_upper = None if value_upper is None else minimum_b + min(
            value_upper * lengths[n] - rewards[n] - b[n % k] for n in range(m))
        if margin_lower > 0:
            status = "CERTIFIED_ALL_N"
            break
        if margin_upper is not None and margin_upper <= 0:
            status = "SUFFICIENT_CRITERION_REJECTED"
            break
        if completed >= max_bits or lower == upper:
            status = "INCONCLUSIVE_AT_PRECISION_LIMIT"
            break
        target = min(max_bits, max(completed + 1, 2 * target))
    return {
        "status": status,
        "digits": list(t),
        "cyclic_p": [rational_text(x) for x in p],
        "b": [rational_text(x) for x in b],
        "minimum_b": rational_text(minimum_b),
        "initial_P": lengths,
        "initial_T": rewards,
        "root_bisections": completed,
        "beta_lower": rational_text(lower),
        "beta_upper": rational_text(upper),
        "V_lower": rational_text(value_lower),
        "V_upper": None if value_upper is None else rational_text(value_upper),
        "initial_h_lower": [rational_text(x) for x in h_lower],
        "margin_lower": rational_text(margin_lower),
        "margin_upper": None if margin_upper is None else rational_text(margin_upper),
        "negative_cyclic_entry": any(x < 0 for x in p),
        "zero_cyclic_entry": any(x == 0 for x in p),
        "claim": "For every integer n >= 0, V*P_n-T_n > 0." if status == "CERTIFIED_ALL_N" else None,
    }


def scan(max_m: int, max_digit: int, start_bits: int, max_bits: int) -> dict:
    count = negative = zero = 0
    least_margin = None
    hardest = 0
    per_m = []
    started = time.monotonic()
    for m in range(3, max_m + 1):
        at_start = count
        for values in combinations_with_replacement(range(1, max_digit + 1), m):
            result = certify(tuple(reversed(values)), start_bits, max_bits)
            count += 1
            negative += int(result["negative_cyclic_entry"])
            zero += int(result["zero_cyclic_entry"])
            hardest = max(hardest, result["root_bisections"])
            if result["status"] != "CERTIFIED_ALL_N":
                return {"status": "SCAN_STOPPED", "checked": count, "first_unproved": result}
            margin = Fraction(result["margin_lower"])
            if least_margin is None or margin < least_margin[0]:
                least_margin = margin, result["digits"]
        progress = {"m": m, "tuples": count - at_start, "cumulative": count}
        per_m.append(progress)
        print(json.dumps({"exact_scan_progress": progress}), flush=True)
    return {
        "status": "ALL_TUPLES_CERTIFIED_FOR_ALL_N",
        "domain": {"m_min": 3, "m_max": max_m, "leading_digit_max": max_digit,
                   "digits": "positive nonincreasing integers"},
        "tuples": count,
        "negative_cyclic_entry_tuples": negative,
        "zero_cyclic_entry_tuples": zero,
        "maximum_root_bisections": hardest,
        "smallest_certified_lower_margin": rational_text(least_margin[0]) if least_margin else None,
        "smallest_margin_digits": least_margin[1] if least_margin else None,
        "per_m": per_m,
        "elapsed_seconds": round(time.monotonic() - started, 3),
        "arithmetic": "All certificate decisions use integer/Fraction arithmetic only.",
        "scope": "Each tested tuple is certified for every n>=0; the finite tuple domain is not a universal proof over all digit tuples.",
    }


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("digits", nargs="*", type=int)
    parser.add_argument("--scan", action="store_true")
    parser.add_argument("--max-m", type=int, default=8)
    parser.add_argument("--max-digit", type=int, default=7)
    parser.add_argument("--start-bits", type=int, default=24)
    parser.add_argument("--max-bits", type=int, default=4096)
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()
    if args.scan:
        if args.digits or args.max_m < 3 or args.max_digit < 1:
            parser.error("Scan requires no positional digits, max-m>=3, max-digit>=1.")
        result = scan(args.max_m, args.max_digit, args.start_bits, args.max_bits)
    else:
        if not args.digits:
            parser.error("Supply a monotone digit tuple, or --scan.")
        result = certify(args.digits, args.start_bits, args.max_bits)
    rendered = json.dumps(result, indent=2) + "\n"
    if args.output:
        args.output.write_text(rendered, encoding="utf-8")
    print(rendered, end="")
    return 0 if result["status"] in {"CERTIFIED_ALL_N", "ALL_TUPLES_CERTIFIED_FOR_ALL_N"} else 2


if __name__ == "__main__":
    raise SystemExit(main())
