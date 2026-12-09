"""Exact sufficient certificate for rn=arn=3 of saturated b=1 expansions.
No external libraries. A modular squarefree test is a sufficient certificate,
not a necessary condition (bad reduction primes may reject simple polynomials).
"""
from itertools import combinations
from math import isqrt

P = 1000003
assert all(P % k for k in range(2, isqrt(P) + 1))

def matmul(A, B):
    n = len(A)
    return [[sum(A[i][k] * B[k][j] for k in range(n))
             for j in range(n)] for i in range(n)]

def mul(f, g):  # descending coefficients
    h = [0] * (len(f) + len(g) - 1)
    for i, a in enumerate(f):
        for j, b in enumerate(g):
            h[i + j] += a * b
    return h

def trim(a):  # ascending coefficients
    while a and a[-1] == 0:
        a.pop()
    return a

def rem(a, b):
    a = a[:]
    inv = pow(b[-1], -1, P)
    while len(a) >= len(b):
        t = a[-1] * inv % P
        d = len(a) - len(b)
        for j, v in enumerate(b):
            a[d + j] = (a[d + j] - t * v) % P
        trim(a)
    return a

def squarefree_mod(f):  # descending coefficients
    a = trim([v % P for v in reversed(f)])
    assert len(a) == len(f)
    b = trim([i * a[i] % P for i in range(1, len(a))])
    while b:
        a, b = b, rem(a, b)
    return len(a) == 1

def check(n, r, edges, known_factors=None):
    A = [[0] * n for _ in range(n)]
    for i, j in edges:
        assert 0 <= i < j < n and A[i][j] == 0
        A[i][j] = A[j][i] = 1
    assert all(sum(row) == r for row in A)
    powers = [[[int(i == j) for j in range(n)] for i in range(n)]]
    for _ in range(n):
        powers.append(matmul(powers[-1], A))
    traces = [sum(M[i][i] for i in range(n)) for M in powers]
    chi = [1]
    for k in range(1, n + 1):
        z = -sum(chi[j] * traces[k-j] for j in range(k))
        assert z % k == 0
        chi.append(z // k)
    f = [1]
    for a in chi[1:-1]:
        f.append(a + r * f[-1])
    assert mul(f, [1, -r]) == chi
    if known_factors is not None:
        assert mul(*known_factors) == f
    def fingerprint(v):
        return tuple(sum(M[i][j] * u * w for i, u in v for j, w in v)
                     for M in powers[:n-1])
    def numerator(m):
        return [sum(f[j] * m[i-j] for j in range(i+1))
                for i in range(n-1)]
    pair = [fingerprint([(i, 1), (j, -1)])
            for i, j in combinations(range(n), 2)]
    assert len(set(pair)) == len(pair)
    assert all(squarefree_mod(numerator(m)) for m in pair)
    quad = []
    for i, j, k, l in combinations(range(n), 4):
        if sum(A[a][b] for a, b in combinations([i, j, k, l], 2)) != 2:
            continue
        for a, b, c, d in [(i,j,k,l), (i,k,j,l), (i,l,j,k)]:
            if A[a][b] and A[c][d]:
                quad.append(fingerprint([(a,1),(b,1),(c,-1),(d,-1)]))
                break
    assert len(set(quad)) == len(quad)
    for m in quad:
        g = [0] + numerator(m)
        assert squarefree_mod([2*a+b for a,b in zip(f,g)])
    print(f'PASS r={r} n={n}: {len(pair)} pair, {len(quad)} induced-2K2 contrasts; prime={P}')
    print('nonprincipal coefficients:', f)

CUBIC = [(0,2),(0,6),(0,9),(1,7),(1,8),(1,13),(2,3),(2,12),(3,4),(3,11),(4,5),(4,8),(5,7),(5,10),(6,9),(6,10),(7,12),(8,9),(10,13),(11,12),(11,13)]
QUARTIC = [(0,1),(0,2),(0,7),(0,15),(1,8),(1,12),(1,15),(2,9),(2,10),(2,14),(3,4),(3,5),(3,12),(3,13),(4,5),(4,11),(4,15),(5,7),(5,13),(6,7),(6,9),(6,11),(6,14),(7,8),(8,9),(8,10),(9,14),(10,13),(10,15),(11,12),(11,14),(12,13)]
if __name__ == '__main__':
    check(14, 3, CUBIC, ([1,-1,-4,2,3], [1,4,-4,-28,-3,61,22,-41,-17,1]))
    check(16, 4, QUARTIC)
