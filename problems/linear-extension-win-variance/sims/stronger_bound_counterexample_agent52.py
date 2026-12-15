#!/usr/bin/env python3
"""Exact counterexample to the proposed comparable-block bound.

Uses two independent enumerations of all linear extensions of a ten-element
poset: subset dynamic programming and direct enumeration of all 10! orders.
All statistics are integer sums; no floating-point arithmetic is used.
"""
from itertools import permutations

N = 10
MARK = 2
# pred[v] is the bitmask of all strict predecessors of v (transitive closure).
PRED = [0, 0, 0b001010, 0b000010, 0b001110,
        0, 0b000001, 0b011110, 0b001110, 0b01101111]
FULL = (1 << N) - 1

for v, mask in enumerate(PRED):
    assert not (mask >> v) & 1
    for u in range(N):
        if (mask >> u) & 1:
            assert (PRED[u] | mask) == mask

SUCC = [sum(1 << v for v in range(N) if (PRED[v] >> u) & 1)
        for u in range(N)]
M = 1 + PRED[MARK].bit_count() + SUCC[MARK].bit_count()
assert M == 7

A = [0] * (1 << N)
B = [0] * (1 << N)
A[0] = 1
IDEAL = [False] * (1 << N)
IDEAL[0] = True
for s in range(1 << N):
    if not IDEAL[s]:
        continue
    for v in range(N):
        bit = 1 << v
        if not (s & bit) and not (PRED[v] & ~s):
            t = s | bit
            IDEAL[t] = True
            A[t] += A[s]
B[FULL] = 1
for s in range(FULL - 1, -1, -1):
    if not IDEAL[s]:
        continue
    B[s] = sum(B[s | (1 << v)] for v in range(N)
               if not (s >> v) & 1 and not (PRED[v] & ~s))
E_DP = A[FULL]
S1_DP = S2_DP = W2_DP = 0
for s in range(1 << N):
    if not IDEAL[s] or (s >> MARK) & 1 or (PRED[MARK] & ~s):
        continue
    k = s.bit_count() + 1
    c = A[s] * B[s | (1 << MARK)]
    S1_DP += k * c
    S2_DP += k * k * c
    # This prefix sum counts K-q. Conditional on an extension of P-x,
    # x is uniform over its L=r-q legal slots, so E[K-q | P-x]=(L+1)/2
    # and the total window sum is exactly twice this prefix sum.
    W2_DP += A[s] * B[s]
W_DP = 2 * W2_DP

# Independently scan every permutation and apply the original definition.
E = S1 = S2 = W = 0
for order in permutations(range(N)):
    rank = [0] * N
    for k, v in enumerate(order, 1):
        rank[v] = k
    if any(rank[u] >= rank[v]
           for v in range(N) for u in range(N) if (PRED[v] >> u) & 1):
        continue
    E += 1
    k = rank[MARK]
    S1 += k
    S2 += k * k
    q = max((rank[u] for u in range(N) if (PRED[MARK] >> u) & 1), default=0)
    r = min((rank[v] for v in range(N) if (SUCC[MARK] >> v) & 1), default=N + 1)
    W += r - q

assert (E_DP, S1_DP, S2_DP, W_DP) == (E, S1, S2, W)
assert (E, S1, S2, W) == (1755, 7965, 37935, 5310)
assert E * S2 - S1 * S1 == 3_134_700
LHS = 8 * (M + 2) * (E * S2 - S1 * S1)
RHS = (M + 1) * (N - M) * W * E
assert LHS > RHS
assert LHS * 767 == RHS * 774
print(f"n={N}, mark={MARK}, comparable-block-size={M}")
print(f"extensions={E}, sum_rank={S1}, sum_rank_squared={S2}, sum_window={W}")
print("Var(rank)=3134700/3080025=172/169")
print("E[window]=5310/1755=118/39")
print(f"cleared inequality: LHS={LHS}, RHS={RHS}, ratio=774/767 > 1")
print("DP and direct 10!-permutation enumeration agree exactly.")
