#!/usr/bin/env python3
"""Finite regressions for transitive-triple token sliding in tournaments.

Checks the diameter-four theorem for the underlying undirected graph in all
tournaments of orders 5 and 6; checks the regular-tournament source/sink
escape lemma and strong connectivity exhaustively in orders 5 and 7; and
checks seeded degree-preserving samples in orders 9 and 11.
"""
from itertools import combinations
import random


def transitive_order(S, out):
    a0, b0, c0 = S
    for a, b, c in ((a0, b0, c0), (a0, c0, b0), (b0, a0, c0),
                    (b0, c0, a0), (c0, a0, b0), (c0, b0, a0)):
        if b in out[a] and c in out[b] and c in out[a]:
            return (a, b, c)
    return None


def graph_of_transitive_triples(out):
    n = len(out)
    states = [S for S in combinations(range(n), 3)
              if transitive_order(S, out) is not None]
    state_set = set(states)
    adj = {S: [] for S in states}
    radj = {S: [] for S in states}
    moves = {}
    for S in states:
        occupied = set(S)
        moves[S] = []
        for u in S:
            for v in out[u] - occupied:
                target = tuple(sorted((occupied - {u}) | {v}))
                if target in state_set:
                    moves[S].append((u, v, target))
                    adj[S].append(target)
                    radj[target].append(S)
    return states, adj, radj, moves


def reachable(start, adj):
    seen = {start}
    stack = [start]
    while stack:
        u = stack.pop()
        for v in adj[u]:
            if v not in seen:
                seen.add(v)
                stack.append(v)
    return seen


def strongly_connected(states, adj, radj):
    if not states:
        return False
    root = states[0]
    return (len(reachable(root, adj)) == len(states)
            and len(reachable(root, radj)) == len(states))


def check_undirected_diameter(out, bound):
    states, adj, radj, _ = graph_of_transitive_triples(out)
    undirected = {S: set(adj[S]) | set(radj[S]) for S in states}
    diameter = 0
    for start in states:
        dist = {start: 0}
        queue = [start]
        for u in queue:
            for v in undirected[u]:
                if v not in dist:
                    dist[v] = dist[u] + 1
                    queue.append(v)
        assert len(dist) == len(states), (len(out), start, states)
        diameter = max(diameter, max(dist.values()))
    assert diameter <= bound, (len(out), diameter, bound)
    return len(states), diameter


def check_regular(out):
    n = len(out)
    m = (n - 1) // 2
    assert all(len(out[v]) == m for v in range(n))
    states, adj, radj, moves = graph_of_transitive_triples(out)
    assert states
    for S in states:
        a, _, c = transitive_order(S, out)
        assert any(u in (a, c) for u, _, _ in moves[S]), (n, S, moves[S])
        assert moves[S], (n, S, "frozen")
        assert radj[S], (n, S, "no incoming move")
    assert strongly_connected(states, adj, radj), (n, states, adj)
    return len(states)


def all_tournaments(n):
    pairs = list(combinations(range(n), 2))
    for mask in range(1 << len(pairs)):
        out = [set() for _ in range(n)]
        for bit, (u, v) in enumerate(pairs):
            if (mask >> bit) & 1:
                out[u].add(v)
            else:
                out[v].add(u)
        yield out


def all_regular_tournaments(n):
    m = (n - 1) // 2
    for out in all_tournaments(n):
        if all(len(out[v]) == m for v in range(n)):
            yield out


def reverse_directed_triangle(out, a, b, c):
    if b in out[a] and c in out[b] and a in out[c]:
        out[a].remove(b); out[b].remove(c); out[c].remove(a)
        out[b].add(a); out[c].add(b); out[a].add(c)
    elif c in out[a] and b in out[c] and a in out[b]:
        out[a].remove(c); out[c].remove(b); out[b].remove(a)
        out[c].add(a); out[b].add(c); out[a].add(b)


def cyclic_regular_tournament(n):
    m = (n - 1) // 2
    out = [set() for _ in range(n)]
    for i in range(n):
        for d in range(1, m + 1):
            out[i].add((i + d) % n)
    return out


def sampled_regular_tournaments(n, samples, seed):
    rng = random.Random(seed)
    base = cyclic_regular_tournament(n)
    for _ in range(samples):
        out = [set(s) for s in base]
        for _ in range(4 * n * n):
            a, b, c = rng.sample(range(n), 3)
            reverse_directed_triangle(out, a, b, c)
        yield out


def nonregular_frozen_counterexample():
    out = [set() for _ in range(4)]
    for u, v in ((0, 3), (1, 0), (2, 0), (2, 1), (3, 1), (3, 2)):
        out[u].add(v)
    states, _, _, moves = graph_of_transitive_triples(out)
    assert set(states) == {(0, 1, 2), (1, 2, 3)}
    assert all(not moves[S] for S in states)
    assert len({len(out[v]) for v in range(4)}) > 1


def main():
    nonregular_frozen_counterexample()
    for n, bound in ((5, 3), (6, 4)):
        tournaments = 0
        triples = 0
        observed_diameter = 0
        for out in all_tournaments(n):
            count, diameter = check_undirected_diameter(out, bound)
            tournaments += 1
            triples += count
            observed_diameter = max(observed_diameter, diameter)
        print(f"PASS undirected diameter n={n}: {tournaments} tournaments, "
              f"{triples} transitive triples, max diameter {observed_diameter}")

    for n in (5, 7):
        count = 0
        triples = 0
        for out in all_regular_tournaments(n):
            triples += check_regular(out)
            count += 1
        print(f"PASS exhaustive regular n={n}: {count} tournaments, "
              f"{triples} transitive triples")

    for n, samples in ((9, 100), (11, 40)):
        triples = 0
        for out in sampled_regular_tournaments(n, samples, 107 + n):
            triples += check_regular(out)
        print(f"PASS seeded regular samples n={n}: {samples} tournaments, "
              f"{triples} transitive triples")
    print("PASS all finite structural regressions; atomic workflow/input revision")


if __name__ == "__main__":
    main()
