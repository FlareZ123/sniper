#!/usr/bin/env python3
"""Exact search for a reduced bearing-deck invariant in rank-two two-leaf cacti.

The graph consists of two odd cycles joined by a path. Exactly two true leaves
are attached subcubicly: either as two pendant paths at distinct core vertices,
or as the two arms of one pendant Y-tree. Standard library only.
"""
from collections import defaultdict
from itertools import combinations
import argparse


def edge(adj, u, v):
    adj[u].add(v)
    adj[v].add(u)


def core(p, q, d):
    n = p + q + d - 1
    adj = [set() for _ in range(n)]
    for i in range(p):
        edge(adj, i, (i + 1) % p)
    off = p
    for j in range(q):
        edge(adj, off + j, off + (j + 1) % q)
    prev = 0
    for t in range(1, d):
        v = p + q + t - 1
        edge(adj, prev, v)
        prev = v
    edge(adj, prev, off)
    sites = [('A', i) for i in range(1, p)]
    sites += [('B', j) for j in range(1, q)]
    sites += [('P', t) for t in range(1, d)]
    index = {('A', i): i for i in range(p)}
    index.update({('B', j): p + j for j in range(q)})
    index.update({('P', t): p + q + t - 1 for t in range(1, d)})
    return adj, sites, index


def canon_paths(p, q, d, attachments):
    forms = []
    for ra in (0, 1):
        for rb in (0, 1):
            out = []
            for kind, pos, length in attachments:
                if kind == 'A' and ra:
                    pos = (-pos) % p
                if kind == 'B' and rb:
                    pos = (-pos) % q
                out.append((kind, pos, length))
            forms.append(tuple(sorted(out)))
    if p == q:
        for ra in (0, 1):
            for rb in (0, 1):
                out = []
                for kind, pos, length in attachments:
                    if kind == 'A':
                        if ra:
                            pos = (-pos) % p
                        kind = 'B'
                    elif kind == 'B':
                        if rb:
                            pos = (-pos) % q
                        kind = 'A'
                    else:
                        pos = d - pos
                    out.append((kind, pos, length))
                forms.append(tuple(sorted(out)))
    return min(forms)


def canon_y(p, q, d, site, stem, a, b):
    forms = []
    for ra in (0, 1):
        for rb in (0, 1):
            kind, pos = site
            if kind == 'A' and ra:
                pos = (-pos) % p
            if kind == 'B' and rb:
                pos = (-pos) % q
            forms.append((kind, pos, stem, min(a, b), max(a, b)))
    if p == q:
        for ra in (0, 1):
            for rb in (0, 1):
                kind, pos = site
                if kind == 'A':
                    if ra:
                        pos = (-pos) % p
                    kind = 'B'
                elif kind == 'B':
                    if rb:
                        pos = (-pos) % q
                    kind = 'A'
                else:
                    pos = d - pos
                forms.append((kind, pos, stem, min(a, b), max(a, b)))
    return min(forms)


def build_paths(p, q, d, attachments):
    adj, _, index = core(p, q, d)
    for kind, pos, length in attachments:
        v = index[(kind, pos)]
        for _ in range(length):
            w = len(adj)
            adj.append(set())
            edge(adj, v, w)
            v = w
    return adj


def build_y(p, q, d, site, stem, a, b):
    adj, _, index = core(p, q, d)
    v = index[site]
    for _ in range(stem):
        w = len(adj)
        adj.append(set())
        edge(adj, v, w)
        v = w
    for length in (a, b):
        x = v
        for _ in range(length):
            w = len(adj)
            adj.append(set())
            edge(adj, x, w)
            x = w
    return adj


def rooted_tree_codes(adj):
    """Canonical rooted BFS-tree codes, one per possible root."""
    n = len(adj)
    all_codes = []
    for root in range(n):
        dist = [-1] * n
        dist[root] = 0
        queue = [root]
        for v in queue:
            for w in adj[v]:
                if dist[w] < 0:
                    dist[w] = dist[v] + 1
                    queue.append(w)
        children = [[] for _ in range(n)]
        for v in range(n):
            if v == root:
                continue
            parents = [u for u in adj[v] if dist[u] == dist[v] - 1]
            if len(parents) != 1:
                raise ValueError("graph is not geodetic")
            children[parents[0]].append(v)
        codes = [None] * n
        for v in sorted(range(n), key=lambda x: dist[x], reverse=True):
            codes[v] = tuple(sorted(codes[w] for w in children[v]))
        all_codes.append(codes[root])
    return all_codes


