#!/usr/bin/env python3
"""Exact degree-nine extension of the signed-carry Hermite certificate."""
from FK65SignedCarry49 import Cert, prem, require

E = 9
BULK = (0, 1)
PREFIXES = [((4, 7), (4, 6))]
P0 = 0x1cf174c4f5d
P1 = 0x5d39dde4fd500c1fd

# Five bulk steps put every carry in the bulk coordinate box. Two more
# image prunes are safe for the seven bulk steps at k=9.
A = Cert(E, BULK, PREFIXES, 0, prune=2)
B = Cert(E, BULK, PREFIXES, 1, prune=2)
A.advance(7)
B.advance(7)
require(A.value() ^ B.value() == 1, 'k=9 Hermite witness')
print('PASS k=9', flush=True)

# Six image prunes are safe for k>=18 (at least sixteen bulk steps).
A = Cert(E, BULK, PREFIXES, 0, prune=6)
B = Cert(E, BULK, PREFIXES, 1, prune=6)
A.advance(16)
B.advance(16)
require(A.annihilates(P0), 'trace-free vector annihilator')
require(B.annihilates(P1), 'trace-weighted vector annihilator')
require(prem(P1, P0) == 0 and prem(P1, 0b1001) == 0,
        'common annihilator of both carries and period three')
# The exact sequence for k=18,19,20,... is 1,0,1,1,0,1,... .
for j in range(P1.bit_length() - 1):
    require(A.value() ^ B.value() == (j % 3 != 1), ('period', j+18))
    A.advance()
    B.advance()
print('PASS k>=18, moment=1 iff k mod 3 != 1; degree 66', flush=True)
