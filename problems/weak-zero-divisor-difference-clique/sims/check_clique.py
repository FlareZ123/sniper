#!/usr/bin/env python3
"""Independent maximal-clique census, plus constructive proper-color checks.
Python 3 standard library only.  The proof is general; this is a finite diagnostic.
"""
from itertools import product, combinations_with_replacement
from math import prod
import random


def data(a):
    n = len(a)
    U = (1 << n) - 1
    weight = {s: prod(a[i] for i in range(n) if s >> i & 1)
              for s in range(1, U)}
    caps = {s: 1 if s.bit_count() == n - 1 else w for s, w in weight.items()}
    return n, U, weight, caps


def formula(a):
    n, U, w, cap = data(a)
    mids = [s for s in w if 2 <= s.bit_count() <= n - 2]
    pairs = [(s, U ^ s) for s in mids if s < (U ^ s)]
    M = n + sum(max(w[s], w[t]) for s, t in pairs)
    S = [sum(v for s, v in cap.items() if s >> i & 1) for i in range(n)]
    return max([M] + S), M, S, pairs


def witness(a):
    n, U, w, cap = data(a)
    opt, M, S, pairs = formula(a)
    if max(S) >= M:
        i = S.index(max(S))
        chosen = [s for s in w if s >> i & 1]
    else:
        def rank(s):
            return w[s], s.bit_count(), s & 1
        chosen = [max(p, key=rank) for p in pairs]
        chosen += [U ^ (1 << i) for i in range(n)]
    assert sum(cap[s] for s in chosen) == opt
    assert all(s & t for j, s in enumerate(chosen) for t in chosen[:j])
    return opt


def maximal_cliques(n):
    """Bron-Kerbosch maximal clique enumeration on literal support intersections."""
    U = (1 << n) - 1
    vertices = set(range(1, U))
    adj = {s: {t for t in vertices if s != t and s & t} for s in vertices}
    def visit(R, P, X):
        if not P and not X:
            yield R
            return
        p = max(P | X, key=lambda x: len(P & adj[x]))
        for v in sorted(P - adj[p]):
            yield from visit(R + (v,), P & adj[v], X & adj[v])
            P.remove(v)
            X.add(v)
    return list(visit((), vertices.copy(), set()))


def compressed_color(a):
    """Color slots represented by covered-coordinate mask, multiplicity.
    Build the actual middle-pair and coatom coloring; add singleton copies
    independently to available colors, because distinct singletons are disjoint.
    """
    n, U, w, cap = data(a)
    opt, M, S, pairs = formula(a)
    slots = []
    for s, t in pairs:
        lo = min(w[s], w[t]); hi = max(w[s], w[t])
        if lo:
            slots.append((U, lo))  # pair complementary support copies
        if hi > lo:
            slots.append((s if w[s] > w[t] else t, hi - lo))
    for i in range(n):
        slots.append((U ^ (1 << i), 1))
    assert sum(k for m, k in slots) == M
    if opt > M:
        slots.append((0, opt - M))
    for i in range(n):
        need = a[i]; new = []
        assert sum(k for m, k in slots if not (m >> i & 1)) >= need
        for m, k in slots:
            take = min(need, k) if not (m >> i & 1) else 0
            if take:
                new.append((m | (1 << i), take)); need -= take
            if k > take:
                new.append((m, k - take))
        assert need == 0
        slots = new
    assert sum(k for m, k in slots) == opt
    return opt


def literal_color(a):
    n, U, w, cap = data(a)
    opt, M, S, pairs = formula(a)
    # Vertex labels (support, copy index); coatom copies share a color.
    colors = []
    for s, t in pairs:
        for j in range(max(w[s], w[t])):
            colors.append([(v, j) for v in (s, t) if j < w[v]])
    for i in range(n):
        s = U ^ (1 << i)
        colors.append([(s, j) for j in range(w[s])])
    colors += [[] for _ in range(opt - M)]
    for i in range(n):
        s = 1 << i
        ix = [k for k, C in enumerate(colors) if all(not (v & s) for v, j in C)]
        assert len(ix) >= w[s]
        for j, k in enumerate(ix[:w[s]]):
            colors[k].append((s, j))
    vertices = [(s, j) for s in w for j in range(w[s])]
    assert sorted(x for C in colors for x in C) == sorted(vertices)
    for C in colors:
        # Distinct supports of same color must be disjoint; multiple copies only in coatom.
        masks = {s for s, j in C}
        assert all(not (s & t) for s in masks for t in masks if s != t)
        assert all(sum(v == s for v, j in C) == 1 or s.bit_count() == n - 1 for s in masks)
    return len(colors)


def main():
    rng = random.Random(991077)
    count = 0
    for n in range(3, 7):
        cliques = maximal_cliques(n)
        cases = list(combinations_with_replacement((1,2,3,4,6,10), n))
        for a in cases:
            n0, U, w, cap = data(a)
            independent = max(sum(cap[s] for s in C) for C in cliques)
            assert formula(a)[0] == independent == witness(a) == compressed_color(a), a
            count += 1
        print(f't={n}: {len(cliques)} maximal cliques; {len(cases)} weight profiles PASS')
    cc = 0
    for n in range(3, 9):
        for _ in range(35):
            a = tuple(rng.choice((1,2,3,4,6,10)) for _ in range(n))
            assert formula(a)[0] == witness(a) == compressed_color(a)
            cc += 1
    lc = 0
    for n in range(3, 7):
        for a in product((1,2), repeat=n):
            assert literal_color(a) == formula(a)[0]
            lc += 1
    assert formula((10,10,10,1))[0] == 304
    assert formula((10,10,10,10,1))[0] == 4605
    assert formula((10,10,10,1,1))[0] == 1905
    print(f'PASS {count} independent weighted maxima; {cc} randomized witnesses/color slots; {lc} literal graph colorings; source examples')

if __name__ == '__main__':
    main()
