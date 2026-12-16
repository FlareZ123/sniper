#!/usr/bin/env python3
"""Exact diagnostic for the affine parallel-class sweep, no dependencies."""
from itertools import product
from functools import lru_cache
from math import gcd


def rank(rows):
    a = [list(row) for row in rows]
    if not a:
        return 0
    r = 0
    for col in range(len(a[0])):
        pivot = next((i for i in range(r, len(a)) if a[i][col]), None)
        if pivot is None:
            continue
        a[r], a[pivot] = a[pivot], a[r]
        for i in range(r + 1, len(a)):
            if not a[i][col]:
                continue
            x, y = a[r][col], a[i][col]
            a[i] = [x * u - y * w for u, w in zip(a[i], a[r])]
            g = gcd(*a[i])
            if g:
                a[i] = [u // g for u in a[i]]
        r += 1
        if r == len(a):
            break
    return r


def geometry(q, d):
    P = list(product(range(q), repeat=d))
    dirs = [a for a in P if any(a) and next(x for x in a if x) == 1]
    # q prime; every direction is normalized by its first nonzero coordinate.
    classes = [[frozenset(i for i, p in enumerate(P)
                          if sum(x*y for x,y in zip(p,a)) % q == b)
                for b in range(q)] for a in dirs]
    return P, classes


def bits(mask):
    while mask:
        b = mask & -mask
        yield b.bit_length() - 1
        mask ^= b


def check(q, d):
    P, classes = geometry(q, d)
    v, r, m = len(P), len(classes), q
    k = v // m
    mu = k // m
    blocks = [(c, B) for c, C in enumerate(classes) for B in C]
    b = len(blocks)
    assert b == v+r-1
    assert rank([[int(p in B) for _,B in blocks] for p in range(v)]) == v
    for c, C in enumerate(classes):
        assert len(C) == m and set.union(*(set(B) for B in C)) == set(range(v))
        assert all(len(B) == k for B in C)
        for D in classes[c+1:]:
            assert all(len(B & E) == mu for B in C for E in D)
    masks = [1 << i for i in range(v+b)]
    for i,(_, B) in enumerate(blocks,v):
        for p in B:
            masks[i] |= 1 << p
            masks[p] |= 1 << i
    full = (1 << (v+b)) - 1
    counts = [0]*(m+1)
    max_rank = 0
    # Translations and permutations of directions make any class equivalent,
    # but the theorem does not rely on this symmetry. Check first class.
    choices = [[v+i]+sorted(B) for i,B in enumerate(classes[0])]
    for replies in product(*choices):
        U = full
        for i,j in enumerate(replies):
            assert U & (1 << (v+i)) and masks[v+i] & (1 << j)
            U &= ~masks[j]
        missing = [p for p in range(v) if not U & (1<<p)]
        Y = [blocks[i-v] for i in bits(U) if i>=v]
        # Quotient by remaining point columns: missing-point coordinates
        # followed by parallel-class coordinates. Exact integer rank.
        cols = [[int(p in B) for p in missing]+[int(c==e) for e in range(r)] for c,B in Y]
        rr = v-len(missing)+rank(cols)
        assert rr <= v+r-1-m
        max_rank = max(max_rank,rr)
        counts[sum(j<v for j in replies)] += 1
    s = f'AG({d},{q}): v={v} b={b} mu={mu} sweeps={sum(counts)} counts={counts} max_residual_rank={max_rank}'
    if v+b <=22:
        @lru_cache(None)
        def game(U):
            if not U:
                return (0,0)
            # Reachable states: all legal replies cover at least one vertex.
            by_i = [[game(U & ~masks[j]) for j in bits(masks[i])] for i in bits(U)]
            return (1+min(max(x[0] for x in row) for row in by_i),
                    1+max(x[1] for row in by_i for x in row))
        gi,gg=game(full)
        assert gi == b and b<=gg<=b+1
        if d==2:
            assert gg==b+1
        s += f' indicated={gi} Grundy={gg} states={game.cache_info().currsize}'
    print(s,flush=True)


if __name__ == '__main__':
    for q,d in [(2,2),(3,2),(5,2),(2,3),(2,4),(3,3)]:
        check(q,d)
