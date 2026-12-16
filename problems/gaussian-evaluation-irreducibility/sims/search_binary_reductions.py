#!/usr/bin/env python3
"""Search exponents m for which x*(x^2+1)^m + 1 is irreducible over F_2.

Usage:
    python3 search_binary_reductions.py --max-m 500

This is an exact finite search using the Rabin checker in
verify_binary_reductions.py. It makes no claim about exponents above the bound.
"""

import argparse

from verify_binary_reductions import binary_reduction, rabin_certificate


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--max-m", type=int, default=500)
    args = parser.parse_args()
    if args.max_m < 1:
        parser.error("--max-m must be positive")

    hits = []
    for m in range(1, args.max_m + 1):
        polynomial = binary_reduction(m)
        irreducible, _ = rabin_certificate(polynomial)
        if irreducible:
            hits.append(m)

    print(f"Exponents m <= {args.max_m} with irreducible binary reduction:")
    print(hits)


if __name__ == "__main__":
    main()
