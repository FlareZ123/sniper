#!/usr/bin/env python3
"""Construct the odd palette bound k+c+1 via arbitrary subsets and palette selection.

Input is a k-tree construction (initial k vertices, each later vertex attached
on exactly k earlier vertices forming a clique).  Run --self-test for seeded
random and structured instances.  Standard library only.
"""
from itertools import combinations
from collections import defaultdict, deque
import argparse
import random


def k_tree_from_steps(k, steps):
    g = {i: set(range(k)) - {i} for i in range(k)}
    for i, face in enumerate(steps, k):
        face = set(face)
        assert len(face) == k and face <= g.keys()
        assert all(face - {v} <= g[v] for v in face)
        g[i] = face.copy()
        for v in face:
            g[v].add(i)
    return g, list(g)


def check(g, coloring, q):
    assert set(g) == set(coloring)
    assert all(0 <= color < q for color in coloring.values())
    for v, neighbors in g.items():
        assert all(coloring[v] != coloring[w] for w in neighbors)
        if neighbors:
            mask = 0
            for w in neighbors:
                mask ^= 1 << coloring[w]
            assert mask != 0, (v, neighbors, coloring)


def reroot(g, order, k):
    """Use the incidence tree of k-faces and (k+1)-blocks."""
    faces = defaultdict(list)
    blocks = []
    seen = set(order[:k])
    for v in order[k:]:
        parent = g[v] & seen
        assert len(parent) == k
        block = tuple(sorted(parent | {v}))
        idx = len(blocks)
        blocks.append(block)
        for f in combinations(block, k):
            faces[f].append(idx)
        seen.add(v)
    root = next(f for f in combinations(blocks[-1], k) if order[-1] in f)
    assert len(faces[root]) == 1
    new_order = list(root)
    seen = set(root)
    visited = set()
    queue = deque([root])
    while queue:
        f = queue.popleft()
        for idx in faces[f]:
            if idx in visited:
                continue
            visited.add(idx)
            b = blocks[idx]
            v, = set(b) - set(f)
            assert v not in seen and g[v] & seen == set(f)
            new_order.append(v)
            seen.add(v)
            queue.extend(x for x in combinations(b, k) if x != f)
    assert seen == set(g)
    return new_order


def choose_palette(k, c, used, A, masks, protect_x):
    """Find C and S subset C avoiding all forbidden projections."""
    extra = sorted(set(range(k + c + 1)) - used)
    Amask = sum(1 << a for a in A)
    for extra_part in combinations(extra, c - len(A)):
        C = sorted(A | set(extra_part))
        cmask = sum(1 << z for z in C)
        forbidden = {m & cmask for m in masks}
        if protect_x:
            forbidden.add(Amask)
        for bits in range(1 << c):
            S = {v for i, v in enumerate(C) if bits >> i & 1}
            if sum(1 << v for v in S) not in forbidden:
                return set(C), S
    raise AssertionError('no palette/subset -- contradicts the covering-array lemma')


