#!/usr/bin/env python3
"""Independent exact certificate, Python standard library only."""
from collections import Counter
from functools import reduce
from itertools import combinations
from operator import xor, or_
C = [64,53,61,240,39,42,127,19,14,160,210,145,45,177,43,69,198]
n, r = len(C), 8
F = (1 << n) - 1
W = [sum(((u & x).bit_count() % 2) << j for j, x in enumerate(C)) for u in range(1 << r)]
assert len(set(W)) == 1 << r and W[0] == 0
assert Counter(w.bit_count() for w in W[1:]) == {6:68,8:85,10:68,12:34}
short = [0] + C + [x ^ y for x,y in combinations(C,2)]
assert len(set(short)) == len(short)
T = [0,1,4,6,12]
assert reduce(xor, (C[i] for i in T), 0) == 0

def rank(xs):
    p = {}
    for x in xs:
        while x:
            j = x.bit_length() - 1
            if j in p: x ^= p[j]
            else: p[j] = x; break
    return len(p)

assert rank(C) == r
circuits = [w for w in W[1:] if not any(w != v and (w & v) == v for v in W[1:])]
free = 0
for w in circuits:
    z = F ^ w
    active = reduce(or_, (v for v in W if not w & v), 0)
    assert z.bit_count() >= 2 and active & w == 0 and active != z
    free += active == 0
assert (len(circuits), free, len(circuits)-free) == (221,153,68)
# Independent all-partition rank check, using a fixed first side to remove duplicates.
ranks = [rank(C[j] for j in range(n) if m >> j & 1) for m in range(1 << n)]
for m in range(1,F//2+1):
    z = F ^ m
    assert ranks[m] + ranks[z] - r >= min(4,m.bit_count(),z.bit_count())
m = sum(1 << i for i in T)
assert ranks[m] == 4 and ranks[F ^ m] == 8
assert 2**64 * 3**155 < 4**155
assert 31**155 < 30**150 * 2**32
print('PASS: 17 elements, rank M=9, girth 6, cogirth 5, exactly 5-connected')
print('PASS: 221 circuits; 153 free and 68 nonfree coloop deletions')
print('PASS: all 65535 unordered nontrivial partitions; 5-separation witness', T)
print('PASS: exact 31m probabilistic bound constants')
