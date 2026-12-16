#!/usr/bin/env python3
"""Construct and check the robust bipartite three-class partition.

Proof: ../im-results/unrestricted-bipartite-robust-agent14.md
NetworkX is used for graph generation and standard tree operations, not
for a coloring oracle. The checker recomputes literal incident counts.
"""
import argparse
import itertools
import math
import random

import networkx as nx


def key(u, v):
    return frozenset((u, v))


def rooted(T, root):
    order = [root]
    parent = {root: None}
    children = {v: [] for v in T}
    for v in order:
        for u in T[v]:
            if u not in parent:
                parent[u] = v
                children[v].append(u)
                order.append(u)
    assert len(order) == len(T)
    return order, parent, children


def even_tree(T, root):
    """E/O profile induction, with actual edge color consistency."""
    assert T.degree(root) % 2 == 0
    order, parent, children = rooted(T, root)
    E = {root: True}
    color = {}
    for v in order:
        cs = children[v]
        p = 0 if parent[v] is None else color[key(v, parent[v])]
        if E[v]:
            assert (len(cs) % 2 == 0 and p == 0) or (
                len(cs) % 2 == 1 and p in (1, 2)
            )
            # All child edges are markers. Two reds in the full profile
            # unless the profile has 0 or 2 blue incidences and no red.
            r = 2 - (p == 1)
            if r > len(cs):
                r = 0
            labels = [1] * r + [2] * (len(cs) - r)
        else:
            assert p in (1, 2)
            labels = [2 if len(children[u]) % 2 else 0 for u in cs]
            if p == 2 and 2 in labels:
                labels[labels.index(2)] = 1
        for u, c in zip(cs, labels):
            color[key(v, u)] = c
            E[u] = not E[v]
    return color, E


def allodd_cross(T):
    """If all leaves lie on one side, use two disjoint child edges."""
    A, B = nx.bipartite.sets(T)
    if any(T.degree(v) == 1 for v in A):
        A, B = B, A
    if any(T.degree(v) == 1 for v in A):
        return None
    _, _, children = rooted(T, next(iter(B)))
    color = {key(u, v): 0 for u, v in T.edges()}
    for v in A:
        assert len(children[v]) >= 2
        color[key(v, children[v][0])] = 1
        color[key(v, children[v][1])] = 2
    return color


def director_tree(T):
    """Director's established unit-coordinate shaped-profile algorithm."""
    root = next(v for v in T if T.degree(v) > 1)
    order, parent, children = rooted(T, root)
    color = {}
    profiles = {root: [1, 1, T.degree(root) - 2]}
    for v in order:
        p = parent[v]
        if v != root:
            incoming = color[key(v, p)]
            if not children[v]:
                continue
            pp = profiles[p]
            if 0 in pp:
                z = pp.index(0)
                assert z != incoming
                profile = [T.degree(v) - 2] * 3
                profile[incoming] = profile[z] = 1
            else:
                z = next(i for i, x in enumerate(pp) if x == 1 and i != incoming)
                profile = [T.degree(v) - 1] * 3
                profile[incoming] = 1
                profile[z] = 0
            profiles[v] = profile
        remaining = profiles[v].copy()
        if p is not None:
            remaining[color[key(v, p)]] -= 1
        labels = [i for i in range(3) for _ in range(remaining[i])]
        assert len(labels) == len(children[v])
        for u, c in zip(children[v], labels):
            color[key(v, u)] = c
    return color


def construct(G):
    assert nx.is_connected(G) and nx.is_bipartite(G) and len(G) >= 3
    T = nx.Graph()
    T.add_nodes_from(G)
    T.add_edges_from(nx.bfs_edges(G, next(iter(G))))
    if all(d % 2 for _, d in T.degree()):
        extra = next(((u, v) for u, v in G.edges() if not T.has_edge(u, v)), None)
        if extra is None:
            cross = allodd_cross(T)
            return (director_tree(T), False) if cross is None else (cross, True)
        u, v = extra
        path = nx.shortest_path(T, u, v)
        T.remove_edge(path[0], path[1])
        T.add_edge(u, v)
        assert nx.is_tree(T)
    root = next(v for v in T if T.degree(v) % 2 == 0)
    color, E = even_tree(T, root)
    for u, v in G.edges():
        color.setdefault(key(u, v), 0)
    # Check the literal profile classes on G, not just on T.
    counts = incidence(G, color)
    for v, (bg, r, b) in counts.items():
        assert ((r == 0 and b in (0, 2)) or (r == 2 and b % 2 == 0)) if E[v] else (
            r == 1 or (r == 0 and b == 1)
        )
    return color, True


def incidence(G, color):
    assert set(color) == {key(u, v) for u, v in G.edges()}
    counts = {v: [0, 0, 0] for v in G}
    for u, v in G.edges():
        c = color[key(u, v)]
        assert c in (0, 1, 2)
        counts[u][c] += 1
        counts[v][c] += 1
    return counts


def verify(G, color, cross):
    v = incidence(G, color)
    for u, w in G.edges():
        assert math.gcd(*(a - b for a, b in zip(v[u], v[w]))) == 1
    if cross:
        A, B = nx.bipartite.sets(G)
        for u in A:
            for w in B:
                assert math.gcd(v[u][1]-v[w][1], v[u][2]-v[w][2]) == 1


def brute_cross_tree(T):
    """Literal exhaustive check of the iff characterization on small trees."""
    A, B = nx.bipartite.sets(T)
    edges = list(T.edges())
    for labels in itertools.product(range(3), repeat=len(edges)):
        v = incidence(T, {key(u, w): c for (u, w), c in zip(edges, labels)})
        if all(math.gcd(v[u][1]-v[w][1], v[u][2]-v[w][2]) == 1
               for u in A for w in B):
            return True
    return False


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--full", action="store_true")
    args = parser.parse_args()
    tree_count = brute_count = labeled_count = seeded_count = swaps = 0
    for n in range(3, (19 if args.full else 14)):
        for T in nx.nonisomorphic_trees(n):
            col, cross = construct(T)
            verify(T, col, cross)
            tree_count += 1
            if n <= 10:
                assert cross == brute_cross_tree(T)
                brute_count += 1
    for a, b in [(3, 3), (3, 5)]:
        A, B = list(range(a)), list(range(a, a+b))
        edges = list(itertools.product(A, B))
        for mask in range(1 << len(edges)):
            if mask.bit_count() < a+b-1:
                continue
            G = nx.Graph()
            G.add_nodes_from(A+B)
            G.add_edges_from(e for i, e in enumerate(edges) if (mask >> i) & 1)
            if nx.is_connected(G):
                col, cross = construct(G)
                verify(G, col, cross)
                labeled_count += 1
                T = nx.Graph(nx.bfs_edges(G, 0))
                swaps += (G.number_of_edges() > len(G)-1 and all(d % 2 for _, d in T.degree()))
    rng = random.Random(14124)
    for n in range(6, 51):
        for _ in range(30 if args.full else 8):
            # Start from a random tree, so no connectivity rejection bias.
            seq = [rng.randrange(n) for _ in range(n-2)]
            G = nx.from_prufer_sequence(seq)
            A, B = nx.bipartite.sets(G)
            p = rng.random()
            G.add_edges_from((u, v) for u in A for v in B if rng.random() < p)
            col, cross = construct(G)
            verify(G, col, cross)
            seeded_count += 1
    print(f"PASS trees={tree_count} literal_cross_iff={brute_count} "
          f"labeled_bipartite={labeled_count} seeded={seeded_count} swaps={swaps}")


if __name__ == "__main__":
    main()
