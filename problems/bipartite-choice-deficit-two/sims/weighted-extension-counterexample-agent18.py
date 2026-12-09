from fractions import Fraction
from itertools import combinations

X = frozenset("pqrt")
D = frozenset("abc")
mixed = set(map(frozenset, ("bpq", "apr", "cqr", "cpt", "aqt", "brt")))
pure = set(map(frozenset, combinations(X, 3)))
F = mixed | pure

def minimal(family):
    U = sorted(X | D)
    def hits(T):
        return all(T & A for A in family)
    out = set()
    for k in range(len(U) + 1):
        for v in combinations(U, k):
            T = frozenset(v)
            if hits(T) and all(not hits(T - {c}) for c in T):
                out.add(T)
    return out

def weight(sets):
    return sum((Fraction(1, 3) ** len(T) for T in sets), Fraction(0))

old, new = minimal(F), minimal(F | {D})
assert len(F) == 10 and all(len(A) == 3 for A in F | {D})
assert old == F and new == mixed
assert weight(old) == Fraction(10, 27)
assert weight(new) == Fraction(6, 27)
assert weight(new) / weight(old) == Fraction(3, 5)
print("PASS: 128 subsets; W_old=10/27; W_new=6/27; ratio=3/5")
