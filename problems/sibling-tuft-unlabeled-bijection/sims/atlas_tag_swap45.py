#!/usr/bin/env python3
"""Graph-atlas regression for the decorated-tag swap theorem.

Requires NetworkX 3.6.1. graph_atlas_g supplies all unlabeled simple graphs
through order seven, so this is a finite isomorphism-class census.
"""
from collections import defaultdict
import networkx as nx


def decorate(graph):
    leaves = {v for v in graph if graph.degree(v) == 1}
    roots = set(graph) - leaves
    if not roots:
        return None
    classes = []
    unseen = set(roots)
    while unseen:
        v = min(unseen)
        closed = {v} | set(graph.neighbors(v))
        group = {u for u in unseen if ({u} | set(graph.neighbors(u))) == closed}
        classes.append(group)
        unseen -= group
    decorated = nx.Graph()
    decorated.add_nodes_from(range(len(classes)))
    for i, left in enumerate(classes):
        for j, right in enumerate(classes):
            if i < j and any(graph.has_edge(u, v) for u in left for v in right):
                decorated.add_edge(i, j)
    tags = []
    for group in classes:
        if len(group) > 1:
            tags.append(("S", len(group) - 1))
        else:
            vertex = next(iter(group))
            tuft = sum(1 for neighbor in graph.neighbors(vertex) if neighbor in leaves)
            tags.append(("T", tuft) if tuft else ("N", 0))
    return decorated, tags


def valid(graph, tags):
    for vertex in graph:
        if graph.degree(vertex) == 0 and tags[vertex] in {("S", 1), ("T", 1)}:
            return False
    sibling_pairs = []
    for u in graph:
        closed_u = {u} | set(graph.neighbors(u))
        for v in graph:
            if u < v and closed_u == ({v} | set(graph.neighbors(v))):
                sibling_pairs.append((u, v))
    for u, v in sibling_pairs:
        if tags[u][0] != "T" and tags[v][0] != "T":
            return False
    for u in graph:
        if graph.degree(u) == 1 and tags[u][0] == "N":
            neighbor = next(iter(graph.neighbors(u)))
            if tags[neighbor][0] != "S":
                return False
    return True


def swap(tags):
    return [("T" if kind == "S" else "S" if kind == "T" else kind, size)
            for kind, size in tags]


def defects(graph, tags):
    sibling_without_s = any(
        ({u} | set(graph.neighbors(u))) == ({v} | set(graph.neighbors(v)))
        and tags[u][0] != "S" and tags[v][0] != "S"
        for u in graph for v in graph if u < v
    )
    untagged_leaf = any(
        graph.degree(u) == 1 and tags[u][0] == "N" for u in graph
    )
    return untagged_leaf, sibling_without_s


def main():
    by_order = defaultdict(lambda: [0, 0])
    joint_defects = defaultdict(int)
    examples = {}
    checked = 0
    for graph in nx.graph_atlas_g():
        n = len(graph)
        if n < 2 or not nx.is_connected(graph):
            continue
        if n == 2 and graph.number_of_edges() == 1:
            continue
        decorated = decorate(graph)
        if decorated is None:
            continue
        core, tags = decorated
        assert valid(core, tags), (n, sorted(graph.edges), tags)
        untagged_leaf, sibling_without_s = defects(core, tags)
        joint_defects[(untagged_leaf, sibling_without_s)] += 1
        swapped_is_valid = valid(core, swap(tags))
        criterion = not untagged_leaf and not sibling_without_s
        assert swapped_is_valid == criterion, (
            n, sorted(graph.edges), tags, swapped_is_valid, criterion
        )
        checked += 1
        by_order[n][0] += 1
        by_order[n][1] += int(swapped_is_valid)
        if not swapped_is_valid:
            key = ("both" if untagged_leaf and sibling_without_s else
                   "untagged_leaf" if untagged_leaf else "sibling_without_S")
            examples.setdefault(key, (n, sorted(graph.edges), tags, sorted(core.edges)))
    print("connected graph classes checked:", checked)
    print("order: total, swap-closed, outside domain")
    for n in sorted(by_order):
        total, good = by_order[n]
        print(n, total, good, total - good)
    print("joint defects (untagged leaf, sibling pair without S):", dict(joint_defects))
    print("minimal witnesses:", examples)


if __name__ == "__main__":
    main()
