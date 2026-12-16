#!/usr/bin/env python3
"""All-start exhaustive finite remainder, previous-turn-only rule.
Only prune on the necessary cyclic-interval property, even mid-domino.
No parity restriction, symmetry reduction, memoization or heuristic cap.
"""
from itertools import product
import sys

DIRS = ((1, 0), (-1, 0), (0, 1), (0, -1))

def neighbors(p):
    return [(p[0] + a, p[1] + b) for a, b in DIRS]

def anchors(p):
    return {(p[0] + a, p[1] + b) for a, b in product((-1, 0), repeat=2)}

def block(p):
    return {(p[0] + a, p[1] + b) for a, b in product((0, 1), repeat=2)}

def legal(S, h, horizontal, P):
    completing, quiet = [], []
    for x in neighbors(h):
        if x in S:
            continue
        for y in neighbors(x):
            if y in S:
                continue
            T = S | {x, y}
            # Every new square is incident to at least one of the fresh cells.
            # Freshness means none of these squares was previously complete.
            C = {p for p in anchors(x) | anchors(y) if block(p) <= T}
            if P and any(not any(p[0] != q[0] and p[1] != q[1]
                                 for q in P) for p in C):
                continue
            hor = x[0] == y[0]
            if C:
                completing.append((x, y, hor, C))
            elif hor != horizontal:
                quiet.append((x, y, hor, C))
    # No box restriction until AFTER the global forcing decision.
    return completing or quiet

def solve(H, W):
    Q = set(product(range(H), range(W)))
    B = {p for p in Q if p[0] in (0, H - 1) or p[1] in (0, W - 1)}
    visits = 0
    def extend(S, p):
        return p not in B or not S & B or any(q in S & B for q in neighbors(p))
    def dfs(S, h, hor, P):
        nonlocal visits
        visits += 1
        if B <= S:
            return True
        for x, y, o, C in legal(S, h, hor, P):
            if x not in Q or y not in Q or not extend(S, x):
                continue
            T = S | {x}
            if extend(T, y) and dfs(T | {y}, y, o, C):
                return True
        return False
    for x in sorted(Q):
        for y in neighbors(x):
            if y in Q and dfs({x, y}, y, x[0] == y[0], set()):
                return visits, True
    return visits, False

if __name__ == '__main__':
    boards = [(5, 5), (5, 7), (5, 9), (5, 11), (5, 13), (7, 7)]
    if len(sys.argv) == 3:
        boards = [(int(sys.argv[1]), int(sys.argv[2]))]
    for H, W in boards:
        n, found = solve(H, W)
        print(f'{H}x{W}: visits={n}, found={found}', flush=True)
        assert not found
