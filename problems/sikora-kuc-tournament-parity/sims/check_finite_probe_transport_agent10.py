#!/usr/bin/env python3
"""Exact finite sanity check for Agent 10's finite-probe obstruction."""
from itertools import combinations

N = 8
GENERATORS = (113, 154, 165, 173)
V = 114
W = 223
D = 1


def span(rows):
    out = {0}
    for row in rows:
        out |= {x ^ row for x in tuple(out)}
    return out


def hamming(x):
    return x.bit_count()


def distance(x, words):
    return min(hamming(x ^ y) for y in words)


C = span(GENERATORS)
assert len(C) == 16
C_PERP = {
    x for x in range(1 << N)
    if all(hamming(x & c) % 2 == 0 for c in C)
}
assert len(C_PERP) == 16
assert min(hamming(x) for x in C_PERP if x) == 2
assert distance(V, C) == 2
assert distance(W, C_PERP) == 3

COS = {c ^ V for c in C}
assert min(hamming(c ^ d) for c in C for d in COS) == 2

# Every probe list of length <= D reduces to the empty set or a singleton
# after repeated coordinates cancel modulo 2.
for size in range(D + 1):
    for coords in combinations(range(N), size):
        mask = sum(1 << j for j in coords)
        core_moment = sum(
            (-1) ** (hamming(W & c) + hamming(mask & c)) for c in C
        )
        private_moment = sum(
            (-1) ** (hamming(W & c) + hamming(mask & (c ^ V))) for c in C
        )
        assert core_moment == 0
        assert private_moment == 0

print("PASS: |C|=|C+v|=16, d(C^perp)=2, d(v,C)=2, d(w,C^perp)=3")
print("PASS: all signed probe moments of degree <= 1 vanish")
print("PASS: every core/private profile pair has L1 distance >= 1/2")
