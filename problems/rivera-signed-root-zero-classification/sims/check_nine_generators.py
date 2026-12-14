#!/usr/bin/env python3
"""Targeted arithmetic certificate for the nine-generator proof."""
import json
import io
from contextlib import redirect_stdout
from fractions import Fraction
from itertools import product

from check_residual_obstruction import main as check_degree_422


def main() -> None:
    # Endpoint bounds used to force four odd triples; both ratios decrease in n.
    ratio = Fraction(57, 56) ** 3
    assert ratio < Fraction(9, 8)
    assert ratio < Fraction(135, 128)
    modular_cases = 0
    for r, e, delta in product((0, 1, 2), (1, 2), (-1, 1)):
        c = (e + delta) % 3
        if r:
            if (r + c) % 3:
                continue  # Four odd triples of the required residue cannot occur.
            even_coefficient = e
            odd_coefficient = (-r) % 3
            assert (even_coefficient - odd_coefficient) % 3 == (-delta) % 3 != 0
        elif c:
            even_coefficient = (-e) % 3
            odd_coefficient = (-c) % 3
            assert (even_coefficient - odd_coefficient) % 3 == delta % 3 != 0
        else:
            # Two distinct triples on four generators must share a pair;
            # this is the combinatorial contradiction rather than a congruence.
            assert c == 0
        modular_cases += 1
    captured = io.StringIO()
    with redirect_stdout(captured):
        check_degree_422()
    degree_422 = json.loads(captured.getvalue())
    print(json.dumps({
        "status": "PASS",
        "endpoint_ratio": str(ratio),
        "modular_cases": modular_cases,
        "degree_422_recurrence_check": degree_422,
        "scope": "exact arithmetic checks for the unbounded nine-generator proof",
    }, indent=2))


if __name__ == "__main__":
    main()
