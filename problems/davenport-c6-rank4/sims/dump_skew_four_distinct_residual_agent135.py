#!/usr/bin/env python3
"""Serialize the exact residual Laurent system after monomial elimination."""
from pathlib import Path
import json
import sys
import symbolic_skew_four_distinct_agent135 as source


def poly_terms(poly):
    return [
        [mon[0], mon[1], mon[2], coeff.numerator, coeff.denominator]
        for mon, coeff in sorted(poly.items())
    ]


def main():
    profiles = source.profiles_from_data()
    matrix, cols = source.build(profiles)
    pivots, rows, residual, bad, matrix = source.eliminate(matrix, len(cols))
    assert (len(pivots), len(rows), len(residual)) == (56, 30, 4)
    n = len(cols)
    output = {
        "description": "Exact residual system over Q[x^±1,y^±1,z^±1] after single-monomial pivots.",
        "profile_hash_fnv1a": source.PROFILE_HASH,
        "profile_count": len(profiles),
        "original_columns": len(cols),
        "monomial_pivot_count": len(pivots),
        "pivot_columns": pivots,
        "residual_rows": rows,
        "residual_columns": residual,
        "pivot_scalar_bad_primes": sorted(bad),
        "column_keys": [list(k) for k in cols],
        "matrix": [
            {
                "row": i,
                "coefficients": [
                    {"column": j, "terms": poly_terms(matrix[i][j])}
                    for j in residual
                ],
                "rhs": poly_terms(matrix[i][n]),
            }
            for i in rows
        ],
    }
    out = Path(sys.argv[1]) if len(sys.argv) > 1 else (
        Path(__file__).resolve().parent.parent / "im-results"
        / "skew-four-distinct-residual-laurent-agent135.json"
    )
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text(json.dumps(output, indent=2) + "\n")
    print(f"wrote {out} ({out.stat().st_size} bytes); pivot-scalar bad primes={sorted(bad)}")


if __name__ == "__main__":
    main()
