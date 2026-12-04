"""Exact positive-pivot certificate for the weight-seven improvement."""
from fractions import Fraction
from math import prod

WORD = [3,5,5,5,7,4,7,4,7,4,7,4,7,4,6,7,4,7,4,7,4,5,7,5,5,5,6,7,4,5,6,4,7,6,5,5,7,4,7,4,7,4,7,4,7,4,6,5,3]
assert len(WORD) == 49 and sum(WORD) == 263
pivots = [Fraction(WORD[0])]
for d in WORD[1:]:
    assert pivots[-1] > 0
    pivots.append(d - 7 / pivots[-1])
assert all(x > 0 for x in pivots[:-1]) and pivots[-1] == 0
assert prod(pivots[:-1]) == 7**24
cycle = WORD[1:-1] + [WORD[0]+WORD[-1]]
x = pivots[0]
for d in cycle:
    x = d - 7/x
    assert x > 0
assert x == pivots[0]
assert len(cycle) == 48 and Fraction(sum(cycle), len(cycle)) == Fraction(263,48) < Fraction(11,2)
print("PASS: positive rational 48-cycle; singular path order 49; trace 263; mean 263/48")
