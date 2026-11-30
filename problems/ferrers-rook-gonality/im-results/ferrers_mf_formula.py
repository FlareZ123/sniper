#!/usr/bin/env python3
"""Multiplicity-free gonality of a Ferrers rook graph.

Usage:
    python ferrers_mf_formula.py 6 2 2 2 1 1
    python ferrers_mf_formula.py 6,2,2,2,1,1

Rows must be positive integers in nonincreasing order. Coordinates are
one-based [column, row]. The returned divisor is zero on zero_set and one
on every other cell. C0 and eligible_arm_terms are null in the complete-
graph cases where the two-dimensional formula does not apply.

The output also certifies an interval for ordinary gonality. For N>=2,
the returned binary divisor has degree at most twice ordinary gonality
minus one; this factor two is asymptotically sharp. The lower endpoint
uses clique bounds and the published prefix theorem.

The numerical formula uses O(b) arithmetic operations for b input rows.
Listing the C zero coordinates takes O(b+C) time and O(C) additional space;
this output cost is unavoidable when coordinates are requested explicitly.
Only the Python standard library is required.
"""

import argparse
import json
import sys
from typing import Any, Iterable


def multiplicity_free_gonality(row_lengths: Iterable[int]) -> dict[str, Any]:
    """Return the exact formula and an optimal binary divisor."""
    rows = list(row_lengths)
    if not rows:
        raise ValueError("At least one row is required.")
    if any(type(width) is not int or width <= 0 for width in rows):
        raise ValueError("Every row length must be a positive integer.")
    if any(left < right for left, right in zip(rows, rows[1:])):
        raise ValueError("Row lengths must be in nonincreasing order.")

    a, b, N = rows[0], len(rows), sum(rows)
    # In row i, the largest prefix-column bound occurs at x=lambda_i.
    # Its value is (i-1)*lambda_i + sum_{j>i}lambda_j.
    prefix = 0
    ordinary_lower = max(1, a - 1, b - 1)
    lower_witness = None
    for i, width in enumerate(rows, start=1):
        prefix += width
        row_bound = prefix - i
        column_bound = (i - 1) * width + N - prefix
        candidate = min(row_bound, column_bound)
        if candidate > ordinary_lower:
            ordinary_lower = candidate
            lower_witness = [width, i]
    if a == 1 or b == 1:
        singleton = N == 1
        return {
            "rows": rows,
            "case": (
                "single_vertex" if singleton
                else "single_row" if b == 1
                else "single_column"
            ),
            "N": N,
            "C0": None,
            "eligible_arm_terms": None,
            "C": 0 if singleton else 1,
            "mfgon": 1 if singleton else N - 1,
            "ordinary_gonality_interval": [ordinary_lower, ordinary_lower],
            "ordinary_gonality_is_exact": True,
            "ordinary_lower_bound_prefix_cell": lower_witness,
            "optimal_divisor": {
                "construction": (
                    "one_chip_on_the_single_vertex" if singleton
                    else "complete_graph_vertex_complement"
                ),
                "omitted_row": None,
                "omitted_column": None,
                "zero_set": [] if singleton else [[1, 1]],
            },
        }

    # The first C0 candidate uses column 2 and an empty row.
    mu2 = sum(width >= 2 for width in rows)
    C0 = mu2
    omitted_row, omitted_column = b + 1, 2
    previous_width = None
    strictly_longer = 0
    for y, width in enumerate(rows, start=1):
        if width != previous_width:
            strictly_longer = y - 1
            previous_width = width
        if y >= 2:
            # mu_(lambda_y+1) equals the number of strictly longer rows.
            candidate = width + strictly_longer
            if candidate > C0:
                C0 = candidate
                omitted_row, omitted_column = y, width + 1

    l = rows[1]
    mu_l = sum(width >= l for width in rows)
    row_term = a if mu_l >= a - l + 1 else None
    column_term = b if rows[mu2 - 1] >= b - mu2 + 1 else None
    C = C0
    construction = "missing_row_column_complement"
    # Resolve ties deterministically in favor of the first C0 witness.
    if row_term is not None and row_term > C:
        C = row_term
        construction = "eligible_first_row_complement"
        omitted_row, omitted_column = 1, None
    if column_term is not None and column_term > C:
        C = column_term
        construction = "eligible_first_column_complement"
        omitted_row, omitted_column = None, 1

    # Invert the sharp envelope mfgon <= max(gon, 2*gon-3).
    binary_degree = N - C
    envelope_lower = (
        binary_degree if binary_degree <= 2 else (binary_degree + 4) // 2
    )
    prefix_lower = ordinary_lower
    ordinary_lower = max(ordinary_lower, envelope_lower)

    # List coordinates in row-major order without scanning all N cells.
    zero_set = []
    for y, width in enumerate(rows, start=1):
        if y == omitted_row:
            zero_set.extend([x, y] for x in range(1, width + 1))
        elif omitted_column is not None and omitted_column <= width:
            zero_set.append([omitted_column, y])

    return {
        "rows": rows,
        "case": "general",
        "N": N,
        "C0": C0,
        "eligible_arm_terms": {
            "first_row": row_term,
            "first_column": column_term,
        },
        "C": C,
        "mfgon": N - C,
        "ordinary_gonality_interval": [ordinary_lower, N - C],
        "ordinary_gonality_is_exact": ordinary_lower == N - C,
        "ordinary_lower_bound_prefix_cell": lower_witness,
        "ordinary_lower_bound_components": {
            "clique_and_prefix": prefix_lower,
            "exact_extremal_comparison": envelope_lower,
        },
        "optimal_divisor": {
            "construction": construction,
            "omitted_row": omitted_row,
            "omitted_column": omitted_column,
            "zero_set": zero_set,
        },
    }


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    parser.add_argument(
        "rows", nargs="+",
        help="positive nonincreasing row lengths, separated by spaces or commas",
    )
    args = parser.parse_args()
    try:
        rows = [int(piece) for token in args.rows for piece in token.split(",")]
    except ValueError:
        parser.error("Row lengths must be integers separated by spaces or commas.")
    try:
        result = multiplicity_free_gonality(rows)
    except ValueError as error:
        parser.error(str(error))
    json.dump(result, sys.stdout, indent=2)
    sys.stdout.write("\n")


if __name__ == "__main__":
    main()
