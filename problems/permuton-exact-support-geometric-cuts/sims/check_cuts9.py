"""Exact finite regression for nested Hall cuts; no external dependencies."""
from itertools import product, permutations
from random import Random


def optimum(w):
    n = len(w)
    # Subset DP: choose one allowed column per row.
    dp = {0: (0, ())}
    for i in range(n):
        nd = {}
        for mask, (v, p) in dp.items():
            for j, c in enumerate(w[i]):
                if c is None or mask >> j & 1:
                    continue
                q = mask | 1 << j
                if q not in nd or v + c > nd[q][0]:
                    nd[q] = v + c, p + (j,)
        dp = nd
    return dp.get((1 << n) - 1)


def certificate(w, value, p, K):
    n = len(w)
    a = [0] * n
    # Longest-path potentials in the no-positive-cycle exchange digraph.
    for _ in range(n - 1):
        a = [max([a[i]] + [a[j] + w[i][p[j]] - w[j][p[j]]
                            for j in range(n) if w[i][p[j]] is not None])
             for i in range(n)]
    b = [0] * n
    for j in range(n):
        b[p[j]] = a[j] - w[j][p[j]]
    assert all(0 <= z <= K * (n - 1) for z in a)
    assert all(b[j] == min(a[i] - w[i][j] for i in range(n)
                           if w[i][j] is not None) for j in range(n))
    H = 0
    for k in range(-K, max(a)):
        A = {i for i in range(n) if a[i] <= k}
        B = {j for j in range(n) if any(w[i][j] is not None and
                a[i] <= k + w[i][j] for i in range(n))}
        assert B == {j for j in range(n) if b[j] <= k}
        assert len(B) >= len(A)
        H += len(B) - len(A)
    assert H == value == sum(a) - sum(b)


def example(n):
    # Closed cells meeting diagonal or y=(1+x)/2, marked restricted graph x<=1/4.
    w = []
    for i in range(n):
        row = []
        for j in range(n):
            curve = 2*j <= n+i+1 and 2*(j+1) >= n+i
            marked = i <= n//4 and 2*j <= n+min(i+1, n//4) and 2*(j+1) >= n+i
            row.append(int(marked) if curve or abs(i-j) <= 1 else None)
        w.append(row)
    # Every edge extends to a matching by the adjacent reverse chain.
    for i in range(n):
        for j in range(n):
            if w[i][j] is None:
                continue
            p = list(range(n))
            p[i] = j
            if i < j:
                for r in range(i+1, j+1):
                    p[r] = r-1
            elif i > j:
                for r in range(j, i):
                    p[r] = r+1
            assert sorted(p) == list(range(n)) and all(w[r][p[r]] is not None for r in range(n))
    r = n//4+1
    assert all(i < r <= j for i in range(n) for j in range(n) if w[i][j] == 1)
    assert sum(w[i][j] is not None for i in range(r,n) for j in range(r)) == 1
    if n <= 16:
        v, p = optimum(w)
        assert v == 1
        certificate(w, v, p, 1)


def main():
    num = 0
    for entries in product((None, 0, 1), repeat=9):
        w = [entries[i:i+3] for i in range(0,9,3)]
        opt = optimum(w)
        if opt is None:
            continue
        v, p = opt
        assert v == max(sum(w[i][q[i]] for i in range(3)) for q in permutations(range(3))
                        if all(w[i][q[i]] is not None for i in range(3)))
        certificate(w, v, p, 1)
        num += 1
    rng = Random(93426)
    for _ in range(1000):
        n, K = rng.randrange(2, 9), rng.randrange(1, 5)
        w = [[rng.randrange(K+1) if i == j or rng.randrange(4) else None
              for j in range(n)] for i in range(n)]
        v, p = optimum(w)
        certificate(w, v, p, K)
    for n in (8,16,32,64,128,256):
        example(n)
    print(f'PASS: {num} feasible ternary 3x3 matrices; 1000 weighted matrices; 6 curve grids')

if __name__ == '__main__':
    main()
