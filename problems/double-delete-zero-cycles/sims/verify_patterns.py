"""Independent exact closure, primitivity, and denominator check."""
from collections import Counter
from fractions import Fraction
words="""1 118279569892473 139784946236559 142857 167
167919799498746867 16796671866874674986999479979199 179 179487 18699 187 199
2 3 334 33437337493499739989599583983359 335839598997493734 337 349 34959
358 358974 359 37398 374 397 398 4 467 479 47967 487 497 499 5 589 599
6 668 679 698 7 799 8 899 9""".split()
def rotations(w):
    return {w[i:]+w[:i] for i in range(len(w))}
def canonical(w):
    return min(rotations(w))
def step(w):
    q=len(w)
    m=10**q-1
    return str(2*int(w)%m or m).zfill(q)
assert len(words)==len(set(words))==46
for w in words:
    assert "0" not in w and canonical(w)==w
    assert len(rotations(w))==len(w)
    assert canonical(step(w)) in words
counts=Counter(map(len,words))
assert counts=={1:9,3:24,5:4,6:3,15:2,18:2,32:2}
assert sum(map(len,words))==249
den={Fraction(int(w),10**len(w)-1).denominator for w in words}
assert den=={1,3,7,9,39,93,123,399,999,1923}
print("PASS",len(words),dict(sorted(counts.items())),sorted(den))
