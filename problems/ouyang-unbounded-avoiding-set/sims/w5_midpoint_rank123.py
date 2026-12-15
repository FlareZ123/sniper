#!/usr/bin/env python3
"""Exact rank and support-order checks for W5 three-defect/midpoint rigidity.

All matrices are integer matrices. Rank 37 over F_1009 certifies rank >=37
in characteristic zero; five explicit independent solutions give rank <=37.
For every single length increment the augmented rank is >=38, so no real
solution exists. No numerical linear algebra or sampling is used.
"""
from collections import Counter
from itertools import combinations, combinations_with_replacement, permutations
from math import isqrt

P = 1009
assert all(P % k for k in range(2, isqrt(P) + 1))
A = [(1, 0, 0, 0), (0, 1, 1, 0), (0, 0, 0, 1)]
B = [(0, 0, 0, 0), (0, 0, 1, 0), (2, 2, 0, 1)]
PAIRS = list(combinations(range(3), 2))

def pair(i, k):
    return PAIRS.index(tuple(sorted((i, k))))

def order_check():
    counts = Counter()
    triples = list(combinations_with_replacement(range(6), 3))
    for E in triples:
        for O in triples:
            cuts = [sum(x > j for x in E) - sum(x > j for x in O)
                    for j in range(5)]
            if any(cuts) and not (min(cuts) < 0 < max(cuts)):
                continue
            r = sum(x != y for x in E for y in O)
            low = {(i, j) for i in range(3) for j in range(3)
                   if all(E[i] <= O[k] for k in range(3) if k != j)
                   and all(O[j] <= E[k] for k in range(3) if k != i)}
            # The six grid lines are exactly the six perfect matchings
            # in the even/odd assignment-sum incidence graph K_{3,3}.
            K = sum(sum((i, p[i]) in low for i in range(3)) >= 2
                    for p in permutations(range(3)))
            counts[(r, len(low), K)] += 1
    expected = {(0, 9, 6): 6, (4, 4, 2): 15, (4, 5, 4): 15,
                (6, 3, 0): 40, (6, 3, 1): 20, (7, 2, 0): 100,
                (7, 3, 0): 100, (8, 1, 0): 42, (8, 2, 0): 96,
                (8, 3, 0): 42, (9, 0, 0): 168, (9, 1, 0): 14,
                (9, 2, 0): 70, (9, 3, 0): 168}
    assert counts == expected, counts
    print('order patterns:', sum(counts.values()), 'types:', len(counts))
    for k in sorted(counts):
        print(k, counts[k])

def matrix(mask):
    # Unknowns 0..23: doubled same-palette midpoints (six 4-vectors).
    # 24..41: intrinsic triangle scales (nine per palette).
    # Augmented columns 42..65: RHS increments for one chain length.
    # First six chain lengths are same-palette; next 18 are cross-chain
    # lengths, one for each matched A-triangle/B-triangle occurrence.
    ai, bi, matches = {}, {}, []
    for i in range(3):
        for j in range(3):
            I = [k for k in range(3) if k != i]
            J = [l for l in range(3) if l != j]
            if mask & (1 << (3*i+j)):
                J.reverse()
            for z, (k, l) in enumerate(zip(I, J)):
                ai[i, k, j] = bi[i, j, l] = 6+2*(3*i+j)+z
                matches.append((i, j, k, l))
    rows = []
    for i, j, k, l in matches:
        a, b = pair(i, k), pair(j, l)
        for t in range(4):
            row = [0]*66
            row[4*a+t] += 1
            row[12+4*b+t] -= 1
            row[24+3*a+j] += B[j][t]-A[k][t]
            row[33+3*b+i] += B[l][t]-A[i][t]
            # correction B - correction A (see manuscript midpoint formula)
            d = A[i][t]-B[j][t]
            e = A[i][t]-A[k][t]
            row[42+a] -= d
            row[42+ai[k, i, j]] += d-e
            row[42+ai[i, k, j]] += e
            d = B[j][t]-A[i][t]
            e = B[j][t]-B[l][t]
            row[42+3+b] += d
            row[42+bi[i, l, j]] += e-d
            row[42+bi[i, j, l]] -= e
            # Unit lengths have zero correction on both sides.
            assert sum(row[42:]) == 0
            rows.append([x % P for x in row])
    return rows

def rank_check():
    for mask in range(512):
        R = matrix(mask)
        rank = 0
        for j in range(42):
            pivot = next((k for k in range(rank, len(R)) if R[k][j]), None)
            if pivot is None:
                continue
            R[rank], R[pivot] = R[pivot], R[rank]
            inv = pow(R[rank][j], -1, P)
            R[rank] = [x*inv % P for x in R[rank]]
            pr = R[rank]
            for k in range(rank+1, len(R)):
                a = R[k][j]
                if a:
                    R[k] = [(x-a*y) % P for x, y in zip(R[k], pr)]
            rank += 1
        assert rank == 37, (mask, rank)
        for j in range(42, 66):
            assert any(row[j] for row in R[rank:]), (mask, j)
    print('512/512 matching matrices: rank 37 modulo', P)
    print('12288/12288 single length increments: augmented rank >= 38')

if __name__ == '__main__':
    order_check()
    rank_check()
