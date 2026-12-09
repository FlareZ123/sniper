#!/usr/bin/env python3
"""Exact C3 transfer certificate for the K_{3,3}-e two-port gadget.

Ports are A and X; the deleted edge is AX. Internal edges are ordered
AY, AZ, BX, BY, BZ, CX, CY, CZ. A state (a,b) records the external
port label a != 0 and the sum b of the two internal labels at that port.
The total port weights are a+b and c+d.
"""
from itertools import product

S = (1, 2)  # nonzero elements of Z/3Z
STATES = tuple((a, b) for a in S for b in range(3))
T = {(left, right): 0 for left in STATES for right in STATES}

for AY, AZ, BX, BY, BZ, CX, CY, CZ in product(S, repeat=8):
    b = (AY + AZ) % 3
    d = (BX + CX) % 3
    B = (BX + BY + BZ) % 3
    C = (CX + CY + CZ) % 3
    Y = (AY + BY + CY) % 3
    Z = (AZ + BZ + CZ) % 3

    if B == Y or B == Z or C == Y or C == Z:
        continue

    for a in S:
        A = (a + b) % 3
        if A == Y or A == Z:
            continue
        for c in S:
            X = (c + d) % 3
            if X == B or X == C:
                continue
            T[(a, b), (c, d)] += 1

EXPECTED = (
    (0, 0, 2, 8, 2, 0),
    (0, 0, 1, 0, 2, 2),
    (2, 1, 0, 2, 2, 2),
    (8, 0, 2, 0, 2, 0),
    (2, 2, 2, 2, 0, 1),
    (0, 2, 2, 0, 1, 0),
)
MATRIX = tuple(tuple(T[left, right] for right in STATES) for left in STATES)
assert MATRIX == EXPECTED
assert T[((1, 0), (1, 1))] == 0
assert T[((1, 0), (1, 2))] == 2

# Agent 57's supplied valid assignment.
AY, AZ, BX, BY, BZ, CX, CY, CZ = (1, 2, 1, 1, 2, 1, 1, 2)
b = (AY + AZ) % 3
d = (BX + CX) % 3
A = (1 + b) % 3
X = (1 + d) % 3
B = (BX + BY + BZ) % 3
C = (CX + CY + CZ) % 3
Y = (AY + BY + CY) % 3
Z = (AZ + BZ + CZ) % 3
assert (b, d, A, X, B, C, Y, Z) == (0, 2, 1, 0, 1, 1, 0, 0)
assert all(x != 0 for x in (AY, AZ, BX, BY, BZ, CX, CY, CZ))
assert all(u != v for u, v in ((A, Y), (A, Z), (B, X), (B, Y),
                                (B, Z), (C, X), (C, Y), (C, Z)))

# Four-class constancy fails whether the second coordinate is b (internal
# port sum) or a+b (total port weight). In either case the a=c, unequal
# class contains the values 0, 1, and 2.
for mode in ("internal-sum", "total-weight"):
    classes = [set() for _ in range(4)]
    for (a, b), (c, d) in T:
        second_equal = (b == d) if mode == "internal-sum" else ((a + b) % 3 == (c + d) % 3)
        cls = (0 if a == c else 2) + (0 if second_equal else 1)
        classes[cls].add(T[((a, b), (c, d))])
    assert classes[1] == {0, 1, 2}, (mode, classes)
    print(mode, [sorted(values) for values in classes])

print("state order:", STATES)
for row in MATRIX:
    print(*row)
print("T((1,0),(1,1))=0; T((1,0),(1,2))=2")
print("PASS: four-class radiality is false already for C3 (trivial 2-torsion).")
