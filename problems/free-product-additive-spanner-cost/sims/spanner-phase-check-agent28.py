#!/usr/bin/env python3
"""Finite exact tests of the maximal-word phase decomposition (not the proof)."""
from itertools import product
from math import gcd
from random import Random


def words(n, a=1):
    return {tuple((a if j % 2 == 0 else 3-a)*s for j, s in enumerate(z))
            for z in product((-1, 1), repeat=n)}


def inv(w):
    return tuple(-x for x in reversed(w))


def splits(M, r):
    return {x[:r] for x in M}, {x[r:] for x in M}


def cross(M, N, r):
    _, Q = splits(M, r)
    P, _ = splits(N, r)
    return {q+p for q in Q for p in P}


def join(*sets):
    return {sum(z, ()) for z in product(*sets)}


def subsets(X):
    X = sorted(X)
    for bits in range(1, 1 << len(X)):
        yield {w for i, w in enumerate(X) if bits >> i & 1}


def invsets(X):
    orbits = {tuple(sorted((w, inv(w)))) for w in X}
    for parts in subsets(orbits):
        yield {w for part in parts for w in part}


def even(M, n):
    N = {inv(w) for w in M}
    R = {r for r in range(n) if cross(M, M, r) <= (N if r % 2 else M)}
    d = n
    for r in R:
        if r % 2 == 0:
            d = gcd(d, r)
    k = n // d
    E = set(range(0, n, d))
    assert R & set(range(0, n, 2)) == E
    U = {w[:d] for w in M}
    assert M == join(*([U]*k))
    O = R-E
    if O:
        r = min(O)
        assert O == {(r+e) % n for e in E}
        p, q = splits(U, r % d)
        assert p == {inv(w) for w in p} and q == {inv(w) for w in q}
        assert len(U) >= 4
    assert len(R) == k*(2 if O else 1)
    if len(M) >= 2:
        assert len(M) >= 2*len(R)
    for r in R:
        assert cross(M, M, r) == (N if r % 2 else M)


def odd(A, B, n):
    R = {r for r in range(n)
         if cross(A, B, r) <= (B if r % 2 else A)
         and cross(B, A, r) <= (A if r % 2 else B)}
    m = n
    for r in R:
        m = gcd(m, r)
    k = n // m
    assert R == set(range(0, n, m)) and k % 2 == 1
    U, V = {w[:m] for w in A}, {w[:m] for w in B}
    assert U == {inv(w) for w in U} and V == {inv(w) for w in V}
    assert A == join(*[U if j % 2 == 0 else V for j in range(k)])
    assert B == join(*[V if j % 2 == 0 else U for j in range(k)])
    assert len(A)+len(B) >= 4*len(R)
    for r in R:
        assert cross(A, B, r) == (B if r % 2 else A)
        assert cross(B, A, r) == (A if r % 2 else B)


def main():
    ne = no = 0
    for n in (2, 4):
        for M in subsets(words(n)):
            even(M, n)
            ne += 1
    for n in (1, 3):
        for A, B in product(invsets(words(n, 1)), invsets(words(n, 2))):
            odd(A, B, n)
            no += 1
    rng = Random(281202)
    for n in (6, 8, 10):
        W = sorted(words(n))
        for _ in range(120):
            even(set(rng.sample(W, rng.randint(1, min(32, len(W))))), n)
            ne += 1
        # All singleton/doubleton bases repeated at every proper even divisor.
        for d in range(2, n, 2):
            if n % d:
                continue
            D = sorted(words(d))
            for _ in range(35):
                U = set(rng.sample(D, rng.randint(1, 2)))
                even(join(*([U]*(n//d))), n)
                ne += 1
    for n in (5, 7, 9):
        WA, WB = sorted(words(n, 1)), sorted(words(n, 2))
        for _ in range(80):
            A0 = set(rng.sample(WA, rng.randint(1, 12)))
            B0 = set(rng.sample(WB, rng.randint(1, 12)))
            odd(A0 | {inv(w) for w in A0}, B0 | {inv(w) for w in B0}, n)
            no += 1
    U, V = words(1, 1), words(1, 2)
    for n in (3, 5, 7, 9):
        odd(join(*[U if j % 2 == 0 else V for j in range(n)]),
            join(*[V if j % 2 == 0 else U for j in range(n)]), n)
        no += 1
    print(f'PASS even {ne:,}; odd {no:,}; seed 281202')


if __name__ == '__main__':
    main()
