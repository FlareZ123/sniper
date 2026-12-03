#!/usr/bin/env python3
"""Exact rank/moment columns and dual D-lattice residues, no external packages."""
from fractions import Fraction as F
from functools import lru_cache
from math import comb, factorial, lcm, prod
import sys

LIMIT = 149

@lru_cache(None)
def frame(t,r,k=6):
    if t == 'A':
        return [prod(range(r+2-2*j,r+2))//factorial(j) if 2*j <= r+1 else 0 for j in range(k+1)]
    if t == 'D':  # includes the virtual ranks 1,2,3
        a = frame('A',r-1,k)
        return [sum(a[i]*2**i*comb(i,j-i) for i in range((j+1)//2,j+1)) for j in range(k+1)]
    t0,r0,roots = {6:('A',5,72),7:('D',6,126),8:('E',7,240)}[r]
    a = frame(t0,r0,k-1)
    assert all(roots*a[j-1] % j == 0 for j in range(1,k+1))
    return [1]+[roots*a[j-1]//j for j in range(1,k+1)]


def col(t,r):
    a = frame(t,r); c = [0]*7
    for j in range(1,7):
        c[j] = j*a[j] - sum(c[i]*a[j-i] for i in range(1,j))
    return [r]+c[1:]


def inverse(columns):
    n = len(columns)
    rows = [[F(columns[j][i]) for j in range(n)]+[F(i==j) for j in range(n)] for i in range(n)]
    for j in range(n):
        k = next(i for i in range(j,n) if rows[i][j]); rows[j],rows[k] = rows[k],rows[j]
        d = rows[j][j]; rows[j] = [x/d for x in rows[j]]
        for i in range(n):
            if i != j:
                d = rows[i][j]; rows[i] = [x-d*y for x,y in zip(rows[i],rows[j])]
    assert [row[:n] for row in rows] == [[F(i==j) for j in range(n)] for i in range(n)]
    return [row[n:] for row in rows]


def apply(matrix,v):
    return tuple(sum(x*y for x,y in zip(row,v)) for row in matrix)


def main():
    # The formal D coordinates at low ranks are legitimate polynomial values,
    # not assertions about irreducible root systems.
    assert col('D',2) == [2*x for x in col('A',1)]
    assert col('D',3) == col('A',3)
    basis = {t: inverse([col(t,r) for r in range(1,8)]) for t in ('A','D')}
    for t in ('A','D'):
        for r in range(1,LIMIT+1):
            lagrange = apply(basis[t],col(t,r))
            # binomial evaluation on the pivot ranks 1,...,7 transforms
            # both A and D columns to exactly the same binomial moment vector.
            assert all(sum(lagrange[i-1]*comb(i,j) for i in range(1,8)) == comb(r,j) for j in range(1,8))
            assert all(x.denominator == 1 for x in lagrange)
    T = sorted([('A',r) for r in range(1,LIMIT+1) if r != 3] + [('E',6),('E',7),('E',8)], key=lambda t:(t[1],t[0]))
    C = [apply(basis['D'],col(*t)) for t in T]
    L = lcm(*(x.denominator for c in C for x in c))
    assert L == 4172636160
    assert L < 2**32
    print(L,len(T))
    for (t,r),c in zip(T,C):
        assert all((L*x).denominator == 1 for x in c)
        print(t,r,*(int(L*x)%L for x in c))
    print('PASS exact A and D binomial evaluations for ranks 1..149; virtual D identities',file=sys.stderr)

if __name__ == '__main__':
    main()
