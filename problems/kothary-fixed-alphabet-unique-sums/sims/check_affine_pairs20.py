#!/usr/bin/env python3
"""Independent exact enumeration of ternary character-average blocks, k<=4."""
from collections import Counter
from fractions import Fraction
from itertools import combinations_with_replacement
from math import comb


def directions(k):
    seen = {frozenset({0})}
    todo = list(seen)
    while todo:
        w = todo.pop()
        for v in range(1 << k):
            if v not in w:
                z = w | frozenset(x ^ v for x in w)
                if z not in seen:
                    seen.add(z)
                    todo.append(z)
    return seen


def block(k):
    out = []
    for w in directions(k):
        unseen = set(range(1 << k))
        while unseen:
            v = min(unseen)
            s = frozenset(v ^ x for x in w)
            unseen.difference_update(s)
            nums = [sum(1 if (x & u).bit_count() % 2 == 0 else -1 for x in s)
                    for u in range(1, 1 << k)]
            assert all(z in (-len(s), 0, len(s)) for z in nums)
            out.append((w, s, tuple(z // len(s) for z in nums)))
    assert len({b for _, _, b in out}) == len(out)
    return out


def predicted(a, b):
    u, s, _ = a
    w, t, _ = b
    if s == t:
        return len(s) == 1
    if len(s) == len(t):
        # Includes equal directions, whose distinct cosets are disjoint.
        return 2 * len(u & w) < len(u)
    if len(s) > len(t):
        u, s, w, t = w, t, u, s
    return not (len(t) == 2 * len(s) and not (s & t) and u <= w)


def gaussian(k, r):
    x = Fraction(1)
    for i in range(r):
        x *= Fraction((1 << (k-i)) - 1, (1 << (r-i)) - 1)
    assert x.denominator == 1
    return x.numerator


def formula(k):
    m = nequal = ndiff = 0
    for r in range(k+1):
        g, c = gaussian(k, r), 1 << (k-r)
        m += g*c
        nequal += g*(comb(c, 2) + ((1 << r)-1)*(c-1)*c*c)
        if r < k:
            ndiff += g*c*(c-1)*(c//2-1)
    return m, comb(m, 2)-nequal-ndiff, nequal, ndiff


def verify(k):
    b = block(k)
    pairs = list(combinations_with_replacement(range(len(b)), 2))
    sums = [tuple(x+y for x, y in zip(b[i][2], b[j][2])) for i, j in pairs]
    counts = Counter(sums)
    d = e = 0
    for (i, j), z in zip(pairs, sums):
        unique = counts[z] == 1
        assert unique == predicted(b[i], b[j]), (k, b[i], b[j], unique)
        if unique:
            if i == j:
                d += 1
            else:
                e += 1
    m, ex, ne, nd = formula(k)
    assert (len(b), d, e) == (m, 1 << k, ex)
    print(f'k={k} m={m} D={d} E={e} nonunique_distinct_same_dim={ne} unequal_dim={nd} unordered_pairs={len(pairs)}')
    return len(pairs)


if __name__ == '__main__':
    n = sum(verify(k) for k in range(1, 5))
    print(f'PASS {n} literal unordered pairs; Gaussian formula and classification agree')
    for k in range(5, 9):
        m,e,ne,nd = formula(k)
        print(f'formula only k={k} m={m} E={e} nonunique={ne+nd}')
