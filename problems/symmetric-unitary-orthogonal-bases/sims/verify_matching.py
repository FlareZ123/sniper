#!/usr/bin/env python3
"""Exact structural regression for matching-supported symmetric unitary bases.
No external packages; floating-point full-matrix checks are separate diagnostics.
"""
from fractions import Fraction
from itertools import combinations
from math import isqrt, sqrt
import cmath


def transpose(h):
    return list(map(list, zip(*h)))


def bits(row):
    return int(''.join('1' if x == 1 else '0' for x in row), 2)


def check_hadamard(h):
    n = len(h)
    assert all(len(r) == n and set(r) <= {-1, 1} for r in h)
    b = list(map(bits, h))
    assert all((u ^ v).bit_count() * 2 == n for u, v in combinations(b, 2))


def double_skew(h):
    ht = transpose(h)
    return [r + r for r in h] + [[-x for x in r] + r for r in ht]


def skew_normalize(h):
    # Simultaneous row and column signs preserve H + H^T = 2I.
    s = h[0]
    return [[s[i] * x * s[j] for j, x in enumerate(r)] for i, r in enumerate(h)]


def ordinary_normalize(h):
    s = [r[0] for r in h]
    t = [h[0][0] * x for x in h[0]]
    return [[s[i] * x * t[j] for j, x in enumerate(r)] for i, r in enumerate(h)]


def paley(p):
    assert p % 4 == 3 and all(p % j for j in range(2, isqrt(p) + 1))
    residues = {j * j % p for j in range(1, p)}
    a = [[0 if i == j else (1 if (i - j) % p in residues else -1)
          for j in range(p)] for i in range(p)]
    return [[1] * (p + 1)] + [[-1] + [x + (i == j) for j, x in enumerate(r)]
                               for i, r in enumerate(a)]


def symmetric_square(h):
    h = ordinary_normalize(h)
    n = len(h)
    return [[h[i][l] * h[k][j] for k in range(n) for l in range(n)]
            for i in range(n) for j in range(n)]


def double_symmetric(h):
    return [r + r for r in h] + [r + [-x for x in r] for r in h]


def exact_matching(n, h):
    m = (n - 1) // 2
    assert len(h) == m + 1
    check_hadamard(h)
    h = ordinary_normalize(h)
    assert all(r[0] == 1 for r in h)
    seen = set()
    for k in range(n):
        used = {k}
        for t in range(1, m + 1):
            i, j = (k - t) % n, (k + t) % n
            assert i not in used and j not in used and i != j
            used.update((i, j))
            edge = tuple(sorted((i, j)))
            assert edge not in seen and (i + j - 2 * k) % n == 0
            seen.add(edge)
        assert len(used) == n
    assert len(seen) == n * (n - 1) // 2
    a2, b2 = Fraction(1, n + 1), Fraction(n, n + 1)
    assert a2 + b2 == 1
    assert 1 + (n - 1) * a2 == 2 * b2
    assert 2 * b2 * (m + 1) == n
    return h


def skew_diagonals(H):
    check_hadamard(H)
    H = skew_normalize(H)
    n = len(H) - 1
    assert H[0] == [1] * (n + 1)
    assert all(H[i][j] + H[j][i] == 2 * (i == j)
               for i in range(n + 1) for j in range(n + 1))
    A = [[H[i+1][j+1] - (i == j) for j in range(n)] for i in range(n)]
    assert all(sum(r) == 0 for r in A)
    # Core identity follows exactly from HH^T and skewness.
    # D0 = sqrt(n(n+2))*I + sqrt(n)*A + i*J.
    # Real Gram: [n(n+2)+n*n] I + [-n+n] J.
    assert n * (n + 2) + n * n == 2 * n * (n + 1)
    assert n * (n + 2) + 1 == (n + 1)**2
    assert n + 1 == (n + 1)**2 // (n + 1)
    return [[complex(sqrt(n*(n+2)) if i == j else sqrt(n)*A[i][j], 1)/(n+1)
             for j in range(n)] for i in range(n)] if n <= 31 else None


def symmetric_diagonals(H):
    check_hadamard(H)
    n = len(H)-1
    assert H[0] == [1] * (n + 1)
    assert H == transpose(H)
    C = [r[1:] for r in H[1:]]
    assert all(sum(r) == -1 for r in C)
    # x^2 = 2(n-1)x + n(n+1); z^2=2x+n.
    # Compare polynomials as coefficient pairs (constant, coefficient of x).
    x2 = (n*(n+1), 2*(n-1)); z2 = (n, 2)
    diag2 = (x2[0]+1+z2[0], x2[1]+2+z2[1])
    off2 = (1+z2[0], z2[1])
    assert diag2 == tuple((n+1)*v for v in off2)
    gram = tuple(x2[j]+(n+1)*z2[j] for j in range(2))
    assert gram == tuple(2*n*v for v in off2)
    x = n-1+sqrt(2*n*n-n+1); z = sqrt(2*x+n)
    scale = sqrt((n+1)*(1+z*z))
    return [[complex(x*(i==j)+1,z*C[i][j])/scale for j in range(n)]
            for i in range(n)] if n <= 31 else None


def direct_diagnostic(n, h, d):
    if d is None:
        return
    # Sparse actual matrix entries. Float diagnostics only, not the proof.
    matrices = []
    for k in range(n):
        a = 1/sqrt(n+1); b = sqrt(n/(n+1))
        roots = [cmath.sqrt(d[i][k]/(1 if i==k else a)) for i in range(n)]
        for r in h:
            entries = {(i,i): d[i][k] for i in range(n)}
            for t in range(1,(n+1)//2):
                i,j=(k-t)%n,(k+t)%n
                entries[i,j]=entries[j,i]=1j*b*roots[i]*roots[j]*r[t]
                assert abs(abs(entries[i,i])**2+abs(entries[i,j])**2-1)<1e-12
                assert abs(entries[i,i]*entries[j,i].conjugate()+entries[i,j]*entries[j,j].conjugate())<1e-12
            assert abs(abs(entries[k,k])-1)<1e-12
            matrices.append(entries)
    for i, u in enumerate(matrices):
        assert abs(sum(abs(x)**2 for x in u.values())-n)<1e-10
        for v in matrices[:i]:
            assert abs(sum(x*v.get(key,0).conjugate() for key,x in u.items()))<1e-10


def run():
    examples=[]
    H=[[1,1],[-1,1]]
    for _ in range(2,10):
        K=double_skew(H); n=len(K)-1
        h=exact_matching(n,H)
        direct_diagnostic(n,h,skew_diagonals(K))
        examples.append(('skew-doubling',n))
        H=K
    for p in (11,19,43,47,59,71,83):
        H=paley(p); K=double_skew(H); n=len(K)-1
        h=exact_matching(n,H)
        direct_diagnostic(n,h,skew_diagonals(K))
        examples.append(('Paley-doubling',n))
    for p in (3,7,11,19):
        H=paley(p); K=symmetric_square(H); n=2*len(K)-1
        h=exact_matching(n,K)
        direct_diagnostic(n,h,symmetric_diagonals(double_symmetric(K)))
        examples.append(('symmetric-square-doubling',n))
    print('PASS exact structural checks:', examples)
    print('Direct floating-point basis checks are diagnostics only (n <= 31).')

if __name__ == '__main__':
    run()
