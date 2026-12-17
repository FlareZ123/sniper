#!/usr/bin/env python3
"""Deterministic exact-search sample of one-C4 terminal exteriors.

This is reproducible finite evidence only; it is not a universal proof.
Requires NetworkX 3.6.1.
"""
from collections import Counter
from itertools import combinations
import random
import networkx as nx

SEED = 20261216
SAMPLES_PER_ORDER = 25
ORDERS = range(8, 14)  # |H| = 2m, from 16 through 26 vertices


def min_dom_size(graph, target):
    if not target:
        return 0
    vertices = list(graph)
    bit = {v: 1 << i for i, v in enumerate(target)}
    full = (1 << len(target)) - 1
    coverage = []
    for v in vertices:
        mask = bit.get(v, 0)
        for w in graph[v]:
            mask |= bit.get(w, 0)
        coverage.append(mask)
    coverers = {v: [i for i, mask in enumerate(coverage) if mask & bit[v]] for v in target}
    best = len(vertices) + 1

    def search(mask, size):
        nonlocal best
        if mask == full:
            best = min(best, size)
            return
        if size >= best:
            return
        remaining = full ^ mask
        max_gain = max((item & remaining).bit_count() for item in coverage)
        lower_bound = (remaining.bit_count() + max_gain - 1) // max_gain
        if size + lower_bound >= best:
            return
        uncovered = (v for v in target if not (mask & bit[v]))
        vertex = min(uncovered, key=lambda v: sum(bool(coverage[i] & remaining) for i in coverers[v]))
        for i in coverers[vertex]:
            new_mask = mask | coverage[i]
            if new_mask != mask:
                search(new_mask, size + 1)

    search(0, 0)
    return best


def four_cycle_count(graph, left, right):
    count = 0
    for side in (left, right):
        for u, v in combinations(side, 2):
            common = set(graph[u]) & set(graph[v])
            count += len(common) * (len(common) - 1) // 2
    return count // 2


def random_exterior(m, rng):
    left = [f"a{i}" for i in range(m)]
    right = [f"b{i}" for i in range(m)]
    degrees_left = [2, 2] + [3] * (m - 2)
    degrees_right = [2, 2] + [3] * (m - 2)
    left_stubs = [v for v, degree in zip(left, degrees_left) for _ in range(degree)]
    right_stubs = [v for v, degree in zip(right, degrees_right) for _ in range(degree)]
    rng.shuffle(right_stubs)
    edges = list(zip(left_stubs, right_stubs))
    if len(set(edges)) != len(edges):
        return None
    graph = nx.Graph()
    graph.add_nodes_from(left)
    graph.add_nodes_from(right)
    graph.add_edges_from(edges)
    if not nx.is_connected(graph):
        return None
    if four_cycle_count(graph, left, right) != 0:
        return None
    terminals = [left[0], right[0], left[1], right[1]]
    # Any terminal-terminal edge would create a second C4 on reattachment.
    if any(graph.has_edge(u, v) for u in left[:2] for v in right[:2]):
        return None
    return graph, left, right, terminals


def evaluate(graph, left, right, terminals):
    core = ["A", "C", "B", "D"]
    full = graph.copy()
    full.add_edges_from([("A", "C"), ("C", "B"), ("B", "D"), ("D", "A")])
    for vertex, terminal in zip(core, terminals):
        full.add_edge(vertex, terminal)
    assert all(full.degree(v) == 3 for v in full)
    assert four_cycle_count(full, left + ["A", "B"], right + ["C", "D"]) == 1

    choices = list(combinations(core, 2)) + [
        ("A", terminals[2]), ("C", terminals[3]),
        ("B", terminals[0]), ("D", terminals[1]),
    ]
    values = []
    for state_index, d0 in enumerate(choices):
        pre_dominated = set()
        for vertex in d0:
            if vertex in graph:
                pre_dominated.add(vertex)
                pre_dominated.update(graph[vertex])
            else:
                pre_dominated.update(set(full[vertex]) & set(graph))
        if state_index >= 6:
            assert len(pre_dominated) == 4
            exterior = graph.subgraph(set(graph) - pre_dominated).copy()
            degrees = [exterior.degree(v) for v in exterior]
            assert all(degree in (2, 3) for degree in degrees)
            degree_two = degrees.count(2)
            assert degree_two in (6, 8), (state_index, degrees)
            weight = 4 * degrees.count(3) + 5 * degree_two
            assert weight <= 4 * (len(graph) - 2), (weight, len(graph))
            left_f = [v for v in left if v in exterior]
            right_f = [v for v in right if v in exterior]
            assert four_cycle_count(exterior, left_f, right_f) == 0
        values.append(min_dom_size(graph, set(graph) - pre_dominated))
    return values


def main():
    rng = random.Random(SEED)
    totals = 0
    for m in ORDERS:
        accepted = 0
        trials = 0
        distribution = Counter()
        bound = (2 * m - 2) // 3
        while accepted < SAMPLES_PER_ORDER and trials < 250000:
            trials += 1
            sample = random_exterior(m, rng)
            if sample is None:
                continue
            graph, left, right, terminals = sample
            values = evaluate(graph, left, right, terminals)
            best_state = min(values)
            assert best_state <= bound, (m, values, bound)
            distribution[best_state] += 1
            accepted += 1
        assert accepted == SAMPLES_PER_ORDER, (m, accepted, trials)
        totals += accepted
        print(f"|H|={2*m}: accepted={accepted}; trials={trials}; best-state distribution={dict(sorted(distribution.items()))}; bound={bound}")
    print(f"PASS: {totals} fixed-seed connected exteriors; no terminal-lemma counterexample")
    print("Finite randomized evidence only; not a proof for arbitrary H.")


if __name__ == "__main__":
    main()
