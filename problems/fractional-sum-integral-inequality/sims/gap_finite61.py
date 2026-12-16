#!/usr/bin/env python3
"""Exact finite gap proof for a_n-a_(n+1)>1/(121*n*sqrt(n)), 2<=n<120.

This new author-level computation imports Agent61's independently derived
Calculator, without changing its frozen n<=60 verifier.  It evaluates the
literal original cell sum, rather than the summation-by-parts formula used
by that verifier.  All proposal bisections and final signs are exact integer
interval decisions; no floating point or unverified root value is used.
"""

from __future__ import annotations

import argparse
import json
from fractions import Fraction
from math import isqrt
from pathlib import Path
from time import perf_counter

from finite_review61 import (
    Calculator, I, ZERO, SCALE, BITS, POWER_TERMS, INTEGRAL_TERMS,
    INPUT_BLOB, git_blob, require,
)


def difference(n: int, p: int, q: int) -> I:
    """Enclose the ORIGINAL D_n(p/q), at the newly required n<=120."""
    require(type(n) is int and 2 <= n <= 120, "index outside new finite range")
    require(type(p) is int and type(q) is int and 0 < p < q,
            "exponent outside (0,1)")
    c = Calculator(p, q)
    r = Calculator(q - p, q)
    beta = c.small_integral(1, 2) + r.small_integral(1, 2)
    f = [ZERO]
    for m in range(1, n):
        if 2 * m <= n:
            f.append(c.small_integral(m, n))
        else:
            f.append(beta - r.small_integral(n - m, n))
    f.append(beta)
    value = ZERO - f[1]
    for m in range(1, n):
        weight = c.power(m * (m + 1)).reciprocal()
        value = value + weight * (f[m + 1] - f[m])
    return value


def certified_bracket(n: int, steps: int = 24) -> tuple[Fraction, Fraction]:
    """Propose a short bracket using only certified signs.

    The unique-root theorem supplies the starting open bracket (1/2,3/4).
    It is not necessary to trust these brackets in final verification: both
    shifted separators are evaluated afresh by the original-expression sum.
    """
    low, high = Fraction(1, 2), Fraction(3, 4)
    for _ in range(steps):
        middle = (low + high) / 2
        v = difference(n, middle.numerator, middle.denominator)
        if v.hi < 0:
            low = middle
        elif v.lo > 0:
            high = middle
        else:
            raise RuntimeError(f"root proposal interval ambiguous at n={n}")
    return low, high


def build_separators(source: Path) -> dict[int, Fraction]:
    raw = source.read_bytes()
    require(git_blob(raw) == INPUT_BLOB, "original separator file is not frozen")
    data = json.loads(raw)
    require([r["n"] for r in data["separators"]] == list(range(2, 60)),
            "original separator list does not cover exactly 2,...,59")
    separators = {
        r["n"]: Fraction(r["numerator"], r["denominator"])
        for r in data["separators"]
    }
    roots = {}
    for n in range(60, 121):
        roots[n] = certified_bracket(n)
        if n % 10 == 0:
            print(f"certified proposal bracket through n={n}", flush=True)
    for n in range(60, 120):
        # Midpoint of midpoint brackets, merely an untrusted final proposal.
        separators[n] = sum(roots[n] + roots[n + 1], Fraction(0)) / 4
    return separators


def verify(separators: dict[int, Fraction]) -> dict:
    require(sorted(separators) == list(range(2, 120)),
            "new finite range must be exactly 2,...,119")
    rows = []
    minimum_margin = None
    maximum_width = 0
    for n in range(2, 120):
        k = isqrt(n)
        require(k >= 1 and k * k <= n < (k + 1) * (k + 1),
                "incorrect integer square-root bridge")
        delta = Fraction(1, 121 * n * k)
        center = separators[n]
        lower = center - delta / 2
        upper = center + delta / 2
        require(Fraction(1, 2) < lower < upper < Fraction(3, 4),
                f"shifted exponents outside reviewed sign domain at n={n}")
        dn = difference(n, upper.numerator, upper.denominator)
        dnext = difference(n + 1, lower.numerator, lower.denominator)
        require(dn.hi < 0 and dnext.lo > 0,
                f"root-gap inequality not certified at n={n}")
        margin = min(-dn.hi, dnext.lo)
        minimum_margin = margin if minimum_margin is None else min(minimum_margin, margin)
        maximum_width = max(maximum_width, dn.hi - dn.lo, dnext.hi - dnext.lo)
        rows.append({
            "n": n,
            "sqrt_floor": k,
            "separator": [center.numerator, center.denominator],
            "delta": [delta.numerator, delta.denominator],
            "upper_exponent": [upper.numerator, upper.denominator],
            "lower_exponent": [lower.numerator, lower.denominator],
            "D_n_at_upper_scaled": [dn.lo, dn.hi],
            "D_next_at_lower_scaled": [dnext.lo, dnext.hi],
        })
    helper = Path(__file__).with_name("finite_review61.py").read_bytes()
    return {
        "status": "all 118 quantitative gap pairs certified by exact intervals",
        "claim": "a_n-a_(n+1) > 1/(121*n*sqrt(n)) for every integer 2<=n<120",
        "stronger_finite_claim": "a_n-a_(n+1) > 1/(121*n*floor(sqrt(n)))",
        "method": "literal cell sum; odds beta moments; alternating binomial powers",
        "finite_helper_git_blob": git_blob(helper),
        "original_separator_git_blob": INPUT_BLOB,
        "scale": SCALE,
        "bits": BITS,
        "power_terms": POWER_TERMS,
        "integral_terms": INTEGRAL_TERMS,
        "pairs": len(rows),
        "strict_signs": 2 * len(rows),
        "minimum_margin_scaled": minimum_margin,
        "maximum_width_scaled": maximum_width,
        "rows": rows,
    }


def main() -> None:
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--source-separators", type=Path,
                   default=Path(__file__).with_name("separators51.json"))
    p.add_argument("--reuse-proposals", type=Path,
                   help="optional previous output; only rational centers are read, all signs recomputed")
    p.add_argument("--output", type=Path,
                   default=Path(__file__).with_name("gap_finite61.json"))
    args = p.parse_args()
    start = perf_counter()
    if args.reuse_proposals is None:
        separators = build_separators(args.source_separators)
    else:
        old = json.loads(args.reuse_proposals.read_text())
        separators = {r["n"]: Fraction(*r["separator"]) for r in old["rows"]}
    report = verify(separators)
    args.output.write_text(json.dumps(report, indent=2) + "\n")
    print(report["status"])
    print(f"minimum strict sign margin {report['minimum_margin_scaled']}/{SCALE}")
    print(f"maximum enclosure width {report['maximum_width_scaled']}/{SCALE}")
    print(f"elapsed seconds {perf_counter() - start:.3f}")


if __name__ == "__main__":
    main()
