#!/usr/bin/env python3
"""Exact count-vector audit for the small-contraction interval theorem.

A column block of size |S_i|+1 has identical matching neighborhoods S_i.
By Hall deficiency, rank(c)=min_I(|union S_i| + sum_{i not in I}c_i).
Flatness is tested independently by all one-column rank increments.
"""
from itertools import product, combinations
from math import comb


def audit(base, L):
    m = len(base)
    masks = range(1 << m)
    slots = [frozenset((s, j) for s in S for j in range(L)) for S in base]
    sizes = tuple(len(s) + 1 for s in slots)
    unions = {frozenset().union(*(slots[i] for i in range(m) if b >> i & 1)) for b in masks}
    joins = {U: tuple(sizes[i] if slots[i] <= U else 0 for i in range(m)) for U in unions}
    assert len(set(joins.values())) == len(unions)
    gap = min(len(S - U) for S in slots for U in unions if not S <= U)
    assert gap >= L
    # Hall formula does not assume the flat structure being checked.
    capacity = [len(frozenset().union(*(slots[i] for i in range(m) if b >> i & 1))) for b in masks]
    vectors = list(product(*(range(n + 1) for n in sizes)))
    ranks = {c: min(capacity[b] + sum(c[i] for i in range(m) if not b >> i & 1) for b in masks) for c in vectors}
    def contains(a, b): return all(x >= y for x, y in zip(a, b))
    def plus(c, i): return tuple(x + (j == i) for j, x in enumerate(c))
    def cup_counts(F, W): return tuple(x if x else y for x, y in zip(F, W))
    flats = [c for c in vectors if all(c[i] == sizes[i] or ranks[plus(c, i)] > ranks[c] for i in range(m))]
    flatset = set(flats)
    dep = [c for c in flats if ranks[c] < sum(c)]
    checked = 0
    for W in vectors:
        w = sum(W)
        if w >= gap: continue
        assert W in flatset and ranks[W] == w
        Fs = {U: cup_counts(F, W) for U, F in joins.items()}
        assert len(set(Fs.values())) == len(Fs)
        for U, F in Fs.items():
            assert F in flatset
            assert ranks[F] == len(U) + sum(W[i] for i in range(m) if not joins[U][i])
            assert sum(F) - ranks[F] == sum(joins[U]) - len(U)
        for U in unions:
            for V in unions:
                assert contains(Fs[U], Fs[V]) == (V <= U)
        atoms = [Fs[S] for S in slots]
        for G in dep:
            if not contains(G, W): continue
            inside = [i for i in range(m) if G[i] == sizes[i]]
            assert inside
            U = frozenset().union(*(slots[i] for i in inside))
            assert contains(G, Fs[U])
            assert all(contains(G, atoms[i]) for i in inside)
            if G not in Fs.values(): assert G != Fs[U]
            checked += 1
    # Check profile multiplicities by Vandermonde, not by guessing labeled subsets.
    N = sum(sizes)
    for w in range(gap):
        for U, F in joins.items():
            nF = sum(F)
            for t in range(w+1):
                observed = sum(__import__('functools').reduce(lambda a,b: a*b, (comb(n,c) for n,c in zip(sizes,W)),1) for W in vectors if sum(W)==w and sum(W[i] for i in range(m) if F[i])==t)
                expect = comb(nF,t)*comb(N-nF,w-t)
                assert observed == expect
    print('PASS', 'L=',L,'blocks=',sizes,'join flats=',len(unions),'flats=',len(flats),'dependent-flat/profile checks=',checked,'gap=',gap)
    return ranks, flatset, sizes, slots


def boundary(L):
    ranks, flats, n, slots = audit([{0,1},{0,2}], L)
    W=(0,L); F1=(n[0],0); F2=(0,n[1]); E=n
    assert W in flats and ranks[W]==L
    assert ranks[(n[0],L)]==ranks[E]==3*L
    assert F2 in flats and ranks[F2]<sum(F2)
    proper = [F for F in flats if F!=E and F[1]>=L and ranks[F]<sum(F)]
    assert F2 in proper and all(F[1]==n[1] for F in proper)
    print('PASS sharp boundary L=', L, 'proper dependent flats over W=',len(proper))


if __name__ == '__main__':
    for L in (1,2,3):
        boundary(L)
        audit([{0,1},{0,2},{0,3}],L)
        audit([{0,1,2},{0,1,3},{0,2,3}],L)
        audit([{0,1,2},{0,2,3},{0,3,4},{0,4,1}],L)
