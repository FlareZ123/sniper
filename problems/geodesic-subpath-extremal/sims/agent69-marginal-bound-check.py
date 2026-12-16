#!/usr/bin/env python3
"""Exhaustive small-state check of the global marginal/threshold bound.

For every connected labelled half-square H on 2 or 3 rows, every s<=4,
every partial column multiset, every remaining-column count <=3, and every
allowed-type subset, enumerate all feasible completions. Verify that the
global marginal upper bound (including the nested clique-cover penalty) is
at least the largest relaxed path-polynomial score of any completion.

This is a finite regression check of the pruning inequality, not a proof for
the full n=17/18 search. No third-party packages are required.
"""
from collections import deque
from itertools import combinations_with_replacement
from math import ceil, prod


def graph_from_mask(r, mask):
    adj = [set() for _ in range(r)]
    edge = 0
    for u in range(r):
        for v in range(u + 1, r):
            if (mask >> edge) & 1:
                adj[u].add(v)
                adj[v].add(u)
            edge += 1
    return adj


def distances(adj):
    result = []
    for root in range(len(adj)):
        d = [-1] * len(adj)
        d[root] = 0
        queue = deque([root])
        while queue:
            u = queue.popleft()
            for v in adj[u]:
                if d[v] < 0:
                    d[v] = d[u] + 1
                    queue.append(v)
        result.append(d)
    return result


def clique_types(adj):
    r = len(adj)
    out = []
    for mask in range(1, 1 << r):
        T = tuple(u for u in range(r) if (mask >> u) & 1)
        if all(v in adj[u] for i, u in enumerate(T) for v in T[i + 1:]):
            out.append(T)
    return out


def edge_masks(types, r):
    index = {}
    e = 0
    for u in range(r):
        for v in range(u + 1, r):
            index[(u, v)] = e
            e += 1
    masks = []
    for T in types:
        mask = 0
        for i, u in enumerate(T):
            for v in T[i + 1:]:
                mask |= 1 << index[(u, v)]
        masks.append(mask)
    return masks, (1 << e) - 1


def maximal_clique_masks(types, masks):
    return [
        masks[i] for i, T in enumerate(types)
        if masks[i] and not any(set(T) < set(U) for U in types)
    ]


def clique_cover(F, maximal_masks):
    memo = {0: 0}

    def rec(f):
        if f in memo:
            return memo[f]
        edge = (f & -f).bit_length() - 1
        best = 10**9
        for mask in maximal_masks:
            if (mask >> edge) & 1:
                best = min(best, 1 + rec(f & ~mask))
        memo[f] = best
        return best

    return rec(F)


def water_product(base, budget, allowed_mask, skip):
    values = list(base)
    upper = [
        values[i] + (budget if (allowed_mask >> i) & 1 else 0)
        for i in range(len(values))
    ]
    for _ in range(budget):
        candidates = [
            i for i in range(len(values))
            if i != skip and values[i] < upper[i]
        ]
        if not candidates:
            break
        chosen = min(candidates, key=lambda i: (values[i], i))
        values[chosen] += 1
    return prod(values[i] for i in range(len(values)) if i != skip)


def shortest_row_paths(adj, dist):
    out = []

    def extend(path, target):
        u = path[-1]
        if u == target:
            out.append(tuple(path))
            return
        for v in sorted(adj[u]):
            if dist[v][target] + 1 == dist[u][target]:
                extend(path + [v], target)

    for u in range(len(adj)):
        for v in range(u + 1, len(adj)):
            extend([u], v)
    return out


def prepare(adj):
    dist = distances(adj)
    types = clique_types(adj)
    masks, full = edge_masks(types, len(adj))
    maximal = maximal_clique_masks(types, masks)
    paths = []

    # Singleton row paths are the k=1 terms in marginal_upper().
    for u in range(len(adj)):
        category = [0 if u in T else -1 for T in types]
        paths.append(((u,), 1, category, [], []))

    for path in shortest_row_paths(adj, dist):
        k = len(path)
        category = [-1] * len(types)
        left, right = [], []
        for i, (u, v) in enumerate(zip(path, path[1:])):
            for t, T in enumerate(types):
                if u in T and v in T:
                    assert category[t] == -1
                    category[t] = i
        for t, T in enumerate(types):
            if path[0] in T and all(dist[x][path[-1]] >= k - 1 for x in T):
                assert category[t] == -1
                category[t] = k - 1
                left.append(t)
            if path[-1] in T and all(dist[x][path[0]] >= k - 1 for x in T):
                assert category[t] == -1
                category[t] = k
                right.append(t)
        paths.append((path, k, category, left, right))

    return dist, types, masks, maximal, full, paths


