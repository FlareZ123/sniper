#!/usr/bin/env python3
"""Independent finite seed and integer gates for A144's weighted MSTD review.
The infinite matching/entropy arguments are proved in the signed manuscript,
not inferred from these finite checks.
"""
from fractions import Fraction

P = {0, 1, 2, 5}
Q = set(range(8)) - P
for residues in (P, Q):
    assert {(a+b)%8 for a in residues for b in residues} == set(range(8))
L = {i for i in range(40) if (0x6e004325ec >> i)&1} | {i for i in range(40,87) if i%8 in P}
R = {i for i in range(40) if (0xb2801211da >> i)&1} | {i for i in range(40,87) if i%8 in P}
expected = [
    ([0,1,2,3,31], [0,1,3,17,22,30,31,33], [0,1,2,31,32]),
    ([3,6,7,17], [1,3,6,8], [7,8]),
]
for group, (left,right) in enumerate(((L,R),(set(range(87))-L,set(range(87))-R))):
    pairs = ((left,left),(right,right),(left,right))
    holes = [set(range(87))-{a+b for a in x for b in y} for x,y in pairs]
    assert tuple(sorted(h) for h in holes) == expected[group]
    erosions = [int(0 in h)+sum(i-1 in h for i in h if i>0) for h in holes]
    assert 2*erosions[2]-erosions[0]-erosions[1] == 1
    assert max(holes[2]) < 33
    for M in (1,2,3,7,10,31):
        counts=[]
        for x,y in pairs:
            covered=set()
            for t in {a+b for a in x for b in y if a+b<87}:
                covered.update(range(M*t,M*t+2*M-1))
            counts.append(len(set(range(87*M))-covered))
        assert counts == [(M-1)*e+len(h) for e,h in zip(erosions,holes)]
        assert 2*counts[2]-counts[0]-counts[1] == M-4-group
assert 0 not in L and 0 not in R
# Original constant gates.
assert 10304*256 <= 2**22 and 2576*128 < 2**22
# Sharper gates: 81 geometric series, exact sum 1+2/(exp(u)-1).
K=2**15
assert 4*243*32 < K
assert 5*405*16 <= K
assert Fraction(K,20) >= Fraction(1,8)
# Induction seed: 16^(r-1)>=r+1 for r>=2, with factor 16 step.
assert 16>=3 and 16*3>=4
# Integer ceiling estimate and universal C0, C1 values.
assert 120*(K+1) == 3932280
assert 6000*(K+1) == 196614000
print("PASS: exact two-template holes, residue tails, dilation regressions and old/new scalar gates")
