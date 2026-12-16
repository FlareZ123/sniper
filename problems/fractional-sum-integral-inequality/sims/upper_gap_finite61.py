#!/usr/bin/env python3
"""Exact finite upper-gap bound a_n-a_(n+1)<1/(5*n*sqrt(n)), 2<=n<120.

Existing rational centers are untrusted proposals.  Both signs at the new
shifted exponents are recomputed by the exact original-expression wrapper.
No stored sign bound, bracket, floating root, or quantitative theorem is
used to decide a new sign.
"""

from __future__ import annotations

import argparse
import json
from fractions import Fraction
from math import isqrt
from pathlib import Path
from time import perf_counter

from finite_review61 import SCALE, BITS, POWER_TERMS, INTEGRAL_TERMS, git_blob, require
from gap_finite61 import difference


def verify(proposals: Path) -> dict:
    raw = proposals.read_bytes()
    source = json.loads(raw)
    require([r["n"] for r in source["rows"]] == list(range(2, 120)),
            "proposal rows must cover exactly 2,...,119")
    rows = []
    minimum_margin = None
    maximum_width = 0
    for r in source["rows"]:
        n = r["n"]
        center = Fraction(*r["separator"])
        k = isqrt(n)
        if k * k < n:
            k += 1
        require(k >= 1 and (k - 1) * (k - 1) < n <= k * k,
                "incorrect ceiling-square-root bridge")
        eta = Fraction(1, 5 * n * k)
        lower = center - eta / 2
        upper = center + eta / 2
        require(Fraction(0) < lower < upper < Fraction(1),
                f"shifted exponents outside reviewed (0,1) sign domain, n={n}")
        dn = difference(n, upper.numerator, upper.denominator)
        dnext = difference(n + 1, lower.numerator, lower.denominator)
        require(dn.lo > 0 and dnext.hi < 0,
                f"upper root gap is not certified, n={n}")
        margin = min(dn.lo, -dnext.hi)
        minimum_margin = margin if minimum_margin is None else min(minimum_margin, margin)
        maximum_width = max(maximum_width, dn.hi - dn.lo, dnext.hi - dnext.lo)
        rows.append({
            "n": n,
            "sqrt_ceil": k,
            "separator": [center.numerator, center.denominator],
            "eta": [eta.numerator, eta.denominator],
            "upper_exponent": [upper.numerator, upper.denominator],
            "lower_exponent": [lower.numerator, lower.denominator],
            "D_n_at_upper_scaled": [dn.lo, dn.hi],
            "D_next_at_lower_scaled": [dnext.lo, dnext.hi],
        })
    base = Path(__file__).parent
    return {
        "status": "all 118 quantitative upper-gap pairs certified by exact intervals",
        "claim": "a_n-a_(n+1) < 1/(5*n*sqrt(n)) for every integer 2<=n<120",
        "stronger_finite_claim": "a_n-a_(n+1) < 1/(5*n*ceil(sqrt(n)))",
        "method": "literal cell sum; odds beta moments; alternating binomial powers",
        "finite_helper_git_blob": git_blob((base / "finite_review61.py").read_bytes()),
        "difference_wrapper_git_blob": git_blob((base / "gap_finite61.py").read_bytes()),
        "untrusted_proposals_git_blob": git_blob(raw),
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
    p.add_argument("--proposals", type=Path,
                   default=Path(__file__).with_name("gap_finite61.json"))
    p.add_argument("--output", type=Path,
                   default=Path(__file__).with_name("upper_gap_finite61.json"))
    args = p.parse_args()
    start = perf_counter()
    report = verify(args.proposals)
    args.output.write_text(json.dumps(report, indent=2) + "\n")
    print(report["status"])
    print(f"minimum strict sign margin {report['minimum_margin_scaled']}/{SCALE}")
    print(f"maximum enclosure width {report['maximum_width_scaled']}/{SCALE}")
    print(f"elapsed seconds {perf_counter() - start:.3f}")


if __name__ == "__main__":
    main()
