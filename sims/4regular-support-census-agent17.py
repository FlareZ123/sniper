#!/usr/bin/env python3
"""Exact orientation/factorization census for one connected 4-regular graph on 10 vertices."""
EDGES = [
    (3, 7), (2, 5), (1, 6), (3, 4), (0, 4),
    (2, 6), (0, 7), (0, 3), (8, 9), (2, 8),
    (0, 1), (5, 9), (6, 9), (5, 6), (1, 8),
    (2, 9), (5, 7), (4, 7), (4, 8), (1, 3),
]
N = 10
M = len(EDGES)
INC = [0] * N
OUT = [0] * N
IN = [0] * N
ADJ = [set() for _ in range(N)]
for j, (u, v) in enumerate(EDGES):
    bit = 1 << j
    INC[u] |= bit
    INC[v] |= bit
    OUT[u] |= bit
    IN[v] |= bit
    ADJ[u].add(v)
    ADJ[v].add(u)
ALL = (1 << M) - 1

assert all(len(a) == 4 for a in ADJ)
seen = {0}
stack = [0]
while stack:
    u = stack.pop()
    for v in ADJ[u] - seen:
        seen.add(v)
        stack.append(v)
assert len(seen) == N

orientations = factorizations = 0
for mask in range(1 << M):
    if all((mask & OUT[v]).bit_count() + ((ALL ^ mask) & IN[v]).bit_count() == 2
           for v in range(N)):
        orientations += 1
    if all((mask & INC[v]).bit_count() == 2 for v in range(N)):
        factorizations += 1

assert orientations == 256
assert factorizations == 88
print("PASS: connected 4-regular graph on 10 vertices")
print(f"balanced orientations O={orientations}")
print(f"ordered 2-factorizations C={factorizations}")
print(f"O/C={orientations}/{factorizations}={orientations // 8}/{factorizations // 8}")
