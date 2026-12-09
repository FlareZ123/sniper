#!/usr/bin/env python3
"""Exact degree-eleven signed-carry Hermite certificate."""
from FK65SignedCarry49 import Cert, prem, require

E = 11
BULK = (0, 1)
PREFIXES = [
    ((8,9),(5,7),(4,9),(4,7)),
    ((4,6),(5,9),(7,8),(5,7)),
    ((4,6),(5,6),(8,9),(7,8)),
    ((4,9),(4,8),(7,8),(6,7)),
    ((6,7),(4,5),(4,8),(5,9)),
    ((4,5),(6,7),(7,8),(6,9)),
    ((5,8),(4,8),(6,9),(4,5)),
    ((4,6),(8,9),(5,6),(6,7)),
    ((7,9),(5,6),(4,9),(8,9)),
    ((6,8),(4,7),(7,9),(5,9)),
    ((5,9),(4,5),(7,9),(5,7)),
    ((5,6),(4,9),(4,9),(6,8)),
    ((4,6),(4,9),(5,7),(7,9)),
    ((6,7),(4,8),(5,9),(8,9)),
    ((4,5),(6,9),(5,8),(6,8)),
]
P0 = 0x39e2e989eba0
P1 = 0x5d39dde4fd500c1fd00
Q = 0x8f0f2efde61b7bb9a
require(all(len(seq)==4 and all(len(J)==2 and len(set(J))==2
            and all(0<=j<E-1 for j in J) for J in seq) for seq in PREFIXES),
        'valid exponents')

# k=11: seven bulk columns allow exactly two image prunes after the
# five-column contraction to the coordinate box.
A = Cert(E, BULK, PREFIXES, 0, prune=2)
B = Cert(E, BULK, PREFIXES, 1, prune=2)
A.advance(7)
B.advance(7)
require(A.value() ^ B.value() == 1, 'k=11 Hermite witnesses')
print('PASS k=11', flush=True)

# k>=22: at least eighteen bulk columns, so six prunes are safe.
A = Cert(E, BULK, PREFIXES, 0, prune=6)
B = Cert(E, BULK, PREFIXES, 1, prune=6)
A.advance(18)
B.advance(18)
require(A.annihilates(P0), 'trace-free vector annihilator')
require(B.annihilates(P1), 'trace-weighted vector annihilator')
require(prem(P1, P0) == 0, 'common bulk annihilator')
# Q(A^11) vanishes because P1 divides Q(X^11).
composed = sum(1 << (11*j) for j in range(Q.bit_length()) if Q >> j & 1)
require(prem(composed, P1) == 0 and prem(Q, 3) == 0,
        'stride annihilator, also annihilates constant one')
# Obtain only the first deg(P1) full-vector scalar values; the exact
# common monic recurrence determines all later ones. This avoids hundreds
# of unnecessary full-vector matrix iterations.
d = P1.bit_length() - 1
values = []
for j in range(d):
    values.append(A.value() ^ B.value())
    A.advance()
    B.advance()
terms = [j for j in range(d) if P1 >> j & 1]
while len(values) <= 11 * (Q.bit_length() - 2):
    n = len(values) - d
    values.append(sum(values[n+j] for j in terms) & 1)
for j in range(Q.bit_length() - 1):
    require(values[11*j] == 1, ('stride moment', 22+11*j))
print('PASS every k>=22 divisible by 11; stride recurrence degree 67', flush=True)
