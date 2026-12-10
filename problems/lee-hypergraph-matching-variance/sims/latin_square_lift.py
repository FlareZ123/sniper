#!/usr/bin/env python3
"""Exact matching statistics for Latin-square 3-graphs.

A Latin square L of order q defines a 3-partite, q-regular, linear
3-uniform hypergraph with vertices (row,i), (column,j), (symbol,L[i][j])
and one edge per cell. Its matchings are exactly partial transversals.

The direct-product lift below takes a base Latin square A of order q0 and
the cyclic square of order t. It produces a Latin square of order q0*t.
This is a tractable special case of the Latin-square lift family described
in ../workplace/agent56_latin_square_lift.md.

The dynamic program is exact. Its state is the pair of used-column and
used-symbol masks after processing a prefix of rows. Runtime is exponential
in q; pointwise probabilities require 3q separate runs.
"""

from __future__ import annotations

import argparse
import json
from collections import defaultdict
from fractions import Fraction
from pathlib import Path
from typing import Optional


def validate_latin_square(square: list[list[int]]) -> None:
    q = len(square)
    target = set(range(q))
    if q == 0 or any(len(row) != q for row in square):
        raise ValueError("Latin square must be a nonempty q by q array")
    if any(set(row) != target for row in square):
        raise ValueError("each row must be a permutation of 0,...,q-1")
    if any({square[i][j] for i in range(q)} != target for j in range(q)):
        raise ValueError("each column must be a permutation of 0,...,q-1")


def cyclic_latin_square(q: int) -> list[list[int]]:
    if q < 1:
        raise ValueError("order must be positive")
    return [[(i + j) % q for j in range(q)] for i in range(q)]


def direct_product_lift(
    base: list[list[int]], t: int
) -> list[list[int]]:
    """Direct product with the cyclic Latin square of order t."""
    validate_latin_square(base)
    if t < 1:
        raise ValueError("lift parameter must be positive")
    q0 = len(base)
    return [
        [
            base[i][j] * t + ((a + b) % t)
            for j in range(q0)
            for b in range(t)
        ]
        for i in range(q0)
        for a in range(t)
    ]


def matching_size_counts(
    square: list[list[int]],
    skip_row: Optional[int] = None,
    skip_column: Optional[int] = None,
    skip_symbol: Optional[int] = None,
) -> list[int]:
    """Return exact counts of partial transversals by cardinality."""
    validate_latin_square(square)
    q = len(square)
    dp: dict[tuple[int, int], int] = {(0, 0): 1}

    for i in range(q):
        if i == skip_row:
            continue
        next_dp: defaultdict[tuple[int, int], int] = defaultdict(int)
        for (used_columns, used_symbols), count in dp.items():
            # Leave this row unused.
            next_dp[(used_columns, used_symbols)] += count
            for j in range(q):
                if j == skip_column or (used_columns >> j) & 1:
                    continue
                symbol = square[i][j]
                if symbol == skip_symbol or (used_symbols >> symbol) & 1:
                    continue
                state = (
                    used_columns | (1 << j),
                    used_symbols | (1 << symbol),
                )
                next_dp[state] += count
        dp = next_dp

    counts = [0] * (q + 1)
    for (used_columns, _), count in dp.items():
        counts[used_columns.bit_count()] += count
    return counts


def partition_function(counts: list[int]) -> int:
    return sum(counts)


def moments(counts: list[int]) -> tuple[Fraction, Fraction]:
    """Mean and variance of matching size at activity lambda=1."""
    z = partition_function(counts)
    if z == 0:
        raise ValueError("empty state space")
    first = sum(size * count for size, count in enumerate(counts))
    second = sum(size * size * count for size, count in enumerate(counts))
    mean = Fraction(first, z)
    variance = Fraction(second, z) - mean * mean
    return mean, variance


def vacancy_probabilities(square: list[list[int]]) -> dict[str, list[Fraction]]:
    """Exact probability that each row, column, or symbol is unused."""
    q = len(square)
    total = partition_function(matching_size_counts(square))
    rows = [
        Fraction(
            partition_function(matching_size_counts(square, skip_row=i)),
            total,
        )
        for i in range(q)
    ]
    columns = [
        Fraction(
            partition_function(matching_size_counts(square, skip_column=j)),
            total,
        )
        for j in range(q)
    ]
    symbols = [
        Fraction(
            partition_function(matching_size_counts(square, skip_symbol=s)),
            total,
        )
        for s in range(q)
    ]
    return {"rows": rows, "columns": columns, "symbols": symbols}


def analyze(square: list[list[int]], pointwise: bool = True) -> dict:
    q = len(square)
    counts = matching_size_counts(square)
    mean_size, variance_size = moments(counts)
    mean_vacancies = 3 * (q - mean_size)
    variance_vacancies = 9 * variance_size
    predicted_mean = 3 * Fraction(q, 1) ** Fraction(2, 3)
    predicted_variance = predicted_mean

    result = {
        "order": q,
        "number_of_matchings": str(partition_function(counts)),
        "matching_size_counts": [str(x) for x in counts],
        "mean_vacancies_exact": str(mean_vacancies),
        "variance_vacancies_exact": str(variance_vacancies),
        "mean_vacancies_float": float(mean_vacancies),
        "variance_vacancies_float": float(variance_vacancies),
        "predicted_mean_and_variance_float": float(predicted_mean),
        "variance_ratio_to_prediction": float(
            variance_vacancies / predicted_variance
        ),
    }
    if pointwise:
        probs = vacancy_probabilities(square)
        result["vacancy_probabilities"] = {
            part: [str(x) for x in values] for part, values in probs.items()
        }
        all_probs = [x for values in probs.values() for x in values]
        result["pointwise_probability_range"] = [
            str(min(all_probs)),
            str(max(all_probs)),
        ]
    return result


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--base-order", type=int, default=3)
    parser.add_argument("--lift", type=int, default=1)
    parser.add_argument("--base-json", type=Path)
    parser.add_argument("--no-pointwise", action="store_true")
    args = parser.parse_args()

    if args.base_json:
        base = json.loads(args.base_json.read_text())
        validate_latin_square(base)
    else:
        base = cyclic_latin_square(args.base_order)

    lifted = direct_product_lift(base, args.lift)
    print(
        json.dumps(
            analyze(lifted, pointwise=not args.no_pointwise),
            indent=2,
        )
    )


if __name__ == "__main__":
    main()