def leaf_shell_deck(adj):
    """For each graph-degree-two root, list depths of nonroot BFS-tree leaves."""
    n = len(adj)
    profiles = []
    for root in range(n):
        if len(adj[root]) != 2:
            continue
        dist = [-1] * n
        dist[root] = 0
        queue = [root]
        for v in queue:
            for w in adj[v]:
                if dist[w] < 0:
                    dist[w] = dist[v] + 1
                    queue.append(w)
        children = [[] for _ in range(n)]
        for v in range(n):
            if v == root:
                continue
            parents = [u for u in adj[v] if dist[u] == dist[v] - 1]
            if len(parents) != 1:
                raise ValueError("graph is not geodetic")
            children[parents[0]].append(v)
        profiles.append(tuple(sorted(
            dist[v] for v in range(n)
            if v != root and not children[v]
        )))
    return tuple(sorted(profiles))


def enumerate_order(n):
    buckets = defaultdict(list)
    seen = set()
    count = 0
    for p in range(3, n, 2):
        for q in range(p, n, 2):
            if p + q > n or (p == 3 and q == 3):
                continue
            for d in range(1, n - p - q + 2):
                extra = n - (p + q + d - 1)
                if extra < 2:
                    continue
                _, sites, _ = core(p, q, d)
                # Two one-leaf attachments: distinct sites, positive path lengths.
                for a in range(1, extra):
                    b = extra - a
                    for s1, s2 in combinations(sites, 2):
                        atts = ((s1[0], s1[1], a), (s2[0], s2[1], b))
                        key = ('P', p, q, d, canon_paths(p, q, d, atts))
                        if key in seen:
                            continue
                        seen.add(key)
                        buckets[leaf_shell_deck(build_paths(p, q, d, atts))].append(key)
                        count += 1
                # One two-leaf attachment: a stem and two positive arms.
                for stem in range(1, extra - 1):
                    rem = extra - stem
                    for a in range(1, rem):
                        b = rem - a
                        for site in sites:
                            key = ('Y', p, q, d,
                                   canon_y(p, q, d, site, stem, a, b))
                            if key in seen:
                                continue
                            seen.add(key)
                            buckets[leaf_shell_deck(
                                build_y(p, q, d, site, stem, a, b)
                            )].append(key)
                            count += 1
    collisions = [items for items in buckets.values() if len(set(items)) > 1]
    return count, collisions


def explicit_leaf_card_collision():
    # G_A: C3--P4--C5, with two length-2 paths on C5 at positions 1 and 4.
    ga = build_paths(3, 5, 4, (('B', 1, 2), ('B', 4, 2)))
    # G_B: C3--P1--C7, with a one-edge stem and two length-2 Y arms.
    gb = build_y(3, 7, 1, ('B', 3), 1, 2, 2)
    ca, cb = rooted_tree_codes(ga), rooted_tree_codes(gb)
    leaf_a = tuple(sorted(ca[i] for i in range(len(ga)) if len(ga[i]) == 1))
    leaf_b = tuple(sorted(cb[i] for i in range(len(gb)) if len(gb[i]) == 1))
    full_a, full_b = tuple(sorted(ca)), tuple(sorted(cb))
    return {
        "orders": (len(ga), len(gb)),
        "degree_counts": tuple(sum(len(x) == d for x in ga) for d in (1, 2, 3)),
        "leaf_root_decks_equal": leaf_a == leaf_b,
        "full_bearing_decks_equal": full_a == full_b,
        "degree_two_leaf_shell_decks_equal":
            leaf_shell_deck(ga) == leaf_shell_deck(gb),
    }


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--max-order", type=int, default=23)
    args = parser.parse_args()
    print("Explicit leaf-root collision:", explicit_leaf_card_collision())
    for n in range(10, args.max_order + 1):
        count, collisions = enumerate_order(n)
        print(f"n={n}: {count} canonical graphs; "
              f"{len(collisions)} degree-two leaf-shell collisions", flush=True)
        if collisions:
            print("first collision:", collisions[0], flush=True)


if __name__ == "__main__":
    main()
