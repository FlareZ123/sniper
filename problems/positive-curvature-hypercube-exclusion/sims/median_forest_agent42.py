#!/usr/bin/env python3
"""Exact finite diagnostic for peripheral forest peeling of median cube subgraphs.
No external libraries. Not a premise of the all-dimensional proof."""
from itertools import combinations
from collections import Counter, deque

def neighbors(x, d):
    return [x ^ (1 << i) for i in range(d)]

def connected_isometric(S, d):
    for x in S:
        dist = {x: 0}
        q = deque([x])
        while q:
            y = q.popleft()
            for z in neighbors(y, d):
                if z in S and z not in dist:
                    dist[z] = dist[y] + 1
                    q.append(z)
        if len(dist) != len(S) or any(t != (x ^ y).bit_count() for y, t in dist.items()):
            return False
    return True

def majority_closed(S):
    return all(((x & y) | (x & z) | (y & z)) in S for x, y, z in combinations(S, 3))

def cube3(S, d):
    for I in combinations(range(d), 3):
        mask = sum(1 << i for i in I)
        for x in S:
            if x & mask:
                continue
            if all((x | sum(1 << i for i, b in zip(I, bits) if b)) in S
                   for bits in [(a, b, c) for a in range(2) for b in range(2) for c in range(2)]):
                return True
    return False

def forest(S, d):
    unseen = set(S)
    while unseen:
        root = unseen.pop()
        stack = [(root, None)]
        while stack:
            v, p = stack.pop()
            for w in neighbors(v, d):
                if w not in S or w == p:
                    continue
                if w not in unseen:
                    return False
                unseen.remove(w)
                stack.append((w, v))
    return True

def peel(S, d):
    """Returns True iff deterministic peripheral peeling has all forest layers."""
    assert 0 in S
    while len(S) > 1:
        supports = [(i, {x for x in S if x & (1 << i)}) for i in range(d)]
        i, T = min(((i, T) for i, T in supports if T), key=lambda x: (len(x[1]), x[0]))
        bit = 1 << i
        assert all((x ^ bit) in S for x in T), (S, i)
        if not forest(T, d):
            return False
        S = S - T
        assert majority_closed(S) and connected_isometric(S, d)
    return True

def grid(m, n):
    # Prefix-one coordinates give an isometric median-closed cube representation.
    return {((1 << i) - 1) | (((1 << j) - 1) << (m - 1))
            for i in range(m) for j in range(n)}

if __name__ == '__main__':
    total = Counter()
    for d in range(5):
        counts = Counter()
        for mask in range(1, 1 << (1 << d), 2):
            S = {v for v in range(1 << d) if mask >> v & 1}
            if not majority_closed(S) or not connected_isometric(S, d):
                continue
            has_cube = cube3(S, d)
            assert peel(S, d) == (not has_cube), (d, S)
            counts['cube' if has_cube else 'cube_free'] += 1
        print(d, dict(counts))
        total.update(counts)
    for m in range(2, 8):
        for n in range(2, 8):
            S = grid(m, n)
            assert majority_closed(S) and connected_isometric(S, m+n-2)
            assert not cube3(S, m+n-2) and peel(S, m+n-2)
    print('PASS', dict(total), '36 grids')
