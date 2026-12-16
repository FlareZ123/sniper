#!/usr/bin/env python3
"""Exhaustive small checks for the leaf-port matching-deficiency lemma.

For a connected bipartite multigraph with left degree at least two, a maximum
matching leaves at most max(0, cycle_rank(B)-1) left vertices unmatched.
The proof is alternating reachability; this finite regression is independent
corroboration, not a replacement for that proof.
"""
from itertools import product
import random


def components(n_left, n_right, edges):
    adj = [set() for _ in range(n_left + n_right)]
    for u, v in edges:
        v += n_left
        adj[u].add(v)
        adj[v].add(u)
    seen, out = set(), []
    for start in range(len(adj)):
        if start in seen or not adj[start]:
            continue
        stack, comp = [start], set()
        seen.add(start)
        while stack:
            x = stack.pop()
            comp.add(x)
            for y in adj[x]:
                if y not in seen:
                    seen.add(y)
                    stack.append(y)
        out.append(comp)
    return out


def max_matching(n_left, edges):
    nbrs = [sorted({v for u, v in edges if u == i}) for i in range(n_left)]
    memo = {}
    def go(i, used):
        key = (i, used)
        if key in memo:
            return memo[key]
        if i == n_left:
            return 0
        best = go(i + 1, used)
        for v in nbrs[i]:
            bit = 1 << v
            if not used & bit:
                best = max(best, 1 + go(i + 1, used | bit))
        memo[key] = best
        return best
    return go(0, 0)


def check(n_left, n_right, edges):
    if any(sum(u == i for u, _ in edges) < 2 for i in range(n_left)):
        return
    for comp in components(n_left, n_right, edges):
        left = sorted(x for x in comp if x < n_left)
        right = sorted(x - n_left for x in comp if x >= n_left)
        if not left:
            continue
        remap = {u: i for i, u in enumerate(left)}
        rmap = {v: i for i, v in enumerate(right)}
        es = [(remap[u], rmap[v]) for u, v in edges if u in remap and v in rmap]
        assert all(sum(u == i for u, _ in es) >= 2 for i in range(len(left)))
        rank = len(es) - len(left) - len(right) + 1
        assert rank >= 0
        deficiency = len(left) - max_matching(len(left), es)
        assert deficiency <= max(0, rank - 1), (es, rank, deficiency)


def main():
    exhaustive = 0
    for nl in range(1, 5):
        for nr in range(1, 5):
            slots = [(u, v) for u in range(nl) for v in range(nr)]
            for bits in product((0, 1), repeat=len(slots)):
                es = [e for e, bit in zip(slots, bits) if bit]
                if any(sum(u == i for u, _ in es) < 2 for i in range(nl)):
                    continue
                check(nl, nr, es)
                exhaustive += 1
    rng = random.Random(4906375)
    for _ in range(5000):
        nl, nr = rng.randint(1, 5), rng.randint(1, 5)
        es = []
        for u in range(nl):
            es.extend((u, rng.randrange(nr)) for _ in range(rng.randint(2, 6)))
        check(nl, nr, es)
    print(f"PASS exhaustive_simple={exhaustive} seeded_multigraph=5000 seed=4906375")


if __name__ == "__main__":
    main()