def relaxed_score(prepared, chosen):
    dist, types, masks, maximal, full, paths = prepared
    r = len(dist)
    total = len(chosen)
    for u in range(r):
        degree = sum(u in types[t] for t in chosen)
        total += 1 + degree + degree * (degree - 1) // 2
    for path, k, category, left, right in paths:
        if k == 1:
            continue
        counts = [sum(category[t] == i for t in chosen) for i in range(k + 1)]
        total += prod(counts[:k - 1]) * (1 + counts[k - 1]) * (1 + counts[k])
    return total


def marginal_bound(prepared, chosen, allowed, remaining):
    dist, types, masks, maximal, full, paths = prepared
    covered = 0
    for t in chosen:
        covered |= masks[t]
    F = full & ~covered
    cover = lambda f: clique_cover(f, maximal)

    if cover(F) > remaining:
        return None
    if F:
        allowed_edges = 0
        for t in allowed:
            allowed_edges |= masks[t]
        if F & ~allowed_edges:
            return None

    current = relaxed_score(prepared, chosen)
    M = {t: remaining for t in allowed}

    for path, k, category, left, right in paths:
        marked = [t for t in allowed if category[t] >= 0]
        if not marked:
            continue
        marked_edges = 0
        for t in marked:
            marked_edges |= masks[t]
        budget = remaining - cover(F & ~marked_edges)
        if budget <= 0:
            continue

        if k == 1:
            u = path[0]
            degree = sum(u in types[t] for t in chosen)
            marginal_sum = sum(
                degree + 1 + min(j, budget - 1)
                for j in range(remaining)
            )
            for t in marked:
                M[t] += marginal_sum
            continue

        counts = [sum(category[t] == i for t in chosen) for i in range(k + 1)]
        base = [counts[i] + (1 if i >= k - 1 else 0) for i in range(k + 1)]
        category_mask = 0
        for i in range(k + 1):
            if any(category[t] == i for t in allowed):
                category_mask |= 1 << i

        for c in range(k + 1):
            if not ((category_mask >> c) & 1):
                continue
            marginal_sum = sum(
                water_product(base, min(j, budget - 1), category_mask, c)
                for j in range(remaining)
            )
            for t in allowed:
                if category[t] == c:
                    M[t] += marginal_sum

    if not M:
        return None

    values = sorted(set(M.values()), reverse=True)
    penalty = 0
    for i, value in enumerate(values):
        high_types = [t for t in allowed if M[t] >= value]
        high_edges = 0
        for t in high_types:
            high_edges |= masks[t]
        outside = F & ~high_edges
        if i + 1 == len(values):
            if outside:
                return None
        else:
            penalty += (value - values[i + 1]) * cover(outside)

    return current + max(M.values()) - ceil(penalty / remaining)


def main():
    checked = 0
    for r in (2, 3):
        edge_count = r * (r - 1) // 2
        for hmask in range(1 << edge_count):
            H = graph_from_mask(r, hmask)
            if any(d < 0 for d in distances(H)[0]):
                continue
            prepared = prepare(H)
            _, types, masks, _, full, _ = prepared

            for s in range(r, 5):
                for remaining in range(1, min(3, s) + 1):
                    chosen_size = s - remaining
                    for chosen in combinations_with_replacement(range(len(types)), chosen_size):
                        covered = 0
                        for t in chosen:
                            covered |= masks[t]
                        F = full & ~covered

                        for subset in range(1, 1 << len(types)):
                            allowed = [t for t in range(len(types)) if (subset >> t) & 1]
                            best = -1
                            for completion in combinations_with_replacement(allowed, remaining):
                                completed = covered
                                for t in completion:
                                    completed |= masks[t]
                                if (completed & full) != full:
                                    continue
                                best = max(best, relaxed_score(prepared, chosen + completion))
                            if best < 0:
                                continue

                            bound = marginal_bound(prepared, chosen, allowed, remaining)
                            assert bound is not None and bound >= best, (
                                r, hmask, s, remaining, chosen, allowed, bound, best
                            )
                            checked += 1

    print(f"PASS: global marginal/threshold bound on {checked} feasible small states")


if __name__ == "__main__":
    main()
