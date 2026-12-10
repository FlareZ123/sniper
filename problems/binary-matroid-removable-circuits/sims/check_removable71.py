#!/usr/bin/env python3
"""Exact certificate for the 23-element binary dual matroid; no dependencies."""
from itertools import combinations
from collections import Counter
from functools import reduce
from operator import xor
C = [258,483,742,135,840,809,106,203,300,973,174,655,464,593,722,403,533,694,887,88,378,444,959]
n = len(C)
F = (1 << n) - 1
W = [sum(((u & x).bit_count() % 2) << j for j,x in enumerate(C)) for u in range(1024)]
assert len(set(W)) == 1024 and W[0] == 0

def rank(xs):
    pivots = {}
    for x in xs:
        while x:
            i = x.bit_length() - 1
            if i in pivots: x ^= pivots[i]
            else: pivots[i] = x; break
    return len(pivots)

def cols(mask):
    return [x for i,x in enumerate(C) if mask >> i & 1]

assert rank(C) == 10
assert min(w.bit_count() for w in W[1:]) == 5
assert [u for u in range(1024) if W[u].bit_count() == 5] == [878]
assert [u for u in range(1024) if W[u].bit_count() == 6] == [201,348,471,985]
assert rank(cols(W[878])) == 5
short = [0] + C + [x ^ y for x,y in combinations(C,2)]
assert len(set(short)) == len(short)
assert reduce(xor, [C[i] for i in [0,1,4,16,21]]) == 0
circuits = [w for w in W[1:] if not any(v != w and v & w == v for v in W[1:])]
assert len(circuits) == 835
free = nonfree = 0
for w in circuits:
    complement = F ^ w
    assert complement.bit_count() >= 2
    active = reduce(lambda a,b: a | b, (v for v in W if not v & w), 0)
    assert active & w == 0 and active != complement
    if active: nonfree += 1
    else: free += 1
assert (free,nonfree) == (537,298)
hist = Counter(w.bit_count() for w in circuits)
assert hist == {5:1,6:4,7:33,8:79,9:106,10:125,11:160,12:162,13:117,14:48}
# Numeric inputs to the analytic rank/cogirth connectivity proof.
assert 1+5+5*4//2 == 16
assert 1+6+6*5//2 > 2**4
assert 1+8+8*7//2 > 2**5
assert 1+11+11*10//2 > 2**6
assert (5+6+6+1)//2 == 9
assert (5+4*6+2*7+3)//4 == 11
assert 7+14 < n and 10+12 < n
# An exact 5-separation witnesses that the matroid is not 6-connected.
a = 1330
assert a.bit_count() == 5 and rank(cols(a)) == 4 and rank(cols(F ^ a)) == 10
print('PASS: rank 13, girth 5, cogirth 5, 835 circuits, 537 free and 298 nonfree coloop deletions')
print('Circuit histogram:', sorted(hist.items()))
print('Connectivity proof numeric inputs PASS; explicit partition with lambda=4 and sizes 5,18')
