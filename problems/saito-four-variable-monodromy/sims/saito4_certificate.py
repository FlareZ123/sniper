#!/usr/bin/env python3
"""Exact certificate for the four-variable maximal-prime-order theorem.
No external libraries; Python 3.10+; no bounded search in exponent values.
All polynomial coefficients, determinant operations and translations are integers.
"""
from collections import Counter
from functools import lru_cache
from itertools import combinations, permutations, product
from math import comb, prod

N = 4
ZERO = (0,) * N
ONE = {ZERO: 1}
PRIMES = (2, 3, 5, 7, 11, 13)
PERMS = tuple(permutations(range(N)))


def add(a, b, scale=1):
    out = a.copy()
    for e, v in b.items():
        out[e] = out.get(e, 0) + scale * v
        if not out[e]:
            del out[e]
    return out


def mul(a, b):
    out = {}
    for e, v in a.items():
        for f, u in b.items():
            g = tuple(x + y for x, y in zip(e, f))
            out[g] = out.get(g, 0) + v * u
    return {e: v for e, v in out.items() if v}


def power(a, k):
    out = ONE
    for _ in range(k):
        out = mul(out, a)
    return out


def var(i):
    return {tuple(int(j == i) for j in range(N)): 1}


def det(M):
    out = {}
    for p in PERMS:
        sign = (-1) ** sum(p[i] > p[j] for i in range(N) for j in range(i + 1, N))
        z = ONE
        for i in range(N):
            z = mul(z, M[i][p[i]])
        out = add(out, z, sign)
    return out


def cramer(f):
    M = [[{} for j in range(N)] for i in range(N)]
    for i, j in enumerate(f):
        M[i][i] = var(i)
        M[i][j] = add(M[i][j], ONE)
    D = det(M)
    nums = []
    for j in range(N):
        nums.append(det([[ONE if k == j else M[i][k] for k in range(N)] for i in range(N)]))
    return D, nums


def canon(f):
    # p maps old labels to new labels; p o f o p^{-1}.
    return min(tuple(p[f[p.index(i)]] for i in range(N)) for p in PERMS)


def antichains():
    # There are 15 nonempty subsets of four vertices. Enumerate all nonempty
    # families and retain precisely the inclusion-antichains.
    for code in range(1, 1 << ((1 << N) - 1)):
        H = tuple(e for e in range(1, 1 << N) if (code >> (e - 1)) & 1)
        if all((e & f) not in (e, f) for e, f in combinations(H, 2)):
            yield H


def compatible(f, H):
    # If j=f(i) belongs to a maximal-prime support, so must i.
    return all(not (E >> j & 1) or (E >> i & 1) for E in H for i, j in enumerate(f))


@lru_cache(None)
def prime_permutations(k):
    return tuple(permutations(PRIMES[:k]))


def lower_bounds(f, H):
    out = set()
    assert len(H) <= len(PRIMES)
    for pp in prime_permutations(len(H)):
        L = []
        for i, j in enumerate(f):
            if i == j:
                P = prod(p for p, E in zip(pp, H) if E >> i & 1)
                L.append(max(2, P - 1))
            else:
                P = prod(p for p, E in zip(pp, H) if E >> i & 1 and not (E >> j & 1))
                L.append(max(2, P))
        out.add(tuple(L))
    # Every discarded box lies in a retained box (componentwise smaller L).
    keep = []
    for L in sorted(out, key=lambda x: (sum(x), x)):
        if not any(all(a <= b for a, b in zip(K, L)) for K in keep):
            keep.append(L)
    return keep


def translated(P, L):
    # P(a) becomes P(L+b). Exact multivariate binomial theorem.
    out = P
    for i, l in enumerate(L):
        q = {}
        for e, v in out.items():
            m = e[i]
            for k in range(m + 1):
                E = e[:i] + (k,) + e[i + 1:]
                q[E] = q.get(E, 0) + v * comb(m, k) * l ** (m - k)
        out = {e: v for e, v in q.items() if v}
    return out


def main():
    maps = sorted({canon(f) for f in product(range(N), repeat=N)})
    Hs = tuple(antichains())
    assert len(maps) == 19 and len(Hs) == 166
    exceptional = ((0, 0, 2, 2), (3, 10, 12))
    count = Counter()
    zeros = []
    for f in maps:
        D, nums = cramer(f)
        # D>0 on a>=2 follows independently from diagonal dominance.
        assert translated(D, (2,) * N).get(ZERO, 0) > 0
        terms = []
        for T in range(1 << N):
            z = power(D, N - T.bit_count())
            for i in range(N):
                if T >> i & 1:
                    z = mul(z, nums[i])
            terms.append(z)
        for H in Hs:
            if not compatible(f, H):
                continue
            P = {}
            for T in range(1 << N):
                if not any((T & E) == E for E in H):
                    P = add(P, terms[T], (-1) ** T.bit_count())
            count['compatible pairs'] += 1
            if (f, H) == exceptional:
                factor = add(add(mul(var(1), var(3)), var(1), -1), var(3), -1)
                expected = mul(mul(mul(power(D, 3), var(0)), var(2)), factor)
                assert P == expected
            for L in lower_bounds(f, H):
                count['boxes'] += 1
                Q = translated(P, L)
                assert all(v >= 0 for v in Q.values()), (f, H, L)
                if Q.get(ZERO, 0) > 0:
                    count['strict'] += 1
                else:
                    assert (f, H) == exceptional, (f, H, L)
                    zeros.append(L)
                    count['exceptional'] += 1
    assert count['boxes'] == 2608
    assert count['strict'] == 2606
    assert count['exceptional'] == 2
    assert sorted(zeros) == [(2, 2, 4, 2), (4, 2, 2, 2)]
    print(dict(count))
    print('exceptional lower bounds:', sorted(zeros))
    print('PASS: all exponent boxes, with symbolic equality classification')


if __name__ == '__main__':
    main()
