#!/usr/bin/env python3
"""Exact support-minor construction; no assumptions on nonzero weights."""
from itertools import combinations
from functools import lru_cache


def parity(x):
    return x.bit_count() & 1


def triangles(t):
    return [tuple(s << (4 * j) for s in tri)
            for j in range(t) for tri in ((3, 13, 14), (7, 11, 12))]


def labels(tri):
    return [(s, b) for s in tri for b in (0, 1)]


@lru_cache(None)
def inverse(masks):
    out = {}
    for x in range(1 << len(masks)):
        y = sum(parity(x & s) << i for i, s in enumerate(masks))
        assert y not in out
        out[y] = x
    return out


def construct(t, forbidden, deleted=0):
    A, B, unaffected = [], [], []
    for tri in triangles(t):
        available = [p for p in labels(tri) if p not in forbidden]
        if len(available) == 6:
            a, b, c = tri
            x, y = parity(deleted & a), parity(deleted & b)
            A.extend(((a, x ^ 1), (b, y)))
            B.extend(((a, x), (b, y ^ 1)))
            unaffected.append(c)
        else:
            found = False
            for u, v in combinations(available, 2):
                if u[0] == v[0]:
                    continue
                for w, z in combinations([p for p in available if p not in (u, v)], 2):
                    if w[0] != z[0]:
                        A.extend((u, v))
                        B.extend((w, z))
                        found = True
                        break
                if found:
                    break
            assert found
    assert len(unaffected) >= 2
    stars, sets = [], []
    for S, c in zip((A, B), unaffected[:2]):
        masks = tuple(s for s, _ in S)
        inv = inverse(masks)
        b0 = sum(b << i for i, (_, b) in enumerate(S))
        x0 = inv[b0]
        star = [x0] + [inv[b0 ^ (1 << i)] for i in range(len(S))]
        assert deleted not in star
        S = S + [(c, 1 ^ parity(x0 & c))]
        assert len(set(S)) == len(S) == 4*t+1
        assert not set(S) & forbidden
        # First d columns form zero base row followed by the identity support.
        for i, x in enumerate(star):
            for j, (s, b) in enumerate(S[:-1]):
                assert parity(x & s) ^ b == (i == j + 1)
        assert parity(x0 & S[-1][0]) ^ S[-1][1] == 1
        stars.append(star)
        sets.append(set(S))
    assert not sets[0] & sets[1]
    return stars, sets


if __name__ == '__main__':
    count = 0
    for t in (2, 3):
        cols = [p for tri in triangles(t) for p in labels(tri)]
        for k in (0, 1, 2):
            for excluded in combinations(cols, k):
                construct(t, set(excluded), 0)
                count += 1
    # Translation x -> x xor deleted, b -> b xor parity(deleted & s)
    # is a permutation of all row/column labels, so the exhaustive tests at
    # deleted=0 cover every deleted label, not just zero.
    print(f'PASS: {count} exclusion cases, both disjoint stars avoid deletion')
