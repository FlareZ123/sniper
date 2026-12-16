#!/usr/bin/env python3
"""Exact diagnostic of the antichain-rigidity operator identities.

No numerical or finite-dimensional result is a premise of the analytic proof.
Uses only Python's standard library. The Boolean test dimension is five;
its purpose is to detect sign, adjoint, and tensor-convention mistakes.
"""

from itertools import product


def mm(a, b):
    n = len(a)
    return [[sum(a[i][r] * b[r][j] for r in range(n))
             for j in range(n)] for i in range(n)]


def add(a, b, sign=1):
    return [[x + sign*y for x, y in zip(ra, rb)]
            for ra, rb in zip(a, b)]


def tr(a):
    return [list(row) for row in zip(*a)]


def mv(a, v):
    return [sum(x*y for x, y in zip(row, v)) for row in a]


def dot(u, v):
    return sum(x*y for x, y in zip(u, v))


def main():
    for n in (1, 3, 5):
        N = 1 << n
        I = [[int(i == j) for j in range(N)] for i in range(N)]
        L = [[int(j & i == j) for j in range(N)] for i in range(N)]
        Q = [[((-1)**j.bit_count() if i ^ j == N-1 else 0)
              for j in range(N)] for i in range(N)]
        A = add(L, I, -1)
        B = add(A, Q, -1)
        A2 = mm(A, A)
        A3 = mm(A, A2)
        assert add(mm(mm(L, Q), L), tr(L)) == [[0]*N for _ in range(N)]
        assert add(A2, tr(A)) == mm(mm(L, add(I, Q, -1)), B)
        assert all(A3[i][j] == 0 for i in range(N) for j in range(N)
                   if not (j & i == j and i.bit_count()-j.bit_count() >= 3))

        # A nonzero primitive vector: alternating choices from h disjoint
        # coordinate pairs, with the final coordinate unused.
        h = n // 2
        f = [0]*N
        for choices in product((0, 1), repeat=h):
            mask = sum(1 << (2*i+c) for i, c in enumerate(choices))
            f[mask] = (-1)**sum(choices)
        assert mv(B, f) == [0]*N
        assert mv(A2, f) == [0]*N
        assert dot(mv(A3, f), f) == -dot(mv(A2, f), mv(A2, f)) == 0

        # A deliberately mixed-rank antichain, with arbitrary signed
        # coefficients; cubic orthogonality does not require the kernel.
        if n >= 3:
            support = [1] + [i for i in range(N) if i & 1 == 0 and i.bit_count() == n-2]
            g = [0]*N
            for j, mask in enumerate(support):
                g[mask] = (-1)**j*(j+1)
            assert dot(mv(A3, g), g) == 0
        print(f'n={n}: tensor identity, exact factorization, cubic support, and primitive PASS')
    print('PASS: exact operator diagnostic; analytic theorem has no finite computation premise')


if __name__ == '__main__':
    main()
