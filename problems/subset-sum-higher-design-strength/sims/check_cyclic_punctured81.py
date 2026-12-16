#!/usr/bin/env python3
"""Exact checks for the odd cyclic punctured-pair Fourier proof (A81).
Only integers; literal group-ring DP is independent of the moment formulas.
The finite checks are not the universal proof.
"""
from math import gcd, comb


def divisors(n):
    return [d for d in range(1, n+1) if n % d == 0]


def mobius(n):
    v = 1
    p = 2
    while p*p <= n:
        if n % p == 0:
            n //= p
            v = -v
            if n % p == 0:
                return 0
        p += 1
    return -v if n > 1 else v


def ramanujan(n, x):
    return sum(d * mobius(n//d) for d in divisors(gcd(n, x)))


def coeff(n, d, k, x):
    if d == 1 or d > k or n % d:
        return 0
    s = k//d
    return (-1)**(k+s-1) * ramanujan(d, x) * comb(n//d-3, s-1)


def F(n, k, x, a):
    order = n//gcd(n, a)
    return n*sum(coeff(n, d, k, x) for d in divisors(n) if d % order == 0)


def carry_count(n, k, a):
    return sum(0 < (a*t) % n < t for t in range(1, k+1) if gcd(t, n) == 1)


def group_ring(n):
    K = (n-1)//2
    tab = [[0]*n for _ in range(K+1)]
    tab[0][0] = 1
    for a in range(1, n):
        for j in range(K, 0, -1):
            prev, cur = tab[j-1], tab[j]
            for s in range(n):
                cur[(s+a) % n] += prev[s]
    return tab


def remove(tab, a, n, K):
    ex = [tab[0][:]]
    for j in range(1, K+1):
        ex.append([tab[j][s] - ex[j-1][(s-a) % n] for s in range(n)])
    return ex


def pairs(n, tab):
    K = (n-1)//2
    for u in range(1, n-1):
        t = remove(tab, u, n, K-2)
        for v in range(u+1, n):
            e = remove(t, v, n, K-2)
            # Pair count at (k,x) is e[k-2][x-u-v].
            yield u, v, e


def x_reps(n):
    return [d % n for d in divisors(n)]


def check_literal_averages(n):
    K = (n-1)//2
    phi = ramanujan(n, 0)
    rc = [ramanujan(n, x) for x in range(n)]
    pars = [(k, x) for k in range(2, K+1) for x in x_reps(n)]
    sums = [[0]*len(pars) for _ in range(2, n)]
    for u, v, e in pairs(n, group_ring(n)):
        def wd(a, b):
            return (rc[a*(u-v) % n] + rc[b*(u-v) % n]
                    - rc[(a*u-b*v) % n] - rc[(b*u-a*v) % n])
        base = wd(2, 1)
        weights = [2*(wd(a, a-1)-base) for a in range(2, n)]
        for ai, weight in enumerate(weights):
            if not weight:
                continue
            for j, (k, x) in enumerate(pars):
                sums[ai][j] += weight*e[k-2][(x-u-v) % n]
    for a in range(2, n):
        for j, (k, x) in enumerate(pars):
            rhs = (phi*(F(n, k, x, a)+F(n, k, x, a-1))
                   - 2*n*(-1)**k*ramanujan(n, x)*carry_count(n, k, a))
            assert sums[a-2][j] == rhs, (n, k, x, a, sums[a-2][j], rhs)
    # The half-unit pair has both orders n and has one carry per even unit.
    a = (n+1)//2
    for j, (k, x) in enumerate(pars):
        U = sum(gcd(i, n)==1 for i in range(1, k//2+1))
        assert sums[a-2][j] == -2*n*(-1)**k*U*ramanujan(n, x)
    return (n-2)*len(pars)


def check_all_literal(n):
    K = (n-1)//2
    pars = [(k, x) for k in range(2, K+1) for x in x_reps(n)]
    pending = set(pars)
    reference = None
    for u, v, e in pairs(n, group_ring(n)):
        cur = {p:e[p[0]-2][(p[1]-u-v) % n] for p in pending}
        if reference is None:
            reference = cur
            continue
        pending = {p for p in pending if cur[p] == reference[p]}
        if not pending:
            break
    assert not pending, (n, pending)
    return len(pars)


def check_large_moments(n):
    p = next(d for d in divisors(n) if d > 1)
    phi = ramanujan(n, 0)
    checked = 0
    for k in range(max(2, p), (n-1)//2+1):
        for x in x_reps(n):
            if ramanujan(n, x):
                continue
            assert coeff(n, p, k, x) != 0
            # Find a literal adjacent average witness by walking F.
            fprev = F(n, k, x, 1)
            assert fprev == 0
            found = False
            for a in range(2, n):
                f = F(n, k, x, a)
                if phi*(f+fprev):
                    found = True
                    break
                fprev = f
            assert found, (n, k, x)
            checked += 1
    return checked


def main():
    literal_avg = sum(check_literal_averages(n) for n in range(5, 32, 2))
    literal_all = sum(check_all_literal(n) for n in range(5, 102, 2))
    moments = sum(check_large_moments(n) for n in (27,45,49,81,99,125,147,175,225,243,315,441,625,729,945))
    print(f'PASS: {literal_avg} exact averaged literal contrasts; {literal_all} literal nonuniform pair tables; {moments} zero-Ramanujan adjacent witnesses')


if __name__ == '__main__':
    main()
