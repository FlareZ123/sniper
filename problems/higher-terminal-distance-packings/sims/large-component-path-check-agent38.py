#!/usr/bin/env python3
"""Finite diagnostics for the analytic large-component path theorem.
No test is used as a proof of the unbounded statements.
"""
from itertools import combinations, permutations, product
from random import Random
from math import comb


def metric(p, edges):
    c = [[0] * p for _ in range(p)]
    for (i, j), v in zip(combinations(range(p), 2), edges):
        c[i][j] = c[j][i] = v
    if any(max(c[i][j], c[i][k], c[j][k]) * 2 > c[i][j] + c[i][k] + c[j][k]
           for i, j, k in combinations(range(p), 3)):
        return None
    return c


def is_line(c):
    p = len(c)
    a, b = max(combinations(range(p), 2), key=lambda ij: c[ij[0]][ij[1]])
    return all(c[i][j] == abs(c[a][i] - c[a][j])
               for i, j in combinations(range(p), 2))


def min_bad(c):
    # Any selected shortest path gives a chain of between-labels.  The
    # longest possible chain gives the fewest omitted triples for this pair.
    p = len(c)
    good = 0
    for a, b in combinations(range(p), 2):
        between = sorted((i for i in range(p) if i not in (a, b)
                          and c[a][i] + c[i][b] == c[a][b]), key=lambda i: c[a][i])
        dp = {}
        for i in between:
            dp[i] = 1 + max((dp[j] for j in dp if c[a][j] + c[j][i] == c[a][i]), default=0)
        good += max(dp.values(), default=0)
    return comb(p, 3) - good


def strict_count(c):
    return sum(2 * max(c[i][j], c[i][k], c[j][k]) < c[i][j] + c[i][k] + c[j][k]
               for i, j, k in combinations(range(len(c)), 3))


def scan(p, D):
    n = nonline = 0
    low = comb(p, 3)
    strict_free = 0
    for vals in product(range(1, D + 1), repeat=comb(p, 2)):
        c = metric(p, vals)
        if c is None:
            continue
        n += 1
        if is_line(c):
            assert min_bad(c) == 0
            continue
        nonline += 1
        b = min_bad(c)
        low = min(low, b)
        assert b >= max(1, p - 3), (c, b)
        if not strict_count(c):
            strict_free += 1
            assert p == 4 and b >= 2, (c, b)
    print(f'p={p}, D={D}: metrics={n}, nonlinear={nonline}, min_bad={low}, strict_free_nonlinear={strict_free}')


def path_dp(x, s):
    p = len(x)
    full = (1 << p) - 1
    mass = [0] * (full + 1)
    f = [0] * (full + 1)
    P = [0] * (full + 1)
    r = sum(x)
    for U in range(1, full + 1):
        low = U & -U
        mass[U] = mass[U ^ low] + x[low.bit_length() - 1]
        P[U] = mass[U] * (r - mass[U])
        f[U] = P[U] + max(f[U ^ (1 << i)] for i in range(p) if U >> i & 1)
    C = max(P)
    L = max(f[U] + f[full ^ U] + (s - p) * P[U] for U in range(1, full))
    K = min(p * C - f[U] - f[full ^ U] for U in range(1, full) if P[U] == C)
    return L, C, K


def path_brute(x, s):
    p = len(x)
    r = sum(x)
    best = -1
    for order in permutations(x):
        mass = 0
        cuts = []
        for a in order[:-1]:
            mass += a
            cuts.append(mass * (r - mass))
        best = max(best, sum(cuts) + (s-p+1)*max(cuts))
    return best


def main():
    for p,D in [(3,6),(4,5),(5,3),(6,2)]:
        scan(p,D)
    rng = Random(3812026)
    n=0
    for p in range(3,9):
        for _ in range(30):
            x=[rng.randrange(1,15) for _ in range(p)]
            s=rng.randrange(p-1,p+15)
            L,C,K=path_dp(x,s)
            assert L == path_brute(x,s)
            assert 0 <= s*C-L <= K
            assert path_dp(x,p+K)[0] == (p+K)*C-K
            n+=1
    print(f'{n} exact path-DP / permutation / eventual-affine comparisons passed')
    for p in range(3,21):
        m=p*p//4
        A=(p**3-p)//6
        B=max(1,p-3)
        threshold=1+((p-1)*m-A+B-1)//B
        print(f'p={p}, equal-size sufficient t={threshold}')


if __name__ == '__main__':
    main()
