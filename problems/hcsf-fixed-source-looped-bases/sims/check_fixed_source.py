#!/usr/bin/env python3
"""Exact certificate for Lin--Pierson Question 4.3.6 at n=8,9.

No graph libraries or floating point. Enumerate each set partition once,
then count the coarse quotient degree profiles for the selected minors.
The determinant is the signed permutation sum (at most 7! terms).
"""
from collections import Counter, defaultdict
from itertools import permutations
from math import factorial, prod

EDGES = {
    8: [(0,3),(1,3),(2,3),(4,7),(5,7),(6,7)],
    9: [(0,2),(0,3),(0,5),(1,2),(1,3),(1,4),(6,8),(7,8)],
}
# Each code is 10*loop_indicator + off_diagonal_degree.
# Columns are in their determinant order, not lexicographic order.
CERT = {
    8: [
        ("10", 1),
        ("1,1;1,11;10,10;11,11", 192),
        ("1,1,2;1,1,12;1,1,10;1,2,11;1,10,11", -6480),
        ("1,1,1,3;1,1,1,11;1,1,1,1;1,1,1,13;1,1,2,2", 72468),
        ("1,1,1,1,4;1,1,1,1,2;1,1,1,1,14", 4050),
        ("1,1,1,1,1,5;1,1,1,1,1,3", 30),
        ("1,1,1,1,1,1,6", 1),
        ("1,1,1,1,1,1,3,3", 1),
    ],
    9: [
        ("10", 1),
        ("1,1;1,11;10,10;11,11", 72),
        ("1,1,2;1,1,10;1,1,12;1,2,11;1,10,11;1,11,12;2,2,2", -1665152),
        ("1,1,1,3;1,1,1,11;1,1,1,1;1,1,1,13;1,1,2,2;1,1,2,10", 357120),
        ("1,1,1,1,2;1,1,1,1,4;1,1,1,1,12;1,1,1,1,14;1,1,1,2,3", -4320),
        ("1,1,1,1,1,3;1,1,1,1,1,5;1,1,1,1,1,13", -24),
        ("1,1,1,1,1,1,4;1,1,1,1,1,1,6", 1),
        ("1,1,1,1,1,1,2,4", 1),
        ("1,1,1,1,2,2,2,3,3", 1),
    ],
}


def intpart(n, cap):
    if n == 0:
        yield ()
    else:
        for i in range(1, min(n, cap) + 1):
            for rest in intpart(n-i, i):
                yield (i,) + rest


def quotient_counts(n, edges):
    counts = defaultdict(Counter)
    assert set(sum(([u,v] for u,v in edges), [])) == set(range(n))
    def visit(a, sizes):
        if len(a) == n:
            k = len(sizes)
            es = {tuple(sorted((a[u], a[v]))) for u,v in edges}
            d = [0]*k
            for i,j in es:
                if i == j:
                    d[i] += 10
                else:
                    d[i] += 1
                    d[j] += 1
            assert all(d)
            typ = tuple(sorted(sizes, reverse=True))
            counts[typ][tuple(sorted(d))] += 1
            return
        for i in range(len(sizes)):
            sizes[i] += 1
            visit(a+[i], sizes)
            sizes[i] -= 1
        visit(a+[len(sizes)], sizes+[1])
    visit([0], [1])
    assert set(counts) == set(intpart(n,n))
    for typ, row in counts.items():
        expected = factorial(n)//(prod(factorial(i) for i in typ)*
                                 prod(factorial(m) for m in Counter(typ).values()))
        assert sum(row.values()) == expected
    return counts


def determinant(A):
    r = len(A)
    assert all(len(row) == r for row in A)
    total = 0
    for p in permutations(range(r)):
        inv = sum(p[i] > p[j] for i in range(r) for j in range(i+1,r))
        total += (-1)**inv * prod(A[i][p[i]] for i in range(r))
    return total


def main():
    for n, edges in EDGES.items():
        counts = quotient_counts(n, edges)
        total = sum(sum(row.values()) for row in counts.values())
        assert total == {8:4140,9:21147}[n]
        print("n", n, "types", len(counts), "set partitions", total)
        rank = 0
        for k, (codes, expected) in enumerate(CERT[n], 1):
            labs = sorted(typ for typ in counts if len(typ) == k)
            cols = [tuple(map(int,c.split(","))) for c in codes.split(";")]
            assert len(cols) == len(set(cols)) == len(labs)
            assert all(len(c)==k and c==tuple(sorted(c)) for c in cols)
            A = [[counts[typ][c] for c in cols] for typ in labs]
            d = determinant(A)
            assert d == expected != 0
            rank += len(A)
            print("  length", k, "size", len(A), "det", d)
        assert rank == len(counts) == {8:22,9:30}[n]
        print("PASS full rank", rank)


if __name__ == "__main__":
    main()
