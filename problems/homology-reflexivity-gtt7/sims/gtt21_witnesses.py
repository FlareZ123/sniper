#!/usr/bin/env python3
"""Independent exact matrix certificates for GTT(8) and the 8-vertex sum complex."""
from fractions import Fraction as F
from itertools import combinations
from collections import Counter
from math import gcd


def rank_det(rows):
    m = [list(map(F, r)) for r in rows]
    h, w = len(m), len(m[0])
    rank, det = 0, F(1)
    for c in range(w):
        p = next((i for i in range(rank, h) if m[i][c]), None)
        if p is None:
            continue
        if p != rank:
            m[p], m[rank] = m[rank], m[p]
            det = -det
        a = m[rank][c]
        det *= a
        for i in range(rank+1, h):
            b = m[i][c] / a
            if b:
                for j in range(c, w):
                    m[i][j] -= b*m[rank][j]
        rank += 1
        if rank == h:
            break
    return rank, det if h == w == rank else None


def row_for(edges, oriented):
    row = [0]*len(edges)
    ids = {e:i for i,e in enumerate(edges)}
    for a,b in oriented:
        e = tuple(sorted((a,b)))
        if e in ids:
            row[ids[e]] += 1 if a < b else -1
    return row


def gtt(A, den):
    n = len(A)
    E = list(combinations(range(n),2))
    assert all(len(r) == n for r in A)
    assert all(A[i][i] == 0 for i in range(n))
    assert all(0 <= A[i][j] <= den and A[i][j]+A[j][i] == den for i,j in E)
    active = [row_for(E,[(i,j)]) for i,j in E if A[i][j] in (0,den)]
    sums = Counter()
    for i,j,k in combinations(range(n),3):
        v = A[i][j]+A[j][k]+A[k][i]
        assert den <= v <= 2*den
        sums[v] += 1
        if v in (den,2*den):
            active.append(row_for(E,[(i,j),(j,k),(k,i)]))
    rank,_ = rank_det(active)
    assert rank == len(E)
    d = den
    for i,j in E:
        d = gcd(d,A[i][j])
    print('GTT',n,'denominator',den//d,'rank',rank,'active',len(active),'histogram',sorted(sums.items()))
    return den//d

A = [list(map(int,r.split())) for r in '''0 1 1 4 2 4 4 4
3 0 1 4 4 3 4 3
3 3 0 4 4 4 3 3
0 0 0 0 2 2 3 1
2 0 0 2 0 2 3 3
0 1 0 2 2 0 1 3
0 0 1 1 1 3 0 2
0 1 1 3 1 1 2 0'''.splitlines()]
B = [list(map(int,r.split())) for r in '''0 2 2 6 6 6 6 6
4 0 4 6 4 6 6 4
4 2 0 6 6 4 4 4
0 0 0 0 2 4 4 4
0 2 0 4 0 2 4 2
0 0 2 2 4 0 2 4
0 0 2 2 2 4 0 4
0 2 2 2 4 2 2 0'''.splitlines()]
assert gtt(A,4)==4 and gtt(B,6)==3
assert A[0][1]==1 and (6*A[0][1])%4 != 0

V = range(8)
E = list(combinations(range(1,8),2))
T = [t for t in combinations(V,3) if sum(t)%8 in (0,1,3)]
assert len(T)==21
assert set(combinations(V,2)) == {e for t in T for e in combinations(t,2)}
R = [row_for(E,[(i,j),(j,k),(k,i)]) for i,j,k in T]
rank,det = rank_det(R)
assert rank == 21 and abs(det)==3
w = [-3,-1,1,-1,-3,3,3,5,5,3,3,5,3,3,7,3,-1,3,3,3,7]
b = [sum(a*b for a,b in zip(row,w)) for row in R]
assert b == [-3]+[3]*20 and any(x%3 for x in w)
print('sum complex',len(T),'triangles','rank',rank,'det',det,'nonintegral polar vertex verified')
