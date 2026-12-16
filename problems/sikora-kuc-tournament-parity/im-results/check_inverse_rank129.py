"""Exact checks for the marked-pair formula and second inverse cut-rank bound."""
from fractions import Fraction
from itertools import product, combinations
from math import comb, factorial
from random import Random


def df(k):
    z = 1
    for a in range(k, 0, -2):
        z *= a
    return z


def gf_rank(rows):
    basis = {}
    for x in rows:
        while x:
            h = x.bit_length() - 1
            if h in basis:
                x ^= basis[h]
            else:
                basis[h] = x
                break
    return len(basis)


def matchings(v):
    if not v:
        yield ()
    else:
        x = v[0]
        for j in range(1, len(v)):
            for rem in matchings(v[1:j] + v[j+1:]):
                yield ((x, v[j]),) + rem


def cutrank(D, S):
    n = len(D)
    return gf_rank([D[i] & (((1 << n)-1) ^ S) for i in range(n) if S >> i & 1])


def moment(D, q):
    n = len(D)
    return sum((Fraction(1, 1 << (q * cutrank(D, S))) for S in range(1 << n)), Fraction(0)) / (1 << n)


def marked(D, q):
    n = len(D)
    total = 0
    for u in product(range(1 << q), repeat=n):
        if all(sum(((u[i] & u[j]).bit_count() & 1) for j in range(n) if D[i] >> j & 1) % 2 == 0 for i in range(n)):
            total += 1
    return Fraction(total, 1 << (q*n))


def tournament(n, r):
    A = [[0] * n for _ in range(n)]
    for i, j in combinations(range(n), 2):
        A[i][j] = r.randrange(2)
        A[j][i] = 1 ^ A[i][j]
    return A


def pair_matrix(A, P):
    m = len(P)
    return [sum((sum(A[x][y] for x in P[i] for y in P[j]) & 1) << j for j in range(m) if i != j) for i in range(m)]


def partition_moment(A, q):
    """Sum successful within-type matchings over all vertex mark partitions."""
    N = len(A)
    M = 1 << q
    z = 0
    for u in product(range(M), repeat=N):
        groups = [[x for x in range(N) if u[x] == i] for i in range(M)]
        if any(len(g) % 2 for g in groups):
            continue
        w = 1
        for i, g in enumerate(groups):
            k = sum(sum(A[x][y] for y in range(N) if (i & u[y]).bit_count() & 1) % 2 for x in g)
            if i.bit_count() & 1:
                w *= factorial(k) if k * 2 == len(g) else 0
            else:
                w *= df(k-1)*df(len(g)-k-1) if k % 2 == 0 else 0
            if not w:
                break
        z += w
    return Fraction(z, M**(N//2) * df(N-1))


def radial(n, h, x):
    def C(a, b):
        return comb(a, b) if 0 <= b <= a else 0
    return sum((Fraction((-1)**j * comb(n, j) * sum((-1)**i * C(h, i)*C(2*n-h, 2*j-i) for i in range(2*j+1)), comb(2*n, 2*j)) * x**j for j in range(n+1)), Fraction(0))


def main():
    r = Random(12956)
    counts = [0, 0, 0, 0]
    for m in range(1, 8):
        for _ in range(10):
            D = [0]*m
            for i,j in combinations(range(m), 2):
                if r.randrange(2):
                    D[i] |= 1<<j
                    D[j] |= 1<<i
            for q in range(1, min(3, 10//m)+1):
                assert moment(D, q) == marked(D, q)
                counts[0] += 1
    for m in range(1, 6):
        for _ in range(12):
            A = tournament(2*m, r)
            x = sum((moment(pair_matrix(A,P), 2) for P in matchings(tuple(range(2*m)))), Fraction(0))/df(2*m-1)
            assert Fraction(5,8)**m <= x <= 2*(2*m+1)*Fraction(5,8)**m
            counts[1] += 1
            if m <= 3 or (m == 4 and _ < 2):
                assert x == partition_moment(A, 2)
                counts[2] += 1
    for n in range(0, 23):
        for h in range(2*n+1):
            for x in [Fraction(0), Fraction(1,4), Fraction(1,2), Fraction(3,4), Fraction(1), Fraction(2)]:
                lhs = radial(n, h, x)
                rhs = sum((x**j * Fraction(comb(n,j)**2, comb(2*n,2*j)) for j in range(n+1)), Fraction(0))
                assert abs(lhs) <= rhs
                if h == n:
                    assert lhs == rhs
                if x < 1:
                    assert rhs <= 1/(1-x)
                counts[3] += 1
    print('PASS rank/mark identities=%d pooled bounds=%d vertex partitions=%d radial inequalities=%d' % tuple(counts))


if __name__ == '__main__':
    main()
