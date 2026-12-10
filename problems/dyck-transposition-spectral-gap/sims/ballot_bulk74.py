#!/usr/bin/env python3
"""Exact local Hodge and bulk-quotient diagnostics for ballot Schubert families.

Python 3 standard library only.  The unbounded proofs are analytic; these
computations independently test the finite local certificate and quotient signs.
"""
from fractions import Fraction as F
from itertools import combinations
from math import comb


def compositions(n):
    if n == 0:
        yield ()
    else:
        for k in range(1, n + 1):
            for tail in compositions(n - k):
                yield (k,) + tail


def local_matrix(l, gaps):
    """Integer active-slot matrix, not the compressed tridiagonal matrix."""
    sg = [i for i, size in enumerate((2,) + gaps) for _ in range(size)]
    tg = [i for i, size in enumerate(gaps + (2,)) for _ in range(size)]
    assert len(sg) == len(tg) == l
    dirs = [(p, q, i, j) for p, i in enumerate(sg)
            for q, j in enumerate(tg) if i <= j]
    return [[l - 1 if e == f else int(p != pp and q != qq and max(i, ii) <= min(j, jj))
             for f, (pp, qq, ii, jj) in enumerate(dirs)]
            for e, (p, q, i, j) in enumerate(dirs)]


def inertia(M):
    """Exact rational symmetric elimination; handle zero diagonal rows or 2x2 pivots."""
    A = [[F(x) for x in row] for row in M]
    pos = neg = zero = 0
    n = len(A)
    k = 0
    while k < n:
        if A[k][k] == 0:
            j = next((j for j in range(k + 1, n) if A[j][j] != 0), None)
            if j is not None:
                A[k], A[j] = A[j], A[k]
                for row in A:
                    row[k], row[j] = row[j], row[k]
            else:
                # Remaining matrix has zero diagonal. Nonzero off-diagonal
                # gives an invertible 2x2 block with one of each sign.
                ij = next(((i, j) for i in range(k, n)
                           for j in range(i + 1, n) if A[i][j]), None)
                if ij is None:
                    zero += n - k
                    break
                i, j = ij
                for src, dst in ((i, k), (j, k + 1)):
                    A[src], A[dst] = A[dst], A[src]
                    for row in A:
                        row[src], row[dst] = row[dst], row[src]
                v = A[k][k+1]
                assert v and A[k][k] == A[k+1][k+1] == 0
                pos += 1
                neg += 1
                for i in range(k + 2, n):
                    for j in range(i, n):
                        A[i][j] -= (A[i][k]*A[j][k+1]+A[i][k+1]*A[j][k])/v
                        A[j][i] = A[i][j]
                k += 2
                continue
        d = A[k][k]
        if d > 0:
            pos += 1
        else:
            neg += 1
        nz = [i for i in range(k + 1, n) if A[i][k]]
        for idx, i in enumerate(nz):
            v = A[i][k] / d
            for j in nz[idx:]:
                A[i][j] -= v*A[j][k]
                A[j][i] = A[i][j]
        k += 1
    assert pos + neg + zero == n
    return pos, neg, zero


def independent_sets(r, a):
    b = 2*(r-1)
    for k in range(max(0, r-a), r):
        for S in combinations(range(b), k):
            if all(sum(i >= b-2*j for i in S) <= j for j in range(1, r)):
                yield frozenset(S)


def quotient_matrix(r, a):
    """Integer congruence W(L-tau I) on bulk-invariant functions."""
    b = 2*(r-1)
    ss = list(independent_sets(r,a))
    idx = {S:i for i,S in enumerate(ss)}
    M = [[0]*len(ss) for S in ss]
    for i, S in enumerate(ss):
        k = r-len(S)
        w = comb(a,k)
        for u in S:
            T = S-{u}
            if T in idx:
                M[i][idx[T]] -= w*(a-k)
            for v in range(b):
                if v not in S and T|{v} in idx:
                    M[i][idx[T|{v}]] -= w
        for v in range(b):
            if v not in S and S|{v} in idx:
                M[i][idx[S|{v}]] -= w*k
        M[i][i] = -sum(M[i])-w*(a+r-1)
    assert all(M[i][j] == M[j][i] for i in range(len(ss)) for j in range(i))
    return M


def main():
    bad = {}
    count = 0
    for l in range(2, 9):
        bad[l] = []
        for g in compositions(l-2):
            sign = inertia(local_matrix(l,g))
            count += 1
            if sign[1]:
                bad[l].append(g)
        print('local', l, 'patterns', 1 if l<=3 else 2**(l-3), 'negative', bad[l])
    assert all(not bad[l] for l in range(2,8))
    assert bad[8] == [(1,1,1,1,1,1),(1,1,1,1,2),(2,1,1,1,1)]
    print('local integer congruence cases',count)
    for r in range(2,6):
        for a in (r, 8*r*r, 64*r**3):
            M=quotient_matrix(r,a)
            sign=inertia(M)
            assert sign == (len(M)-2,1,1), (r,a,sign)
            print('bulk quotient',r,a,'dimension',len(M),'inertia',sign)
    print('PASS')


if __name__ == '__main__':
    main()
