#!/usr/bin/env python3
"""Exact integer replay of the three-point zero-defect MSTD fiber family."""
from fractions import Fraction

A = {-7, -5, -4, -3, 0, 4, 5, 7}
P = {0, 1, 3}

def sums(a, b):
    return {x + y for x in a for y in b}

def diffs(a, b):
    return {x - y for x in a for y in b}

def rank_q(rows):
    m = [[Fraction(x) for x in row] for row in rows]
    if not m:
        return 0
    pivot = 0
    for col in range(len(m[0])):
        q = next((i for i in range(pivot, len(m)) if m[i][col]), None)
        if q is None:
            continue
        m[pivot], m[q] = m[q], m[pivot]
        z = m[pivot][col]
        m[pivot] = [x / z for x in m[pivot]]
        for i in range(len(m)):
            if i != pivot and m[i][col]:
                z = m[i][col]
                m[i] = [x - z*y for x, y in zip(m[i], m[pivot])]
        pivot += 1
        if pivot == len(m):
            break
    return pivot

def lift(r):
    zero = (0,) * r
    x = {(a, zero) for a in A}
    for i in range(r):
        e = tuple(int(j == i) for j in range(r))
        ne = tuple(-v for v in e)
        x.update((p, e) for p in P)
        x.update((-p, ne) for p in P)
    return x

def add(x, y):
    return x[0] + y[0], tuple(a+b for a,b in zip(x[1], y[1]))

def sub(x, y):
    return x[0] - y[0], tuple(a-b for a,b in zip(x[1], y[1]))

def main():
    ss, dd = sums(A, A), diffs(A, A)
    assert (len(A), len(ss), len(dd), len(ss)-len(dd)) == (8, 26, 25, 1)
    assert sums(A, P) == sums({-a for a in A}, P)
    assert diffs(P, P) <= ss & dd
    assert len(sums(A, {0,1}) ^ sums({-a for a in A}, {0,1})) == 2
    for r in range(6):
        x = lift(r)
        sx = {add(a,b) for a in x for b in x}
        dx = {sub(a,b) for a in x for b in x}
        flat = lambda z: (z[0],) + z[1]
        base = flat(next(iter(x)))
        rows = [tuple(a-b for a,b in zip(flat(z), base)) for z in x]
        assert len(x) == 8 + 6*r
        assert len(sx) - len(dx) == 1
        assert rank_q(rows) == r+1
        print(f"r={r}: |X|={len(x)}, |X+X|={len(sx)}, |X-X|={len(dx)}, rank={r+1}")
if __name__ == "__main__":
    main()