def odd_color(g, order, k, c):
    assert 3 <= c <= k and k <= (1 << c) + c - 3
    q = k + c + 1
    if len(g) <= q:
        return dict(zip(order, range(len(g))))
    order = reroot(g, order, k)
    pos = {v: i for i, v in enumerate(order)}
    root = set(order[:k])
    older = {v: {u for u in g[v] if pos[u] < pos[v]} for v in order[k:]}
    children = defaultdict(list)
    for v in order[k:]:
        assert len(older[v]) == k
        parent = max(older[v], key=pos.__getitem__)
        if parent not in root:
            children[parent].append(v)
    desc_size = {}
    for v in reversed(order[k:]):
        desc_size[v] = 1 + sum(desc_size[u] for u in children[v])
    x = next(v for v in reversed(order[k:]) if desc_size[v] >= c + 1)
    W = older[x]
    D = {x}
    stack = [x]
    while stack:
        v = stack.pop()
        D.update(children[v]); stack.extend(children[v])
    assert len(D) == desc_size[x]
    assert all(desc_size[y] <= c and len(g[y]) < 2 * k for y in D - {x})
    outside = set(g) - D
    assert all(g[y] - D <= W for y in D)
    sub = {v: g[v] & outside for v in outside}
    co = odd_color(sub, [v for v in order if v in outside], k, c)
    qset = set(range(q))
    used = {co[w] for w in W}
    assert len(used) == k
    remaining = [v for v in order if v in D and v != x]
    protect_x = len(g[x] & (D - {x})) >= c
    if protect_x:
        remaining = [v for v in remaining if v in g[x]] + [v for v in remaining if v not in g[x]]
    else:
        assert len(g[x]) < 2 * k
    U = remaining[:c]
    W0 = set(W)
    sigma = {}
    for y in U:
        missing = W0 - g[y]
        assert len(missing) <= 1
        for w in missing:
            sigma[w] = y
        W0 -= missing
    L = set(W) - W0
    assert 1 <= len(L) <= c and len(set(sigma.values())) == len(L)
    A = {co[w] for w in L}
    masks = []
    for w in W0:
        m = 0
        for v in sub[w]:
            m ^= 1 << co[v]
        masks.append(m)
    C, S = choose_palette(k, c, used, A, masks, protect_x)
    for w in L:
        if co[w] in S:
            co[sigma[w]] = co[w]
    slots = iter(y for y in U if y not in co)
    for color in sorted(S - A):
        co[next(slots)] = color
    parity = {}
    for w in L:
        m = 0
        for v in g[w] & co.keys():
            m ^= 1 << co[v]
        parity[w] = m
    # At most |L| parity prohibitions and |L|+1 choices.
    available = qset - used - C
    assert len(available) == len(L) + 1
    color = next(a for a in sorted(available) if all(m != 1 << a for m in parity.values()))
    co[x] = color
    for w in L:
        parity[w] ^= 1 << color
        assert parity[w]
    for y in remaining:
        if y in co:
            continue
        available = qset - C - {co[v] for v in g[y] & co.keys()}
        affected = g[y] & L
        assert len(available) >= len(affected) + 1
        color = next(a for a in sorted(available) if all(parity[w] != 1 << a for w in affected))
        co[y] = color
        for w in affected:
            parity[w] ^= 1 << color
            assert parity[w]
    check(g, co, q)
    return co


def random_steps(k, n, rng, mode):
    faces = [tuple(range(k))]
    steps = []
    for i in range(k, n):
        if mode == 'chain':
            f = faces[-1]
        elif mode == 'star':
            f = faces[0]
        elif mode == 'recent':
            f = rng.choice(faces[-min(len(faces), 4*k):])
        else:
            f = rng.choice(faces)
        steps.append(f)
        faces.extend(tuple(sorted((set(f) - {v}) | {i})) for v in f)
    return steps


def self_test():
    rng = random.Random(20261212)
    count = 0
    for k in [3, 4, 5, 6, 7, 8, 9, 15, 16, 17, 18, 31, 32, 34, 35, 63, 64, 67, 68]:
        c = next(c for c in range(3, k+1) if k <= (1 << c) + c - 3)
        q = k + c + 1
        for mode in ['chain', 'star', 'recent', 'random']:
            for i in range(10):
                n = q + rng.randint(1, 120)
                g, order = k_tree_from_steps(k, random_steps(k, n, rng, mode))
                coloring = odd_color(g, order, k, c)
                check(g, coloring, q)
                count += 1
        print(f'k={k} c={c} q={q}: 40 PASS', flush=True)
    print(f'PASS graphs={count} seed=20261212')


if __name__ == '__main__':
    p = argparse.ArgumentParser(); p.add_argument('--self-test', action='store_true')
    args = p.parse_args()
    if args.self_test:
        self_test()
