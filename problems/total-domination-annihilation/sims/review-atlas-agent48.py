#!/usr/bin/env python3
"""Independent exact census of connected graph-atlas equality cases (n<=7)."""
from itertools import combinations
import networkx as nx


def total_domination_number(graph):
    vertices = list(graph)
    n = len(vertices)
    adjacency = [
        sum(1 << j for j, v in enumerate(vertices) if graph.has_edge(u, v))
        for u in vertices
    ]
    for size in range(1, n + 1):
        for chosen_vertices in combinations(range(n), size):
            chosen = sum(1 << j for j in chosen_vertices)
            if all(neighbors & chosen for neighbors in adjacency):
                return size
    raise AssertionError("connected graph unexpectedly has no total dominating set")


def annihilation_number(graph):
    budget = graph.number_of_edges()
    total = answer = 0
    for degree in sorted(dict(graph.degree()).values()):
        if total + degree > budget:
            break
        total += degree
        answer += 1
    return answer


def main():
    checked = 0
    equality = []
    for graph in nx.graph_atlas_g():
        n = len(graph)
        if n < 2 or n > 7 or not nx.is_connected(graph):
            continue
        checked += 1
        if total_domination_number(graph) != annihilation_number(graph) + 1:
            continue
        degrees = sorted(dict(graph.degree()).values())
        if n == 2 and graph.number_of_edges() == 1:
            kind = "K2"
        elif all(degree == 2 for degree in degrees):
            kind = "cycle"
            assert n % 4 != 0
        elif nx.is_tree(graph) and n == 6 and degrees == [1, 1, 2, 2, 2, 2]:
            kind = "P6"
        else:
            raise AssertionError((n, list(graph.edges), degrees))
        equality.append(kind)
    assert checked == 995
    assert sorted(equality) == ["K2", "P6", "cycle", "cycle", "cycle", "cycle"]
    print(f"PASS: {checked} connected graph-atlas graphs; 6 equality cases: {equality}")


if __name__ == "__main__":
    main()
