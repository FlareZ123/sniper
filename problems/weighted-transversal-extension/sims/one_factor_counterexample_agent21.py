#!/usr/bin/env python3
"""Exact certificate for the seven-color weighted-transversal counterexample."""
from fractions import Fraction
from itertools import combinations

D = frozenset(range(3))
X = frozenset(range(3, 7))
MATCHINGS = (
    ((3, 6), (4, 5)),
    ((3, 5), (4, 6)),
    ((3, 4), (5, 6)),
)
A = tuple(frozenset(t) for t in combinations(sorted(X), 3)) + tuple(
    frozenset((v, *pair)) for v, pairs in enumerate(MATCHINGS) for pair in pairs
)
U = sorted(D | X)

def minimal_transversals(edges):
    result = set()
    for k in range(len(U) + 1):
        for tup in combinations(U, k):
            T = frozenset(tup)
            if all(T & E for E in edges) and all(
                any(not ((T - {x}) & E) for E in edges) for x in T
            ):
                result.add(T)
    return result

def weight(Ts):
    return sum((Fraction(1, 3 ** len(T)) for T in Ts), Fraction(0))

old = minimal_transversals(A)
new = minimal_transversals(A + (D,))
assert old == set(A)
assert new == {E for E in A if E & D}
assert len(old) == 10 and len(new) == 6
W, Wp = weight(old), weight(new)
assert W == Fraction(10, 27) and Wp == Fraction(2, 9)
assert Wp / W == Fraction(3, 5)
assert sum((Fraction(1, k) for k in [1, 1, 2, 6]), Fraction(0)) > Fraction(5, 2)
print(f'PASS: all {2**len(U)} subsets checked for each family; W={W}, Wplus={Wp}, ratio={Wp/W}')
