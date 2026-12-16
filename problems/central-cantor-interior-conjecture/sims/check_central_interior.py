"""Exact finite witness for Nowakowski Conjecture 4.2 counterexamples."""
from fractions import Fraction
w = [325, 159, 77, 37, 19, 10, 4]
W = sum(w)
gaps = [v - sum(w[i+1:]) for i, v in enumerate(w)]
S = {0}
for a in w:
    S = {s + e*a for s in S for e in (-1, 0, 1)}
assert W == 631 and gaps == [19,12,7,4,5,6,4]
assert len(S) == 1131
assert set(range(4, 322)) <= S
assert min(abs(s) for s in S if s) == 4
assert min(S) == -W and max(S) == W and 0 in S
lo, hi = Fraction(1,318), Fraction(2,633)
assert lo < Fraction(1,317) < hi
for q in (lo, Fraction(1,317), (lo+hi)/2):
    R = W*q/(1-q)
    assert 0 < R < 2 and 317*q >= 1-q
    assert min(gaps) > R
    assert 4-R > R
print("W", W, "gaps", gaps, "digits", len(S), "run", (4,321), "q", lo, hi)
