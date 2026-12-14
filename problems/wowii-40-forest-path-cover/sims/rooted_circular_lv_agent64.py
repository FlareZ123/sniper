#!/usr/bin/env python3
"""Rooted Lavrov--Vandenbussche bound for circular-interval neighborhoods.

Targets 0,...,n-1 in circular order; masks represent labeled hyperedges.
The algorithm takes k >= max_W (|W|-#{labels meeting W at least twice}).
It constructs exactly n-k distinct-label pairs forming a linear forest,
with the specified target of degree <=1. For D-saturated data k=n-a,
all labels are used. No subset enumeration is used by the construction.
"""
from itertools import combinations_with_replacement
import argparse
import random


def bm(seq):
    z = 0
    for v in seq:
        z |= 1 << v
    return z


def slots(order, circular=False):
    e = list(zip(order, order[1:]))
    if circular and len(order) >= 3:
        e.append((order[-1], order[0]))
    return e


def adjacency(labels, masks, edges):
    return [[a for a in labels if masks[a] & ((1 << u) | (1 << v)) == ((1 << u) | (1 << v))]
            for u, v in edges]


def max_match(adj):
    """Maximum matching, slot -> label, via augmenting paths."""
    owner = {}
    def augment(j, seen):
        for a in adj[j]:
            if a in seen:
                continue
            seen.add(a)
            if a not in owner or augment(owner[a], seen):
                owner[a] = j
                return True
        return False
    for j in range(len(adj)):
        augment(j, set())
    return {j: a for a, j in owner.items()}


def closure(adj, m, starts):
    """Least slot set closed under neighbors' matched partners.

    Return None if an unmatched label is reached.
    """
    back = {a: j for j, a in m.items()}
    seen = set(starts)
    todo = list(seen)
    while todo:
        for a in adj[todo.pop()]:
            if a not in back:
                return None
            j = back[a]
            if j not in seen:
                seen.add(j)
                todo.append(j)
    return seen


def cert(m, edges):
    return [(a, *edges[j]) for j, a in m.items()]


def matched_all_slots(labels, masks, edges):
    m = max_match(adjacency(labels, masks, edges))
    assert len(m) == len(edges), ('Hall failure', labels, edges, masks)
    return cert(m, edges)


def internal_labels(block, labels, masks):
    bit = bm(block)
    return [a for a in labels if masks[a] & ~bit == 0]


def replace_block(selection, inside, new):
    inside = set(inside)
    return [e for e in selection if e[0] not in inside] + new


def interval_path(order, labels, masks, root):
    """Local k=1 linear interval instance; path from root to an extreme."""
    n = len(order)
    if n == 1:
        return [], root
    e = slots(order)
    adj = adjacency(labels, masks, e)
    m = max_match(adj)
    assert len(m) == len(e)
    if root == order[0] or root == order[-1]:
        return cert(m, e), order[-1] if root == order[0] else order[0]
    universal = next(a for a in labels if masks[a] == bm(order))
    back = {a: j for j, a in m.items()}
    tight = closure(adj, m, [back[universal]]) if universal in back else None
    if tight is None:
        # No nonempty tight slot subset: after dropping universal and one
        # slot, Hall still saturates every other slot.
        gap = order.index(root) - 1
        ans = matched_all_slots([a for a in labels if a != universal], masks,
                                [p for j, p in enumerate(e) if j != gap])
        ans.append((universal, order[-1], order[gap]))
        verify(order, labels, masks, ans, root, n-1)
        return ans, order[0]
    assert tight
    i = order.index(root)
    l = r = i
    while l > 0 and l-1 not in tight:
        l -= 1
    while r < n-1 and r not in tight:
        r += 1
    block = order[l:r+1]
    assert len(block) < n
    inside = internal_labels(block, labels, masks)
    new, x = interval_path(block, inside, masks, root)
    right = (x == block[-1])
    gap = l - 1 if right else r
    if gap < 0 or gap >= len(e):
        ans = cert(m, e)
        other = order[-1] if right else order[0]
    else:
        assert gap in tight
        ans = matched_all_slots([a for a in labels if a != universal], masks,
                                [p for j, p in enumerate(e) if j != gap])
        if right:
            ans.append((universal, order[-1], order[l-1]))
            other = order[0]
        else:
            ans.append((universal, order[0], order[r+1]))
            other = order[-1]
    ans = replace_block(ans, inside, new)
    verify(order, labels, masks, ans, root, n-1)
    assert other != root and sum(other in (u,v) for _,u,v in ans) == 1
    return ans, other


