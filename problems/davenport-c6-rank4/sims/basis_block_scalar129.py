#!/usr/bin/env python3
"""Exact scalar audit for the p=5 3D basis-block pair-sum case."""
ROWS = (1, 2, 3)       # nonzero row labels in F_2^2
COLS = (0, 4, 8, 12)   # four column labels in the upper two bits
TYPES = tuple(r | c for r in ROWS for c in COLS)
FULL = (1 << 12) - 1
CODEWORDS = []
for mask in range(1 << 12):
    binary_sum = 0
    for i, typ in enumerate(TYPES):
        if mask >> i & 1:
            binary_sum ^= typ
    if binary_sum == 0:
        CODEWORDS.append(mask)
assert len(CODEWORDS) == 256 and FULL in CODEWORDS

BY_MAX = [[] for _ in range(12)]
for mask in CODEWORDS:
    if mask not in (0, FULL):
        BY_MAX[mask.bit_length() - 1].append(mask)

values = [0] * 12
nodes = 0
solutions = []


def search(depth, total):
    global nodes
    nodes += 1
    if depth == 12:
        if total % 5 == 4:
            solutions.append(tuple(values))
        return
    for value in range(5):
        values[depth] = value
        valid = True
        for mask in BY_MAX[depth]:
            s = sum(values[i] for i in range(depth + 1)
                    if mask >> i & 1) % 5
            if s in (0, 4):
                valid = False
                break
        if valid:
            search(depth + 1, total + value)


search(0, 0)
assert not solutions
print(f"types={len(TYPES)} codewords={len(CODEWORDS)}")
print(f"proper_nonempty_constraints={sum(map(len, BY_MAX))}")
print(f"DFS nodes={nodes} solutions={len(solutions)}")
print("PASS")
