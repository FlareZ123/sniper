#!/usr/bin/env python3
"""Exact test of rational rank-2k repairs in oriented block thickenings.

Each diagonal block is the positive-width 6x6 obstruction. Off-diagonal
blocks have independently prescribed UNIFORM signs; their entries all lie
in [0,eta] or [-eta,0]. This includes opposite reciprocal orientations.
The associated theorem proves the construction for every k >= 2.
"""
from fractions import Fraction as Q
from math import isqrt
import json


def mm(A, B):
    return [[sum((x*y for x,y in zip(row,col)), Q(0)) for col in zip(*B)] for row in A]


def rank(A):
    A = [row[:] for row in A]
    r = 0
    for j in range(len(A[0])):
        pivot = next((i for i in range(r,len(A)) if A[i][j]),None)
        if pivot is None:
            continue
        A[r], A[pivot] = A[pivot], A[r]
        p = A[r][j]
        A[r] = [x/p for x in A[r]]
        for i in range(r+1,len(A)):
            if A[i][j]:
                c = A[i][j]
                A[i] = [x-c*y for x,y in zip(A[i],A[r])]
        r += 1
        if r == len(A):
            break
    return r


def base(q):
    A = [Q(1),Q(1),Q(-4),Q(-4),Q(-8,7)]
    s = [a-1/q for a in A]
    c = [-a-1/q for a in A]
    beta = [Q(1)]
    for i in range(4):
        beta.append(beta[-1]*c[i]/s[i])
    alpha = [s[i]/beta[i] for i in range(5)]
    L = [[q,Q(0)]] + [[Q(1),a] for a in alpha]
    H = [[Q(1)]+[1/q]*5,[Q(0)]+beta]
    R = mm(L,H)
    a = 2*(8*q*q-5)/((q+1)*(4*q-1))
    assert Q(8,7)-R[5][1] == a*a/7
    R[5][1] = Q(8,7)
    return L,H,R,a


def check(k, orientation):
    eta = Q(1,100*k)
    rho = eta/4
    N = 100000*k
    m = isqrt(5*N*N//8)+1
    q = Q(m,N)
    assert Q(79,100) < q < Q(4,5)
    assert 8*q*q > 5
    L,H,R,a = base(q)
    assert 0 < a < rho/10
    b = a/7
    def sigma(i,j):
        if orientation == 'positive':
            return 1
        if orientation == 'negative':
            return -1
        if orientation == 'acyclic':
            return 1 if i < j else -1
        if orientation == 'alternating':
            return 1 if (i+j)%2 else -1
        raise ValueError(orientation)

    W = [[Q(0) for _ in range(2*k)] for _ in range(2*k)]
    for i in range(k):
        W[2*i][2*i] = W[2*i+1][2*i+1] = Q(1)
        for j in range(k):
            if i != j:
                W[2*i][2*j] = sigma(i,j)*rho

    U = [[Q(0) for _ in range(2*k)] for _ in range(6*k)]
    V = [[Q(0) for _ in range(6*k)] for _ in range(2*k)]
    for i in range(k):
        other = (i+1)%k
        r = [Q(0)]*(2*k)
        r[2*other] = Q(1)
        r[2*i] = -W[2*other][2*i]
        assert all(sum(r[l]*W[l][2*i+h] for l in range(2*k)) == 0 for h in range(2))
        assert r[2*other] == 1
        for x in range(6):
            for h in range(2):
                U[6*i+x][2*i+h] += L[x][h]
        for l in range(2*k):
            U[6*i+5][l] += a*r[l]
            for y in range(6):
                V[l][6*i+y] = sum(W[l][2*i+h]*H[h][y] for h in range(2))
        V[2*other][6*i+1] += b
    M = mm(U,V)
    for i in range(k):
        assert [[M[6*i+x][6*i+y] for y in range(6)] for x in range(6)] == R
        for j in range(k):
            if i != j:
                assert all(0 < sigma(i,j)*M[6*i+x][6*j+y] < eta
                           for x in range(6) for y in range(6))
    # These are universal neighborhood constants used in the theorem.
    assert Q(4000*(k-1),199)*eta < 1
    assert rank(M) == 2*k
    assert rank(R) == 3
    cross = [sigma(i,j)*M[6*i+x][6*j+y]
             for i in range(k) for j in range(k) if i != j
             for x in range(6) for y in range(6)]
    return {'k':k,'orientation':orientation,'eta':str(eta),'q':str(q),
            'a':str(a),'matrix_rank':2*k,'each_diagonal_block_rank':3,
            'smallest_signed_cross_entry':str(min(cross)),
            'largest_signed_cross_entry':str(max(cross)),
            'all_cross_entries_strictly_inside_oriented_intervals':True}


if __name__ == '__main__':
    print(json.dumps([check(k,orientation) for k in (2,3,5)
                      for orientation in ('positive','negative','acyclic','alternating')],indent=2))
