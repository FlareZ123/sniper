"""Exact finite checks for the handwritten 20x12 lower witness."""
from itertools import combinations
from math import comb
from fractions import Fraction
rows = [sum(1 << i for i in t) for t in combinations(range(6), 3)]
M = [x | ((63 ^ x) << 6) for x in rows]
assert len(M) == 20 and all(x.bit_count() == 6 for x in M)
assert all(sum(x >> j & 1 for x in M) == 10 for j in range(12))
A = [[Fraction(x >> j & 1) for j in range(6)] for x in M]
rank = 0
for j in range(6):
    i = next(i for i in range(rank, len(A)) if A[i][j])
    A[rank], A[i] = A[i], A[rank]
    f = A[rank][j]
    A[rank] = [v / f for v in A[rank]]
    for i in range(rank+1, len(A)):
        c = A[i][j]
        A[i] = [v-c*w for v,w in zip(A[i],A[rank])]
    rank += 1
assert rank == 6
sizes = [0]*13
maximum = []
for C in range(1,1<<12):
    R = sum((x & C) == C for x in M)
    w = C.bit_count()
    sizes[w] = max(sizes[w],R*w)
    assert R*w <= 12
    if R*w == 12:
        pos,neg=C&63,C>>6
        assert pos.bit_count()==neg.bit_count()==1 and not pos&neg
        assert R==6
        maximum.append(C)
assert sizes[1:7] == [10,12,9,8,5,6]
assert sizes[7:] == [0]*6
assert len(maximum)==30
# Maximum-area rectangles with repeated positive or negative literal overlap.
for C,D in combinations(maximum,2):
    if (C&63)==(D&63) or (C>>6)==(D>>6):
        assert any((x & (C|D))==(C|D) for x in M)
assert 6*12 + 4*10 < 120
assert 4*12 + 7*10 < 120
assert 5*12 + 6*10 == 120
assert 6*12 + 5*9 < 120
print("PASS rank-six 20x12 lower witness: exact area and overlap checks")
