#!/usr/bin/env python3
"""Exact certificate refuting strong connectivity for regular tournaments."""
from itertools import combinations

ROWS = (
    "011001001", "000111100", "010110100",
    "100000111", "100100011", "001110100",
    "100010011", "111001000", "011001010",
)
A = tuple(tuple(int(bit) for bit in row) for row in ROWS)
C = frozenset({
    (1, 2, 3), (1, 2, 6), (1, 3, 6),
    (2, 3, 8), (2, 3, 9), (2, 6, 8),
    (2, 6, 9), (3, 6, 8), (3, 6, 9),
})


def transitive(triple):
    return sorted(
        sum(A[x - 1][y - 1] for y in triple if y != x)
        for x in triple
    ) == [0, 1, 2]


def valid_moves(triple):
    for u in triple:
        for v in range(1, 10):
            if v in triple or not A[u - 1][v - 1]:
                continue
            target = tuple(sorted((set(triple) - {u}) | {v}))
            if transitive(target):
                yield u, v, target


def verify():
    assert all(A[i][i] == 0 for i in range(9))
    assert all(A[i][j] + A[j][i] == 1
               for i in range(9) for j in range(9) if i != j)
    assert [sum(row) for row in A] == [4] * 9
    vertices = {s for s in combinations(range(1, 10), 3) if transitive(s)}
    assert len(vertices) == 54 and C <= vertices and len(C) == 9
    assert (1, 2, 8) in vertices and (1, 2, 8) not in C
    edges = 0
    for triple in sorted(C):
        moves = list(valid_moves(triple))
        assert len(moves) == 2, (triple, moves)
        for _, _, target in moves:
            assert target in C, (triple, target)
            edges += 1
    assert edges == 18
    print("PASS: regular tournament of order 9 (outdegree 4)")
    print("PASS: 54 transitive triples; proper closed subset of size 9")
    print("PASS: outside transitive triple 128")
    print("PASS: all 18 outgoing moves stay in the closed subset")
    for triple in sorted(C):
        print(f"{triple}: {list(valid_moves(triple))}")


if __name__ == "__main__":
    verify()
