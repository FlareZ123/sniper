#!/usr/bin/env python3
"""Exact arithmetic certificate for the eight-pair boundary lemma."""
import json
from fractions import Fraction
from itertools import product


def main() -> None:
    ratio = Fraction(121, 120) ** 3
    assert ratio < Fraction(9, 8) and ratio < Fraction(135, 128)
    assert [(3*m-16)//2 for m in (7, 8, 9)] == [2, 4, 5]
    cases = 0
    for delta, e, r in product((-1, 1), range(9), range(9)):
        if (e-delta) % 3 or (r-delta) % 3:
            continue
        numerator = r*(8+7*delta*e) + 15*e + 24*delta
        assert (numerator-(e-delta)) % 9 == 0
        mo = r + e + delta
        pair_product = -delta*r-1
        triple_product = mo+2*delta
        assert pair_product % 3 and triple_product % 3 and e % 3
        assert (8*triple_product-7*e*pair_product-numerator) % 9 == 0
        cases += 1
    assert [a for a in range(6) if pow(2, a, 9) == 1] == [0]
    assert [a for a in range(6) if pow(2, a, 9) == 8] == [3]
    print(json.dumps({
        "status": "PASS",
        "modulo9_cases_exhausted": cases,
        "endpoint_ratio": str(ratio),
        "additional_vertex_bounds_for_m7_m8_m9": [2, 4, 5],
        "scope": "necessary structural conditions only; no full eight-pair solution",
    }, indent=2))


if __name__ == "__main__":
    main()
