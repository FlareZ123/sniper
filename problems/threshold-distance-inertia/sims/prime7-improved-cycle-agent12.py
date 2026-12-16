"""Exact rational LDL and periodic-return certificates, weight seven."""
from fractions import Fraction
from math import prod

WORDS = [
    ([3,5,5,5,7,4,7,4,7,4,7,4,7,4,6,7,4,7,4,7,4,5,7,5,5,5,6,7,4,5,6,4,7,6,5,5,7,4,7,4,7,4,7,4,7,4,6,5,3], 48, 263, 24),
    ([2,6,5,7,5,5,5,5,6,7,4,5,5,7,4,7,5,5,7,4,7,4,7,4,7,5,4,7,5,5,5,7,5,5,5,3], 35, 191, 17),
    ([3,5,5,5,6,5,5,6,7,5,4,7,4,7,4,7,4,6,7,4,6,6,4,7,4,7,4,7,5,5,6,5,5,5,5,7,5,5,5,5,7,4,7,4,7,4,7,4,7,4,7,4,7,6,5,4,6,7,4,6,5,5,5,7,5,5,3], 66, 360, 32),
]
best = Fraction(11, 2)
for word, q, total, k in WORDS:
    assert len(word) == q + 1 and sum(word) == total
    pivots = [Fraction(word[0])]
    for d in word[1:]:
        assert pivots[-1] > 0
        pivots.append(d - 7 / pivots[-1])
    assert all(x > 0 for x in pivots[:-1]) and pivots[-1] == 0
    assert prod(pivots[:-1]) == 7**k
    cycle = word[1:-1] + [word[0] + word[-1]]
    x = pivots[0]
    for d in cycle:
        x = d - 7/x
        assert x > 0
    assert x == pivots[0]
    assert len(cycle) == q and sum(cycle) == total
    mean = Fraction(total, q)
    assert mean < best
    best = mean
    print(f"PASS: period {q}, trace {total}, product 7^{k}, mean {mean}")
assert best == Fraction(60, 11)
