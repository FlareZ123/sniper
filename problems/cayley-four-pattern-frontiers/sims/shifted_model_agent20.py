#!/usr/bin/env python3
"""Exact shifted-staircase model certificate, independent linear-extension method."""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import accumulate
from math import factorial
import argparse


def compositions(n, k):
    if k == 1:
        yield (n,)
        return
    for a in range(n + 1):
        for b in compositions(n - a, k - 1):
            yield (a,) + b


def staircase(L):
    return tuple((i, j) for i in range(L) for j in range(i, L))


def addable(F, L):
    for i, j in staircase(L):
        if (i, j) not in F and all((a, b) in F for a, b in staircase(L)
                                   if a >= i and b >= j and (a, b) != (i, j)):
            yield (i, j)


def layers(L):
    layer = {frozenset()}
    while layer:
        yield layer
        layer = {F | {v} for F in layer for v in addable(F, L)}


def volume(F, L):
    """Exponential-basis gap polynomial from direct linear-extension deadlines."""
    cells = tuple(sorted(F))
    n = len(cells)
    pred = [sum(1 << k for k, (a, b) in enumerate(cells)
                if a <= i and b <= j and k != h)
            for h, (i, j) in enumerate(cells)]
    hist = Counter()

    def visit(mask, deadlines):
        if mask == (1 << n) - 1:
            hist[tuple(accumulate(deadlines, max))] += 1
            return
        k = mask.bit_count() + 1
        for h, (i, _) in enumerate(cells):
            if not (mask >> h) & 1 and pred[h] & mask == pred[h]:
                d = list(deadlines)
                d[i] = k
                visit(mask | 1 << h, d)

    visit(0, [0] * L)
    out = {}
    for a in compositions(n, L):
        A = tuple(accumulate(a))
        v = sum(count for d, count in hist.items()
                if all(x >= y for x, y in zip(A, d)))
        if v:
            out[a] = v
    return out, sum(hist.values())


def Q(P):
    """2 sum_i I_i - sum gaps, acting on exponential-basis monomials."""
    out = defaultdict(int)
    for a, v in P.items():
        L = len(a)
        for i in range(L):
            b = list(a)
            b[i] += 1
            out[tuple(b)] += (2 - b[i]) * v
            if i + 1 < L:
                for j in range(a[i + 1]):
                    b[i] += 1
                    b[i + 1] -= 1
                    out[tuple(b)] += 2 * v
    return {b: v for b, v in out.items() if v}


def check(L):
    fs = list(layers(L))
    vols = {}
    extensions = {}
    n_ext = 0
    for layer in fs:
        for F in layer:
            vols[F], n = volume(F, L)
            extensions[F] = n
            n_ext += n
    checks = 0
    model = {(0,) * L: 1}
    for layer in fs:
        target = defaultdict(int)
        for F in layer:
            rhs = defaultdict(int)
            for v in addable(F, L):
                for a, x in vols[F | {v}].items():
                    rhs[a] += (1 if v[0] == v[1] else 2) * x
            assert Q(vols[F]) == dict(rhs), (L, F)
            checks += 1
            w = 2 ** sum(i != j for i, j in F) * extensions[F]
            for a, x in vols[F].items():
                target[a] += w * x
        assert model == dict(target), (L, len(next(iter(layer))))
        model = Q(model)
    assert model == {}, (L, model)
    F = frozenset(staircase(L))
    top = vols[F][(len(F),) + (0,) * (L - 1)]
    # Shifted hook formula, used only as an independent numerical cross-check.
    from fractions import Fraction
    hook = Fraction(factorial(len(F)), 1)
    for i in range(1, L + 1):
        hook /= factorial(i)
        for j in range(1, i):
            hook *= Fraction(i - j, i + j)
    assert top == hook
    print('L', L, 'filters', checks, 'linear extensions enumerated', n_ext,
          'top degree', len(F), 'shifted tableaux', top, 'PASS')
    return checks, n_ext


if __name__ == '__main__':
    p = argparse.ArgumentParser()
    p.add_argument('--max-L', type=int, default=5)
    args = p.parse_args()
    totals = [check(L) for L in range(1, args.max_L + 1)]
    print('PASS', sum(a for a, b in totals), 'filter identities;',
          sum(b for a, b in totals), 'linear extensions')
