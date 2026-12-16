#!/usr/bin/env python3
"""Exact audit of the endpoint-pair block-cut bound on small hypercubes."""
from functools import lru_cache
from itertools import combinations
import random


def matching(vertices, q):
    mate = {}
    def aug(u, seen):
        for k in range(q):
            v = u ^ (1 << k)
            if v in vertices and v not in seen:
                seen.add(v)
                if v not in mate or aug(mate[v], seen):
                    mate[v] = u
                    return True
        return False
    return sum(aug(u, set()) for u in sorted(vertices) if u.bit_count() % 2 == 0)


def blocks_of(component, q):
    disc, low, stack, blocks, clock = {}, {}, [], [], 0
    def dfs(u, parent):
        nonlocal clock
        clock += 1
        disc[u] = low[u] = clock
        for k in range(q):
            v = u ^ (1 << k)
            if v not in component:
                continue
            if v not in disc:
                stack.append((u, v))
                dfs(v, u)
                low[u] = min(low[u], low[v])
                if low[v] >= disc[u]:
                    block = set()
                    while stack:
                        e = stack.pop()
                        block.update(e)
                        if e == (u, v):
                            break
                    blocks.append(block)
            elif v != parent and disc[v] < disc[u]:
                stack.append((u, v))
                low[u] = min(low[u], disc[v])
    for u in sorted(component):
        if u not in disc:
            dfs(u, None)
    return blocks or [set(component)]


def bounds(component, start, q):
    blocks = blocks_of(component, q)
    membership = {v: [] for v in component}
    for i, block in enumerate(blocks):
        for v in block:
            membership[v].append(i)
    arts = {v for v, ids in membership.items() if len(ids) > 1}
    art_blocks = {v: membership[v] for v in arts}
    @lru_cache(None)
    def internal(i, a, b):
        block = blocks[i]
        return min(len(block) - 2,
                   2 * matching(block, q) - 1,
                   2 * matching(block - {a}, q),
                   2 * matching(block - {b}, q),
                   2 * matching(block - {a, b}, q) + 1)
    @lru_cache(None)
    def pair_block(i, entry):
        block = blocks[i]
        best = max((internal(i, entry, x) + 1 for x in block if x != entry), default=0)
        for a in block & arts:
            if a != entry:
                best = max(best, internal(i, entry, a) + 1 + pair_art(a, i))
        return best
    @lru_cache(None)
    def pair_art(a, parent):
        return max((pair_block(i, a) for i in art_blocks[a] if i != parent), default=0)
    if start in arts:
        pair = 1 + pair_art(start, -1)
    else:
        pair = 1 + pair_block(membership[start][0], start)

    # Scalar matching-weighted block-cut bound, for direct comparison.
    art_node = {v: len(blocks) + i for i, v in enumerate(sorted(arts))}
    tree = [[] for _ in range(len(blocks) + len(arts))]
    weight = [0] * len(tree)
    for i, block in enumerate(blocks):
        weight[i] = min(len(block) - 2, 2 * matching(block, q) - 1)
        for v in block & arts:
            a = art_node[v]
            tree[i].append(a)
            tree[a].append(i)
    for v, a in art_node.items():
        weight[a] = 1
    is_art = start in arts
    node = art_node[start] if is_art else membership[start][0]
    def walk(x, parent, acc):
        total = acc + weight[x]
        best = total + (1 if x < len(blocks) else 0)
        for y in tree[x]:
            if y != parent:
                best = max(best, walk(y, x, total))
        return best
    scalar = walk(node, -1, 0) + (0 if is_art else 1)
    return scalar, pair


def exact_longest(component, start, q):
    order = sorted(component)
    bit = {v: 1 << i for i, v in enumerate(order)}
    adj = {u: [u ^ (1 << k) for k in range(q) if (u ^ (1 << k)) in component}
           for u in component}
    @lru_cache(None)
    def visit(u, seen):
        return max([1] + [1 + visit(v, seen | bit[v]) for v in adj[u] if not seen & bit[v]])
    return visit(start, bit[start])


def connected(component, q):
    if not component:
        return False
    seen, todo = {next(iter(component))}, [next(iter(component))]
    while todo:
        u = todo.pop()
        for k in range(q):
            v = u ^ (1 << k)
            if v in component and v not in seen:
                seen.add(v)
                todo.append(v)
    return seen == component


def check(component, q, counts):
    counts[0] += 1
    for start in component:
        actual = exact_longest(component, start, q)
        scalar, pair = bounds(component, start, q)
        assert scalar >= actual and pair >= actual and pair <= scalar, (q, component, start, actual, scalar, pair)
        counts[1] += 1
        counts[2] += pair < scalar
        counts[3] = max(counts[3], scalar - pair)


def main():
    counts = [0, 0, 0, 0]
    for mask in range(1, 1 << 8):
        c = {v for v in range(8) if mask & (1 << v)}
        if connected(c, 3):
            check(c, 3, counts)
    for size in range(1, 9):
        for xs in combinations(range(16), size):
            c = set(xs)
            if connected(c, 4):
                check(c, 4, counts)
    rng = random.Random(74118)
    for _ in range(200):
        c = {rng.randrange(32)}
        target = rng.randint(2, 12)
        while len(c) < target:
            frontier = {u ^ (1 << k) for u in c for k in range(5)} - c
            c.add(rng.choice(sorted(frontier)))
        check(c, 5, counts)
    # Deterministic Q7 sample, small enough for exact path DP.
    rng7 = random.Random(74120)
    for _ in range(160):
        q = 7
        c = {rng7.randrange(1 << q)}
        target = rng7.randint(2, 11)
        while len(c) < target:
            frontier = {u ^ (1 << k) for u in c for k in range(q)} - c
            c.add(rng7.choice(sorted(frontier)))
        check(c, q, counts)
    print("PASS pair-specific block-cut bound: components, starts, strict improvements, max gain =", counts)


if __name__ == "__main__":
    main()