def rooted_cover(n, masks, k, root):
    order = list(range(n))
    labels = list(range(len(masks)))
    if n-k == 0:
        return []
    if n <= 2:
        ans = matched_all_slots(labels, masks, slots(order))
        verify(order, labels, masks, ans, root, n-k)
        return ans
    e = slots(order, True)
    adj = adjacency(labels, masks, e)
    m = max_match(adj)
    assert len(m) >= n-k
    if len(m) > n-k:
        # Removing any one slot costs at most one matching edge.
        ee = [p for j,p in enumerate(e) if j != root]
        mm = max_match(adjacency(labels, masks, ee))
        ans = cert(dict(list(mm.items())[:n-k]), ee)
        verify(order, labels, masks, ans, root, n-k)
        return ans
    tight = closure(adj, m, set(range(n)) - set(m))
    assert tight and len(tight) - len({a for j in tight for a in adj[j]}) == k
    # Root component of the cycle minus the minimum maximum-deficiency set.
    l = root
    while (l-1) % n not in tight:
        l = (l-1) % n
    block = [l]
    while block[-1] not in tight:
        block.append((block[-1]+1) % n)
    crossing = {a for j in tight for a in adj[j]}
    inside = internal_labels(block, [a for a in labels if a not in crossing], masks)
    new, x = interval_path(block, inside, masks, root)
    gap = (block[0]-1) % n if x == block[-1] else block[-1]
    assert gap in tight
    ee = [p for j,p in enumerate(e) if j != gap]
    mm = max_match(adjacency(labels, masks, ee))
    assert len(mm) == n-k
    ans = replace_block(cert(mm, ee), inside, new)
    verify(order, labels, masks, ans, root, n-k)
    return ans


def verify(order, labels, masks, ans, root, count):
    parent = {u: u for u in order}
    degree = dict.fromkeys(order, 0)
    used = set()
    def find(u):
        while parent[u] != u:
            u = parent[u]
        return u
    assert len(ans) == count
    for a, u, v in ans:
        assert a in labels and a not in used
        assert u in parent and v in parent and u != v
        assert masks[a] & ((1 << u) | (1 << v)) == ((1 << u) | (1 << v))
        used.add(a)
        degree[u] += 1
        degree[v] += 1
        x, y = find(u), find(v)
        assert x != y, ('cycle', ans)
        parent[x] = y
    assert max(degree.values(), default=0) <= 2
    assert degree[root] <= 1


def deficiency(n, masks):
    return max(w.bit_count() - sum((e & w).bit_count() >= 2 for e in masks)
               for w in range(1 << n))


def arc_masks(n):
    return sorted({bm((i+j) % n for j in range(s)) for i in range(n)
                   for s in range(2, n+1)})


def test(max_n, trials, seed):
    rng = random.Random(seed)
    total = valid = rooted = 0
    for n in range(1, max_n+1):
        masks = arc_masks(n)
        count = good = 0
        for a in range(n):
            for family in combinations_with_replacement(masks, a):
                k = deficiency(n, family)
                count += 1
                good += (k == n-a)
                for root in range(n):
                    ans = rooted_cover(n, family, k, root)
                    verify(list(range(n)), list(range(a)), family, ans, root, n-k)
        total += count
        valid += good
        rooted += n*count
        print(f'exhaustive n={n}: families={count}, D={good}, rooted={n*count}', flush=True)
    dr = 0
    for _ in range(trials):
        n = rng.randrange(3, 13)
        arcs = arc_masks(n)
        a = rng.randrange(0, 2*n+1)
        family = [rng.choice(arcs) for _ in range(a)]
        k = deficiency(n, family)
        root = rng.randrange(n)
        ans = rooted_cover(n, family, k, root)
        verify(list(range(n)), list(range(a)), family, ans, root, n-k)
        dr += (k == n-a)
    print(f'PASS exhaustive={total}, D={valid}, rooted={rooted}; random={trials}, random D={dr}', flush=True)

if __name__ == '__main__':
    ap = argparse.ArgumentParser()
    ap.add_argument('--max-n', type=int, default=5)
    ap.add_argument('--trials', type=int, default=2000)
    ap.add_argument('--seed', type=int, default=6402)
    args = ap.parse_args()
    test(args.max_n, args.trials, args.seed)
