#!/usr/bin/env python3
"""Exact degree-thirteen signed-carry Hermite certificate."""
from FK65SignedCarry49 import Cert, prem, require

E = 13
BULK = (0, 1)
BOUNDARY = [((10,11),(4,5),(6,8),(6,8),(7,11))]
PREFIXES = [
    ((10,11),(4,5),(6,8),(6,8),(7,10)),
    ((4,5),(6,8),(6,8),(7,11),(10,11)),
]
P0 = 0x39e2e989eba0
P1 = 0x5d39dde4fd500c1fd00
require(all(len(seq)==5 and all(len(J)==2 and len(set(J))==2
            and all(0<=j<E-1 for j in J) for J in seq)
            for seq in BOUNDARY + PREFIXES), 'valid exponents')

# k=13: eight bulk columns permit three image prunes following
# the five-column contraction to the coordinate box.
A = Cert(E, BULK, BOUNDARY, 0, prune=3)
B = Cert(E, BULK, BOUNDARY, 1, prune=3)
A.advance(8)
B.advance(8)
require(A.value() ^ B.value() == 1, 'k=13 Hermite witness')
print('PASS k=13', flush=True)
del A, B

# k>=26: at least twenty-one bulk columns, so five prunes are safe.
A = Cert(E, BULK, PREFIXES, 0, prune=5)
B = Cert(E, BULK, PREFIXES, 1, prune=5)
A.advance(21)
B.advance(21)
require(A.annihilates(P0), 'trace-free vector annihilator')
require(B.annihilates(P1), 'trace-weighted vector annihilator')
require(prem(P1, P0) == 0 and prem(P1, 3) == 0, 'common annihilator')
for j in range(P1.bit_length()-1):
    require(A.value() ^ B.value() == 1, ('combined moment', 26+j))
    A.advance()
    B.advance()
print('PASS every k>=26; common recurrence degree 74', flush=True)
