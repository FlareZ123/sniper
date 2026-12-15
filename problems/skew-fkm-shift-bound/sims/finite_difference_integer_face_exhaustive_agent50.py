#!/usr/bin/env python3
"""Exhaustive small-degree replay of integer endpoint-face decompositions.

Unlike the seeded weighted-mixture regression, this enumerates every admissible
word for every family of up to three endpoint faces in degrees <= 5.  Each
word is decomposed into its first Pareto clause and reconstructed exactly.
"""
from itertools import combinations, product
from pathlib import Path
import importlib.util

BASE = Path(__file__).with_name("finite_difference_integer_face_reduction_agent50.py")
SPEC = importlib.util.spec_from_file_location("integer_face_reduction", BASE)
REDUCTION = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(REDUCTION)


def main():
    checked = 0
    families = 0
    for n in range(1, 6):
        face_types = [
            (a, b)
            for a in range(1, n + 2)
            for b in range(1, n + 2)
            if a + b > n
        ]
        for size in range(1, min(3, len(face_types)) + 1):
            for faces in combinations(face_types, size):
                families += 1
                for cap in (1, 2):
                    for shifts in product(range(cap + 1), repeat=n):
                        if not REDUCTION.word_satisfies(n, cap, faces, shifts):
                            continue
                        REDUCTION.check(n, cap, faces, [(shifts, 1)])
                        checked += 1
    print(
        "integer endpoint-face exhaustive replay: PASS "
        f"({checked} words across {families} face families, degrees 1..5)"
    )


if __name__ == "__main__":
    main()
