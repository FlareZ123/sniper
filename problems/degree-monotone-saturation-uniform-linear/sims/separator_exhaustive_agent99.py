#!/usr/bin/env python3
"""Exhaustive small-graph regression for the CLZ weighted separator lemma.

Enumerates every simple graph through order five and every k in [2,n].
Checks k-saturation directly from the definition, then checks the component-tail
inequality for every degree class and every nonempty separator subset.
Also checks the sharp component-count corollary c(B)<=r+3, with equality
only when B is independent.
"""
from itertools import combinations


def has_monotone_path(adj, deg, k):
    n = len(adj)

    def walk(v, used):
        if used.bit_count() >= k:
            return True
        nxt = adj[v] & ~used
        while nxt:
            bit = nxt & -nxt
            nxt ^= bit
            w = bit.bit_length() - 1
            if deg[w] >= deg[v] and walk(w, used | bit):
                return True
        return False

    return any(walk(v, 1 << v) for v in range(n))


def component_sizes(vertices, adj):
    unseen = set(vertices)
    sizes = []
    while unseen:
        root = unseen.pop()
        stack = [root]
        size = 0
        while stack:
            v = stack.pop()
            size += 1
            for w in tuple(unseen):
                if (adj[v] >> w) & 1:
                    unseen.remove(w)
                    stack.append(w)
        sizes.append(size)
    return sorted(sizes, reverse=True)


def is_saturated(n, adj, k):
    deg = [x.bit_count() for x in adj]
    if has_monotone_path(adj, deg, k):
        return False
    for u, v in combinations(range(n), 2):
        if (adj[u] >> v) & 1:
            continue
        adj[u] |= 1 << v
        adj[v] |= 1 << u
        new_deg = [x.bit_count() for x in adj]
        ok = has_monotone_path(adj, new_deg, k)
        adj[u] ^= 1 << v
        adj[v] ^= 1 << u
        if not ok:
            return False
    return True


def check_separator(n, adj, k):
    deg = [x.bit_count() for x in adj]
    r = n - k
    for d in set(deg):
        block = [v for v in range(n) if deg[v] == d]
        count = len(component_sizes(block, adj)) if block else 0
        assert count <= r + 3, (n, k, d, count, r)
        comps = []
        unseen = set(block)
        while unseen:
            root = unseen.pop()
            stack = [root]
            comp = {root}
            while stack:
                v = stack.pop()
                for w in tuple(unseen):
                    if (adj[v] >> w) & 1:
                        unseen.remove(w)
                        comp.add(w)
                        stack.append(w)
            comps.append(comp)
        if count == r + 3:
            for v in block:
                assert not any((adj[v] >> w) & 1 for w in block if w != v), (
                    n, k, d, block
                )
        if count == r + 2:
            for comp in comps:
                for v in comp:
                    remainder = comp - {v}
                    assert len(component_sizes(remainder, adj)) <= 1, (
                        n, k, d, comp, v
                    )
        for size in range(1, len(block) + 1):
            for separator in combinations(block, size):
                removed = set(separator)
                remaining = [v for v in block if v not in removed]
                sizes = component_sizes(remaining, adj) if remaining else []
                tail = sum(sizes[size + 1 :])
                assert tail <= r, (
                    n, k, d, separator, sizes, tail, r
                )


def main():
    totals = {"graphs": 0, "saturated_pairs": 0, "separator_checks": 0}
    for n in range(2, 6):
        edges = list(combinations(range(n), 2))
        for mask in range(1 << len(edges)):
            adj = [0] * n
            for i, (u, v) in enumerate(edges):
                if mask >> i & 1:
                    adj[u] |= 1 << v
                    adj[v] |= 1 << u
            totals["graphs"] += 1
            for k in range(2, n + 1):
                if is_saturated(n, adj, k):
                    totals["saturated_pairs"] += 1
                    check_separator(n, adj, k)
                    deg = [x.bit_count() for x in adj]
                    for d in set(deg):
                        block = [v for v in range(n) if deg[v] == d]
                        totals["separator_checks"] += (1 << len(block)) - 1
    print("PASS", totals)


if __name__ == "__main__":
    main()
