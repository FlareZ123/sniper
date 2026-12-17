#!/usr/bin/env python3
"""Probe the safe-hole conjecture for A61's exact owner CSP.

This is a finite experiment, not a proof.  It searches random chorded cycles,
chooses random BFS parents and gates, and asks whether every free cotree tree
component with at least two edges has a vertex absent from every distinguishing
set D of every nontrivial pair.  Such a vertex is a universally safe hole for
that component: no exact owner clause can involve it.
"""
from collections import Counter, deque
from itertools import combinations
import argparse
import json
import random

import rounding_owners61 as owners


def bfs(adj, source):
    dist = {source: 0}
    queue = deque([source])
    while queue:
        v = queue.popleft()
        for w in adj[v]:
            if w not in dist:
                dist[w] = dist[v] + 1
                queue.append(w)
    return dist


def chorded_cycle(rng):
    n = rng.randrange(5, 16)
    edges = {tuple(sorted((i, (i + 1) % n))) for i in range(n)}
    for _ in range(rng.randrange(1, n * 2)):
        u, v = rng.sample(range(n), 2)
        edge = tuple(sorted((u, v)))
        if edge not in edges:
            edges.add(edge)
    return edges, n


def inspect(edges, n, root, gate, rng):
    adj = [set() for _ in range(n)]
    for u, v in edges:
        adj[u].add(v)
        adj[v].add(u)
    distances = [bfs(adj, v) for v in range(n)]
    height = distances[root]
    if len(height) != n or min(map(len, adj)) < 2:
        return None

    parent = {
        v: rng.choice(sorted(w for w in adj[v] if height[w] == height[v] - 1))
        for v in range(n) if v != root
    }
    # Reuse A61's exact checker as an independent guard on the setup and
    # obstruction-owner classification invariants.
    _, checked_components, _ = owners.check(edges, root, gate, parent, rng)

    children = [set() for _ in range(n)]
    tree = [set() for _ in range(n)]
    for v, p in parent.items():
        tree[v].add(p)
        tree[p].add(v)
        children[p].add(v)
    cotree = [adj[v] - tree[v] for v in range(n)]
    endpoints = {v for v in range(n) if cotree[v]}
    fixed = {root, gate}
    component_of = {}
    free_components = []
    unseen = endpoints.copy()
    while unseen:
        start = min(unseen)
        component = set(owners.bfs(cotree, start))
        unseen -= component
        if sum(len(cotree[v]) for v in component) >= 2 * len(component) or component & fixed:
            fixed |= component
        else:
            index = len(free_components)
            free_components.append(component)
            for v in component:
                component_of[v] = index
    assert {frozenset(c) for c in free_components} == {
        frozenset(c) for c in checked_components
    }

    rising = [
        {v for v in range(n) if distances[x][v] == height[v] - height[x]}
        for x in range(n)
    ]
    distinguishing_union = set()
    owner_union = set()
    clause_sizes = Counter()
    owner_sizes = Counter()

    for x, y in combinations(range(n), 2):
        delta = height[x] - height[y]
        if distances[x][gate] - distances[y][gate] != delta:
            continue
        diff = {
            v: distances[x][v] - distances[y][v] - delta
            for v in range(n)
        }
        D = {v for v in endpoints if diff[v]}
        if not D or D & fixed:
            continue
        if len({component_of[v] for v in D if v in component_of}) != len(D):
            continue
        distinguishing_union |= D
        clause_sizes[len(D)] += 1

        if delta:
            high = x if delta > 0 else y
            pair_owners = D & rising[high]
        elif rising[x] & rising[y]:
            common = rising[x] & rising[y]
            first_height = min(height[v] for v in common)
            pair_owners = set()
            for w in common:
                if height[w] != first_height:
                    continue
                p = parent[w]
                for u in cotree[w]:
                    if height[u] + 1 == height[w] and (
                        (u in rising[x] and p in rising[y]) or
                        (u in rising[y] and p in rising[x])
                    ):
                        pair_owners.add(u)
        else:
            cone_union = rising[x] | rising[y]
            first_height = min(height[v] for v in cone_union & endpoints)
            pair_owners = {
                v for v in D & cone_union if height[v] == first_height
            }

        assert pair_owners, ("owner theorem failure", x, y, sorted(D))
        assert pair_owners <= D
        owner_union |= pair_owners
        owner_sizes[len(pair_owners)] += 1

    return free_components, distinguishing_union, owner_union, clause_sizes, owner_sizes


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--trials", type=int, default=5000)
    parser.add_argument("--seed", type=int, default=25121599)
    args = parser.parse_args()
    rng = random.Random(args.seed)
    totals = Counter()
    component_sizes = Counter()
    distinguishing_coverage = Counter()
    owner_coverage = Counter()
    clause_sizes = Counter()
    owner_sizes = Counter()
    counterexamples = []

    for trial in range(args.trials):
        edges, n = chorded_cycle(rng)
        root, gate = rng.sample(range(n), 2)
        result = inspect(edges, n, root, gate, rng)
        if result is None:
            continue
        components, D_union, owner_union, clauses, owners_by_pair = result
        totals["graphs"] += 1
        clause_sizes.update(clauses)
        owner_sizes.update(owners_by_pair)
        for component in components:
            totals["free_tree_components"] += 1
            component_sizes[len(component)] += 1
            safe_D = component - D_union
            safe_owner = component - owner_union
            if safe_D:
                distinguishing_coverage["has_never_D_vertex"] += 1
            else:
                distinguishing_coverage["all_vertices_in_D_union"] += 1
            if safe_owner:
                owner_coverage["has_nonowner_vertex"] += 1
            else:
                owner_coverage["all_vertices_are_owners"] += 1
            if len(component) >= 3 and not safe_D:
                if len(counterexamples) < 3:
                    counterexamples.append(sorted(component))
            if len(component) >= 3 and not safe_owner:
                if len(counterexamples) < 3:
                    counterexamples.append(sorted(component))

    report = {
        "seed": args.seed,
        "trials": args.trials,
        "totals": dict(totals),
        "free_component_size_histogram": dict(sorted(component_sizes.items())),
        "never_D_vertex": dict(distinguishing_coverage),
        "nonowner_vertex": dict(owner_coverage),
        "forbidden_clause_size_histogram": dict(sorted(clause_sizes.items())),
        "guaranteed_owner_count_histogram": dict(sorted(owner_sizes.items())),
        "large_component_counterexamples": counterexamples,
        "interpretation": "finite evidence only; not a proof of the safe-hole conjecture",
    }
    print(json.dumps(report, indent=2, sort_keys=True))
    if counterexamples:
        raise SystemExit(1)


if __name__ == "__main__":
    main()
