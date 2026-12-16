#!/usr/bin/env python3
"""Finite-integer Monte Carlo construction for Lester--Sorensen compression.

Inputs: n,k>=2, m>=k, and the zero-based indices of k independent directions
in a fixed separating direction list. Independence and separation are assumed,
not certified here. The default sampler uses OS random bits. The probability
proof uses independent uniform draws; seeded Random is for reproducible tests.

The returned matrix has exactly (2*n-1)*k rows, represented as sorted pairs
(column index, positive integer coefficient). It need not be well conditioned.
No chamber enumeration or determinant calculation is used by construction.
"""
from fractions import Fraction
from random import Random, SystemRandom


def parameters(n, k, m, a):
    if n < 2 or k < 2 or m < k or a < 1:
        raise ValueError("need n,k>=2, m>=k, integer a>=1")
    p, q, d = m * n, k * n, (2*n - 1)*k
    if p <= d:
        return p, q, d, 1, 0, 0, 1
    c = (p+d-1)//d
    h = 0
    while (d << h) < 36*p:
        h += 1
    choices, layers = 10+a, 2+4*(h+a)
    H, D0 = m*n*(n-1)//2, (n-1)*k
    z = (H+D0-1)//D0
    # C = (3*ceil(H/D0))**D0 upper-bounds the chamber count.
    C = (3*z)**D0
    Q = (1 << (a+2))*d*C*C
    return p, q, d, c, choices, layers, Q


def sample(n, k, m, basis, a=10, rng=None):
    """Return sparse integer rows with failure probability < 2**(-a).

    This is Monte Carlo: no success flag or polynomial-time rank certificate.
    Bound holds for each fixed separating D with the supplied independent basis.
    """
    p, q, d, c, choices, layers, Q = parameters(n, k, m, a)
    basis = tuple(basis)
    if len(basis) != k or len(set(basis)) != k or any(j < 0 or j >= m for j in basis):
        raise ValueError("basis must contain k distinct direction indices")
    if p <= d:
        return [[(i, 1)] if i < p else [] for i in range(d)]
    if rng is None:
        rng = SystemRandom()
    B = [j*n+i for j in basis for i in range(n)]
    rows = [set(rng.choice(B) for _ in range(choices)) for _ in range(d)]
    P = d*c
    perm = list(range(P))
    for _ in range(layers):
        rng.shuffle(perm)
        for pos, col in enumerate(perm):
            if col < p:
                rows[pos//c].add(col)
    return [[(j, rng.randrange(1, Q+1)) for j in sorted(row)] for row in rows]


def apply(rows, x):
    return [sum(c*x[j] for j, c in row) for row in rows]


def rank_exact(M):
    """Rational row elimination, only for the small diagnostic below."""
    A = [[Fraction(x) for x in row] for row in M]
    if not A:
        return 0
    r = 0
    for j in range(len(A[0])):
        i = next((i for i in range(r, len(A)) if A[i][j]), None)
        if i is None:
            continue
        A[r], A[i] = A[i], A[r]
        v = A[r][j]
        A[r] = [x/v for x in A[r]]
        for i in range(r+1, len(A)):
            v = A[i][j]
            if v:
                A[i] = [x-v*y for x,y in zip(A[i],A[r])]
        r += 1
        if r == len(A):
            break
    return r


def two_point_image(m, t, u):
    """Realized order images for n=k=2 and directions (1,j), 0<=j<m.

    Modulo relabeling, the two projected points can be ordered by a sign
    sequence with one change: x1-x2 has dot product a+b*j, choose b>0.
    t,u are the respective change thresholds in {0,...,m}; constant signs
    are included, and all tie configurations lie in closures of these cones.
    """
    M = []
    for j in range(m):
        for i in (0,1):
            # negative sign x1-x2 for j<t: the natural x order is 0,1.
            xi = i if j < t else 1-i
            yi = i if j < u else 1-i
            row = [0]*8
            row[2*xi:2*xi+2] = [1,j]
            row[4+2*yi:6+2*yi] = [-1,-j]
            M.append(row)
    return M


def diagnostic():
    checked = 0
    for m in (3,4,8,17):
        n = k = 2
        for seed in range(3):
            rows = sample(n,k,m,[0,1],a=4,rng=Random(seed+100*m))
            p,q,d,c,choices,layers,Q = parameters(n,k,m,4)
            assert len(rows) == d
            cap = 1 if p <= d else choices+layers*c
            assert all(len(row)<=cap and len({j for j,_ in row})==len(row) for row in rows)
            assert all(0<=j<p and 1<=v<=Q for row in rows for j,v in row)
            for t in range(m+1):
                for u in range(m+1):
                    M=two_point_image(m,t,u)
                    LM=[[sum(v*M[j][z] for j,v in row) for z in range(8)] for row in rows]
                    assert rank_exact(M) == rank_exact(LM), (m,seed,t,u)
                    checked += 1
        print(f"m={m}: exact realized-pattern ranks agree; coefficient cap {Q.bit_length()} bits")
    print(f"PASS: {checked} exact rational-rank comparisons (diagnostic, not universal proof)")


if __name__ == '__main__':
    diagnostic()
