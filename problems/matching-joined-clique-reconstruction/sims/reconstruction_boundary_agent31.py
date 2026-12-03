#!/usr/bin/env python3
"""Exact labelled single-card extensions for the finite reconstruction boundary.

No third-party packages, graph hashes, randomized tests, or search caps.
An adjacency tuple uses one integer bitmask per vertex. All isomorphism decisions
use exhaustive degree-preserving adjacency-consistent bijection search.
"""
from itertools import product


def graph(p, q, k):
    n = p + q
    a = [0] * n
    for i in range(p):
        for j in range(q):
            if i == j and i < k:
                continue
            a[i] |= 1 << (p + j)
            a[p + j] |= 1 << i
    return tuple(a)


def delete(a, v):
    low = (1 << v) - 1
    return tuple((row & low) | ((row >> (v + 1)) << v)
                 for i, row in enumerate(a) if i != v)


def extend(a, mask):
    n = len(a)
    return tuple(row | (((mask >> i) & 1) << n)
                 for i, row in enumerate(a)) + (mask,)


def signature(a):
    return tuple(sorted(row.bit_count() for row in a))


def isomorphic(a, b):
    n = len(a)
    if n != len(b) or signature(a) != signature(b):
        return False
    da = [row.bit_count() for row in a]
    db = [row.bit_count() for row in b]
    # Any isomorphism preserves degree. This only changes branch order.
    order = sorted(range(n), key=lambda v: (da.count(da[v]), -da[v], v))
    candidates = [[u for u in range(n) if db[u] == da[v]] for v in order]
    chosen = []

    def search(i, used):
        if i == n:
            return True
        v = order[i]
        for u in candidates[i]:
            if used >> u & 1:
                continue
            if any(((a[v] >> order[j]) & 1) != ((b[u] >> t) & 1)
                   for j, t in enumerate(chosen)):
                continue
            chosen.append(u)
            if search(i + 1, used | (1 << u)):
                return True
            chosen.pop()
        return False

    return search(0, 0)


def types(g):
    reps = []
    counts = []
    for v in range(len(g)):
        h = delete(g, v)
        for i, a in enumerate(reps):
            if isomorphic(a, h):
                counts[i] += 1
                break
        else:
            reps.append(h)
            counts.append(1)
    return reps, tuple(counts)


def dominates(a, b):
    return all(x >= y for x, y in zip(a, b))


def profile(p, q, k):
    g = graph(p, q, k)
    reps, caps = types(g)
    observed = set()
    count = 0
    rivals = 0
    for a in reps:
        for mask in range(1 << len(a)):
            count += 1
            h = extend(a, mask)
            if isomorphic(h, g):
                continue
            rivals += 1
            common = [0] * len(reps)
            for v in range(len(h)):
                card = delete(h, v)
                for i, r in enumerate(reps):
                    if isomorphic(card, r):
                        common[i] += 1
                        break
            observed.add(tuple(min(x, y) for x, y in zip(common, caps)))
    maxima = tuple(sorted(x for x in observed if not any(
        y != x and dominates(y, x) for y in observed)))
    feasible = product(*(range(c + 1) for c in caps))
    reconstructing = [sum(x) for x in feasible if not any(
        dominates(y, x) for y in maxima)]
    assert reconstructing
    return caps, maxima, min(reconstructing), 1 + max(map(sum, maxima)), count, rivals


# Tuple order is the first distinct card type encountered in the vertex order
# 0..p-1 (larger part), then p..p+q-1 (smaller part), matched vertices first.
EXPECTED = {
    (2, 1, 0): ((2, 1), ((1, 1), (2, 0)), 3, 3),
    (2, 1, 1): ((1, 2), ((0, 2), (1, 1)), 3, 3),
    (3, 1, 0): ((3, 1), ((1, 1), (3, 0)), 3, 4),
    (3, 1, 1): ((1, 2, 1), ((0, 2, 1), (1, 0, 1), (1, 2, 0)), 3, 4),
    (4, 1, 0): ((4, 1), ((1, 1), (2, 0)), 3, 3),
    (4, 1, 1): ((1, 3, 1), ((0, 2, 1), (0, 3, 0), (1, 0, 1), (1, 1, 0)), 3, 4),
    (2, 2, 0): ((4,), ((3,),), 4, 4),
    (2, 2, 1): ((2, 2), ((1, 2), (2, 1)), 4, 4),
    (2, 2, 2): ((4,), ((3,),), 4, 4),
    (3, 2, 0): ((3, 2), ((0, 2), (1, 1), (2, 0)), 3, 3),
    (3, 2, 1): ((1, 2, 1, 1), ((0, 2, 1, 1), (1, 0, 0, 1), (1, 0, 1, 0), (1, 2, 0, 0)), 3, 5),
    (3, 2, 2): ((2, 1, 2), ((0, 1, 2), (1, 0, 2), (2, 0, 1), (2, 1, 0)), 3, 4),
    (4, 2, 0): ((4, 2), ((0, 2), (1, 1), (4, 0)), 3, 5),
    (4, 2, 1): ((1, 3, 1, 1), ((0, 0, 1, 1), (0, 2, 0, 1), (0, 2, 1, 0), (1, 0, 0, 1), (1, 0, 1, 0), (1, 3, 0, 0)), 3, 5),
    (4, 2, 2): ((2, 2, 2), ((0, 0, 2), (0, 2, 1), (2, 0, 1), (2, 2, 0)), 3, 5),
    (3, 3, 2): ((4, 2), ((2, 2), (4, 0)), 4, 5),
}
for p in (5, 6):
    EXPECTED[p, 2, 0] = ((p, 2), ((0, 2), (1, 1), (3, 0)), 3, 4)
    EXPECTED[p, 2, 1] = ((1, p-1, 1, 1), ((0, 0, 1, 1), (0, 2, 0, 1), (0, 2, 1, 0), (1, 0, 0, 1), (1, 0, 1, 0), (1, 2, 0, 0)), 3, 4)
    EXPECTED[p, 2, 2] = ((2, p-2, 2), ((0, 0, 2), (0, 2, 1), (0, 3, 0), (2, 0, 1), (2, 1, 0)), 3, 4)

if __name__ == '__main__':
    total = rivals = 0
    for params, expected in sorted(EXPECTED.items()):
        actual = profile(*params)
        assert actual[:4] == expected, (params, actual, expected)
        total += actual[4]
        rivals += actual[5]
        print(params, 'caps', actual[0], 'maxima', actual[1], 'rn/arn', actual[2:4], 'extensions', actual[4], 'rivals', actual[5])
    print('PASS:', len(EXPECTED), 'parameter triples;', total, 'labelled extensions;', rivals, 'non-target labelled extensions')
