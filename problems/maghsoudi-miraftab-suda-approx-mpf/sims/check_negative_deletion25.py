#!/usr/bin/env python3
"""Exact finite checks of the sharp negative rank-one deletion family.

For each 1 <= h <= --max-h, construct literal symmetric Boolean factors on
Z/(4h+1), check their ordinary integer matrix product, and independently
multiply both factors after every possible vertex deletion. The manuscript
contains the all-h proof. This finite script does not prove a universal
classification or claim that a bounded search is exhaustive over all graphs.

Standard library only. Default invocation:
    python3 check_negative_deletion25.py --max-h 8
"""

from __future__ import annotations

import argparse
import json


def product(left: list[list[int]], right: list[list[int]]) -> list[list[int]]:
    """Ordinary integer product; sparse left rows only accelerate zero terms."""
    order = len(left)
    assert len(right) == order
    assert all(len(row) == order for row in left + right)
    neighbors = [[k for k, value in enumerate(row) if value] for row in left]
    return [
        [sum(left[i][k] * right[k][j] for k in neighbors[i]) for j in range(order)]
        for i in range(order)
    ]


def assert_simple(matrix: list[list[int]]) -> None:
    order = len(matrix)
    for i in range(order):
        assert matrix[i][i] == 0
        for j in range(order):
            assert matrix[i][j] in (0, 1)
            assert matrix[i][j] == matrix[j][i]


def check_member(h: int) -> dict[str, int]:
    assert h >= 1
    full_order = 4 * h + 1
    first_differences = {1, full_order - 1}
    second_differences = {4 * i + offset for i in range(h) for offset in (2, 3)}
    assert len(first_differences) == 2
    assert len(second_differences) == 2 * h
    assert 0 not in first_differences | second_differences
    assert {(-d) % full_order for d in first_differences} == first_differences
    assert {(-d) % full_order for d in second_differences} == second_differences

    # Check the elementary unique-sum certificate independently of matrices.
    convolution = [0] * full_order
    for a in first_differences:
        for b in second_differences:
            convolution[(a + b) % full_order] += 1
    assert convolution == [0] + [1] * (full_order - 1)

    first = [
        [int((j - i) % full_order in first_differences) for j in range(full_order)]
        for i in range(full_order)
    ]
    second = [
        [int((j - i) % full_order in second_differences) for j in range(full_order)]
        for i in range(full_order)
    ]
    assert_simple(first)
    assert_simple(second)
    assert all(sum(row) == 2 for row in first)
    assert all(sum(row) == 2 * h for row in second)
    exact = product(first, second)
    assert exact == [[int(i != j) for j in range(full_order)] for i in range(full_order)]

    errors_total = 0
    for deleted in range(full_order):
        vertices = [v for v in range(full_order) if v != deleted]
        order = len(vertices)
        left = [[first[i][j] for j in vertices] for i in vertices]
        right = [[second[i][j] for j in vertices] for i in vertices]
        assert_simple(left)
        assert_simple(right)
        obtained = product(left, right)
        row_vector = [first[i][deleted] for i in vertices]
        column_vector = [second[deleted][j] for j in vertices]
        assert sum(row_vector) == 2
        assert sum(column_vector) == 2 * h
        assert all(a * b == 0 for a, b in zip(row_vector, column_vector))

        # A nonzero outer product is an explicit real/rational rank-one witness.
        error = [[obtained[i][j] - int(i != j) for j in range(order)] for i in range(order)]
        assert error == [
            [-row_vector[i] * column_vector[j] for j in range(order)]
            for i in range(order)
        ]
        assert all(value in (-1, 0) for row in error for value in row)
        error_count = sum(value != 0 for row in error for value in row)
        assert error_count == order == 4 * h
        errors_total += error_count

        # Check the equality extension equations from the restricted factors.
        assert [sum(left[i][j] * column_vector[j] for j in range(order)) for i in range(order)] == [1] * order
        assert [sum(right[i][j] * row_vector[j] for j in range(order)) for i in range(order)] == [1] * order

    return {
        "h": h,
        "full_order": full_order,
        "restricted_order": 4 * h,
        "first_degree": 2,
        "second_degree": 2 * h,
        "checked_deletions": full_order,
        "errors_each_deletion": 4 * h,
        "errors_counted_across_deletions": errors_total,
    }


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--max-h", type=int, default=8)
    args = parser.parse_args()
    if args.max_h < 1:
        parser.error("--max-h must be positive")
    rows = [check_member(h) for h in range(1, args.max_h + 1)]
    print(json.dumps({
        "status": "PASS",
        "arithmetic": "exact Python integers; literal ordinary matrix products",
        "scope": "finite verification of the displayed family, not a proof over all h or all factor pairs",
        "members": rows,
        "total_checked_deletions": sum(row["checked_deletions"] for row in rows),
    }, indent=2))


if __name__ == "__main__":
    main()
