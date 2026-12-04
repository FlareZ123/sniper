#!/usr/bin/env python3
"""Exact rational diagnostics for the complete bipartite prism inertia theorem.

This finite replay is supplementary; the manuscript proves all sizes.
"""
from fractions import Fraction as F


def eye(n):
    return [[F(i == j) for j in range(n)] for i in range(n)]


def transpose(a):
    return list(map(list, zip(*a)))


def mult(a, b):
    bt = transpose(b)
    return [[sum(x*y for x,y in zip(row,col)) for col in bt] for row in a]


def diag(d):
    return [[F(d[i]) if i == j else F(0) for j in range(len(d))] for i in range(len(d))]


def block(a, b, c, d):
    return [x+y for x,y in zip(a,b)] + [x+y for x,y in zip(c,d)]


def inertia(a):
    """Congruence Schur elimination, including exact zero-diagonal pivots."""
    a = [list(map(F,row)) for row in a]
    p = q = z = 0
    while a:
        k = len(a)
        i = next((i for i in range(k) if a[i][i]), None)
        if i is None:
            ij = next(((i,j) for i in range(k) for j in range(i+1,k) if a[i][j]),None)
            if ij is None:
                z += k
                break
            i,j = ij
            # Basis replacement e_i -> e_i + e_j makes diagonal 2 a_ij.
            for h in range(k):
                a[h][i] += a[h][j]
            for h in range(k):
                a[i][h] += a[j][h]
        v = a[i][i]
        assert v
        p += v > 0
        q += v < 0
        rest = [h for h in range(k) if h != i]
        a = [[a[h][l]-a[h][i]*a[i][l]/v for l in rest] for h in rest]
    return p,q,z


def verify(a, n, m, expected):
    N = n+m
    assert len(a) == 2*N and all(len(row) == 2*N for row in a)
    for i in range(2*N):
        for j in range(i+1,2*N):
            x,l = i%N,i//N
            y,h = j%N,j//N
            edge = (l == h and (x<n)!=(y<n)) or (l != h and x == y)
            assert a[i][j] == a[j][i] and bool(a[i][j]) == edge
    assert inertia(a) == expected, (n,m,expected,inertia(a))


def psd(n,m):
    """Use n<=m; rational dense orthogonal rows from a reflection."""
    assert n <= m
    v = [F(1)] + [F(1,2*m)]*(m-1)
    den = sum(x*x for x in v)
    u = [[F(i==j)-2*v[i]*v[j]/den for j in range(m)] for i in range(n)]
    e = eye(m)
    zeros = [[F(0)]*m for _ in range(m)]
    u0 = [x+[-v for v in x] for x in u]
    b0 = [x+y for x,y in zip(e,zeros)]
    u1 = [[F(0)]*m+x for x in u]
    b1 = [x+x for x in e]
    vecs = u0+b0+u1+b1
    return mult(vecs,transpose(vecs))


def min_rank_mixed(n,m,a,b):
    """a,b negative diagonals in the two parts, 1<=a<n, 1<=b<m."""
    assert 1 <= a < n and 1 <= b < m
    # Diagonal inverse weights with zero sums, all nonzero.
    p = [F(-a,n-a)]*a + [F(1)]*(n-a)
    q = [F(-b,m-b)]*b + [F(1)]*(m-b)
    assert sum(1/x for x in p)==sum(1/x for x in q)==0
    C = [[F(1)]*m for _ in range(n)]
    A = block(diag(p),C,transpose(C),diag(q))
    V = [[-1/(x*y) for y in q] for x in p]
    B = block(diag([1/x for x in p]),V,transpose(V),diag([1/y for y in q]))
    N = n+m
    assert mult(A,B) == eye(N)
    return block(A,eye(N),eye(N),B)


def one_negative(n,m):
    N=n+m
    C = [[F(1,2)]*m for _ in range(n)]
    A = block(diag([F(n)]*n),C,transpose(C),diag([F(m)]*m))
    V = [[F(-1,n*m)]*m for _ in range(n)]
    B = block(diag([F(1,n)]*n),V,transpose(V),diag([F(1,m)]*m))
    return block(A,eye(N),eye(N),B)


def main():
    cases=0
    for n in range(2,9):
        for m in range(n,10):
            N=n+m
            verify(psd(n,m),n,m,(2*m,0,2*n)); cases+=1
            verify(one_negative(n,m),n,m,(N,1,N-1)); cases+=1
            for a in range(1,n):
                for b in range(1,m):
                    verify(min_rank_mixed(n,m,a,b),n,m,(N-a-b,a+b,N)); cases+=1
    print(f'PASS {cases} exact rational support/inertia witnesses')


if __name__ == '__main__':
    main()
