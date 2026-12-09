"""Exact checks for the unit-free Kneser cyclic diameter lemma.

This supports the elementary lemma; it does not test the asymptotic theorem.
"""
from itertools import combinations
from math import gcd


def main():
    count = 0
    without_unit = 0
    for n in range(2, 19):
        for m in range(1, min(4, n - 1) + 1):
            for xs in combinations(range(1, n), m):
                if gcd(n, *xs) != 1:
                    continue
                residues = (0,) + xs
                E = max(gcd(n, y - x) for x, y in combinations(residues, 2))
                bound = max((n - 2 + m) // m, E - 1)
                reached = {0}
                for _ in range(bound):
                    reached = {(a + s) % n for a in residues for s in reached}
                assert len(reached) == n, (n, residues, E, bound)
                count += 1
                without_unit += all(gcd(n, x) > 1 for x in xs)
    assert (count, without_unit) == (12168, 530)
    print("PASS unit-free E-1 diameter bound:", count, "generating sets;")
    print(without_unit, "sets contain no unit; n<=18 and m<=4")


if __name__ == "__main__":
    main()
