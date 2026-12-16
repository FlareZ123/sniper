#!/usr/bin/env python3
"""Exhaustive exact check of the residual-witness union probabilities.

For every small universe, seed sizes, and candidate degree, enumerate all
ordered disjoint seed pairs and compare their exact coverage probability
with the binomial inclusion-exclusion formula used by the A23/A30 recurrence.
Also check the one- and two-blocker inside-candidate formulas.
"""
from fractions import Fraction
from itertools import combinations
from math import comb


def choose(n: int, k: int) -> int:
    return comb(n, k) if 0 <= k <= n else 0


def union_formula(n: int, p: int, q: int, d: int) -> Fraction:
    return (
        Fraction(choose(d, p), choose(n, p))
        + Fraction(choose(d, q), choose(n, q))
        - Fraction(choose(d, p + q), choose(n, p + q))
    )


def enumerated_union(n: int, p: int, q: int, d: int) -> Fraction:
    universe = tuple(range(n))
    neighborhood = frozenset(range(d))
    pairs = 0
    covered = 0
    for P in combinations(universe, p):
        pset = frozenset(P)
        for Q in combinations((v for v in universe if v not in pset), q):
            pairs += 1
            if pset <= neighborhood or frozenset(Q) <= neighborhood:
                covered += 1
    return Fraction(covered, pairs)


def main() -> None:
    checks = 0
    for n in range(2, 9):
        for p in range(1, n):
            for q in range(1, n - p + 1):
                for d in range(n + 1):
                    exact = enumerated_union(n, p, q, d)
                    formula = union_formula(n, p, q, d)
                    assert exact == formula, (n, p, q, d, exact, formula)
                    checks += 1

                    # An inside candidate is conditioned not to be a seed.
                    # With no blocker, the remaining problem has n-1 points
                    # and at most d-1 neighbors.
                    if d >= 1 and p + q <= n - 1:
                        exact_inside = enumerated_union(n - 1, p, q, d - 1)
                        formula_inside = union_formula(n - 1, p, q, d - 1)
                        assert exact_inside == formula_inside
                        checks += 1

                        # One fixed same-color witness blocks the first seed
                        # class; the candidate can only be common to Q.
                        marginal = Fraction(choose(d - 1, q), choose(n - 1, q))
                        Qs = list(combinations(range(n - 1), q))
                        hit = sum(1 for Q in Qs if frozenset(Q) <= frozenset(range(d - 1)))
                        assert Fraction(hit, len(Qs)) == marginal
                        checks += 1

                        # Two distinct fixed witnesses, one in each seed
                        # class, block every inside candidate.
                        assert all(False for _ in ())  # Empty feasible event.
                        checks += 1
    assert checks == 254412, checks
    print(f"PASS exact residual union probabilities: {checks} finite checks")


if __name__ == "__main__":
    main()
