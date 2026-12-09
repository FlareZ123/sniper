"""Exact finite formulation checks of the Kneser residue diameter lemma."""
from itertools import combinations
from math import gcd


def diameter(n, residues):
    reached = {0}
    for r in range(n):
        if len(reached) == n:
            return r
        reached = {(x + a) % n for x in reached for a in residues}
    raise AssertionError((n, residues))


def main():
    total = 0
    for n in range(2, 19):
        # Scale the guaranteed unit to 1; gcds and diameter are preserved.
        for m in range(1, min(4, n - 1) + 1):
            for rest in combinations(range(2, n), m - 1):
                residues = (0, 1) + rest
                E = max(gcd(n, y - x) for x, y in combinations(residues, 2))
                bound = max((n - 1 + m - 1) // m, E)
                actual = diameter(n, residues)
                assert actual <= bound, (n, residues, E, bound, actual)
                total += 1
    print("PASS", total, "exact cyclic generating sets; n<=18, m<=4")


if __name__ == "__main__":
    main()
