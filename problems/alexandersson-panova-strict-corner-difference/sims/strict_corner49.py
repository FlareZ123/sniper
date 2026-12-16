"""Exact finite LLT elementary expansions: no floating point or fixed-width arithmetic.

Source: circular area sequences and absent strict corners, AP 1705.10353v2.
The two fixed examples contrast negative and positive literal differences on
uniform powers of the directed cycle. This is finite evidence, not an all-n
classification. Run with Python 3.10+ and no third-party packages.
"""
from fractions import Fraction
from functools import lru_cache
from itertools import combinations
from math import comb


def partitions(n, upper=None):
    if n == 0:
        yield ()
    else:
        for k in range(min(n, n if upper is None else upper), 0, -1):
            for tail in partitions(n-k, k):
                yield (k,) + tail


def words(multiplicities):
    """Exactly one word with each prescribed vector of color multiplicities."""
    counts = list(multiplicities)
    f = [0]*sum(counts)

    def visit(i):
        if i == len(f):
            yield tuple(f)
            return
        for c in range(len(counts)):
            if counts[c]:
                counts[c] -= 1
                f[i] = c
                yield from visit(i+1)
                counts[c] += 1

    yield from visit(0)


@lru_cache(None)
def elementary_monomial(lam, mu):
    """Coefficient of x_1^lam[0] ... in product of e_{mu[j]}."""
    if not mu:
        return int(not any(lam))
    ans = 0
    for subset in combinations([i for i, c in enumerate(lam) if c], mu[0]):
        new = list(lam)
        for i in subset:
            new[i] -= 1
        ans += elementary_monomial(tuple(sorted(new, reverse=True)), mu[1:])
    return ans


def elementary_solve(A, M):
    """Exact Gauss-Jordan on [A|M] over Q, certify integral solution."""
    n, d = len(A), len(M[0])
    a = [[Fraction(x) for x in A[i]+M[i]] for i in range(n)]
    for i in range(n):
        p = next(j for j in range(i,n) if a[j][i])
        a[p], a[i] = a[i], a[p]
        v = a[i][i]
        a[i] = [x/v for x in a[i]]
        for j in range(n):
            if j != i and a[j][i]:
                v = a[j][i]
                a[j] = [x-v*y for x,y in zip(a[j], a[i])]
    result = [[int(x) for x in a[i][n:]] for i in range(n)]
    assert all(x.denominator == 1 for row in a for x in row[n:])
    assert all(sum(A[i][k]*result[k][j] for k in range(n)) == M[i][j]
               for i in range(n) for j in range(d))
    return result


def exact_difference(n, r, tails):
    assert 1 <= r < n-1
    E = [(i,(i+j)%n) for i in range(n) for j in range(1,r+1)]
    S = [(i,(i+r+1)%n) for i in tails]
    assert len(S) == len(set(S))
    assert all((u,v) not in E and (u,(v-1)%n) in E and ((u+1)%n,v) in E for u,v in S)
    k = len(S)
    # Regular outdegree upper bound, attained by natural ordering. Ties cannot
    # increase the maximum (refine to distinct colors).
    top = n*r-r*(r+1)//2
    P = list(partitions(n))
    U, H = [], []
    for lam in P:
        u, h = [0]*(top+k+1), [0]*(top+k+1)
        for f in words(lam):
            a = sum(f[x] < f[y] for x,y in E)
            assert a <= top
            for j in range(a+1):
                u[j] += comb(a,j)
            if all(f[x] < f[y] for x,y in S):
                for j in range(a+1):
                    h[j+k] += comb(a,j)
        U.append(u)
        H.append(h)
    M = [[a-b for a,b in zip(u,h)] for u,h in zip(U,H)]
    A = [[elementary_monomial(lam,mu) for mu in P] for lam in P]
    D = elementary_solve(A,M)
    return P, U, H, M, D


def main():
    p,u,h,m,d = exact_difference(6,3,[0,2])
    squarefree = p.index((1,)*6)
    assert u[squarefree][12] == 6 and h[squarefree][12] == 12
    assert all(x == 0 for x in h[squarefree][13:])
    assert d[p.index((6,))][10] == -30
    print('n=6,r=3,S tails 0,2: both top degrees 12; squarefree top 6-12=-6; e6 q^10=-30')
    p,u,h,m,d = exact_difference(7,3,[0,1,3,4])
    assert any(h[-1])
    assert all(x >= 0 for row in d for x in row)
    assert d[p.index((7,))][15] == 4
    assert sum(1 for row in d for x in row if x) == 97
    print('n=7,r=3,S tails 0,1,3,4: e-positive; all 15 elementary rows verified')
    print('e_7 coefficient vector:',d[p.index((7,))])


if __name__ == '__main__':
    main()
