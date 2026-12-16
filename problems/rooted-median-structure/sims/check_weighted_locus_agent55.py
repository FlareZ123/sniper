#!/usr/bin/env python3
"""Independent finite checks of the weighted medico-locus representation.

The analytic proof is in ../im-results/independent-review-unrestricted-locus-agent55.md.
This script checks the finite representation on:
  * every connected bipartite graph in NetworkX's graph atlas (through 7 vertices);
  * K_{2,t} Cartesian P_k for 3 <= t <= 6, 2 <= k <= 4;
  * a deterministic sample of connected bipartite graphs on 7--14 vertices.

For every nonempty medico locus S it reconstructs the root order, global
join-irreducibles, positive cover weights, weighted Hamming metric, majority
closure of the labels, and the weight-one induced components. This is
finite computational evidence, not a proof of the theorem.
"""
from __future__ import annotations

from itertools import combinations, combinations_with_replacement
import random
import networkx as nx


def fail(message: str) -> None:
    raise AssertionError(message)


def verify_graph(graph: nx.Graph) -> dict | None:
    graph = nx.convert_node_labels_to_integers(graph)
    n = len(graph)
    distance = dict(nx.all_pairs_shortest_path_length(graph))

    medians: dict[tuple[int, int, int], tuple[int, ...]] = {}
    for a in range(n):
        for b in range(a, n):
            for c in range(b, n):
                medians[a, b, c] = tuple(
                    w for w in range(n)
                    if distance[a][w] + distance[w][b] == distance[a][b]
                    and distance[a][w] + distance[w][c] == distance[a][c]
                    and distance[b][w] + distance[w][c] == distance[b][c]
                )

    def median(a: int, b: int, c: int) -> tuple[int, ...]:
        return medians[tuple(sorted((a, b, c)))]

    vertices = range(n)
    pairs = tuple(combinations(vertices, 2))
    locus = [
        r for r in vertices
        if all(len(median(r, x, y)) == 1 for x, y in pairs)
    ]
    if not locus:
        return None

    for a, b, c in combinations(locus, 3):
        m = median(a, b, c)
        if len(m) != 1 or m[0] not in locus:
            fail(f"medico closure failure: edges={list(graph.edges())}, roots={locus}, triple={(a,b,c)}, medians={m}")

    root = locus[0]

    def le(x: int, y: int) -> bool:
        return distance[root][x] + distance[x][y] == distance[root][y]

    covers: dict[int, list[int]] = {}
    for q in locus:
        lower = [p for p in locus if p != q and le(p, q)]
        covers[q] = [
            p for p in lower
            if not any(z not in (p, q) and le(p, z) and le(z, q) for z in locus)
        ]

    irreducibles = [q for q in locus if q != root and len(covers[q]) == 1]
    weights = {
        j: distance[root][j] - distance[root][covers[j][0]]
        for j in irreducibles
    }
    if any(w <= 0 for w in weights.values()):
        fail(f"nonpositive cover weight: edges={list(graph.edges())}, weights={weights}")

    labels = {
        x: frozenset(j for j in irreducibles if le(j, x))
        for x in locus
    }
    if len(set(labels.values())) != len(locus):
        fail(f"join-irreducible labels not injective: edges={list(graph.edges())}")

    for x, y in combinations(locus, 2):
        weighted_hamming = sum(weights[j] for j in labels[x] ^ labels[y])
        if weighted_hamming != distance[x][y]:
            fail(
                f"weighted distance failure: edges={list(graph.edges())}, "
                f"pair={(x,y)}, predicted={weighted_hamming}, actual={distance[x][y]}"
            )

    cover = nx.Graph()
    cover.add_nodes_from(locus)
    for q in locus:
        for p in covers[q]:
            difference = labels[q] - labels[p]
            if len(difference) != 1:
                fail(f"cover adds other than one coordinate: {p}->{q}, diff={difference}")
            j = next(iter(difference))
            cover.add_edge(p, q, weight=weights[j], coordinate=j)

    if not nx.is_connected(cover):
        fail(f"cover graph disconnected: edges={list(graph.edges())}")
    cover_distance = dict(nx.all_pairs_shortest_path_length(cover))
    for x, y in combinations(locus, 2):
        if cover_distance[x][y] != len(labels[x] ^ labels[y]):
            fail(f"cover graph not isometric in its Boolean labels: pair={(x,y)}")

    for x, y, z in combinations_with_replacement(locus, 3):
        majority = (labels[x] & labels[y]) | (labels[y] & labels[z]) | (labels[z] & labels[x])
        candidates = [q for q in locus if labels[q] == majority]
        if len(candidates) != 1:
            fail(f"majority closure/uniqueness failure: triple={(x,y,z)}, candidates={candidates}")
        m = candidates[0]
        if not (
            cover_distance[x][m] + cover_distance[m][y] == cover_distance[x][y]
            and cover_distance[x][m] + cover_distance[m][z] == cover_distance[x][z]
            and cover_distance[y][m] + cover_distance[m][z] == cover_distance[y][z]
        ):
            fail(f"cover graph median failure: triple={(x,y,z)}")

    weight_one = nx.Graph()
    weight_one.add_nodes_from(locus)
    for p, q, data in cover.edges(data=True):
        if data["weight"] == 1:
            weight_one.add_edge(p, q)

    induced = graph.subgraph(locus)
    if {frozenset(e) for e in weight_one.edges()} != {frozenset(e) for e in induced.edges()}:
        fail(f"weight-one edges differ from the original induced graph: edges={list(graph.edges())}")

    for component in nx.connected_components(weight_one):
        component_graph = weight_one.subgraph(component)
        component_distance = dict(nx.all_pairs_shortest_path_length(component_graph))
        for x, y in combinations(component, 2):
            if component_distance[x][y] != distance[x][y]:
                fail(f"weight-one component is not isometric: pair={(x,y)}")
        for x, y, z in combinations_with_replacement(component, 3):
            med = [
                q for q in component
                if component_distance[x][q] + component_distance[q][y] == component_distance[x][y]
                and component_distance[x][q] + component_distance[q][z] == component_distance[x][z]
                and component_distance[y][q] + component_distance[q][z] == component_distance[y][z]
            ]
            if len(med) != 1:
                fail(f"weight-one component is not median: triple={(x,y,z)}, medians={med}")

    return {
        "vertices": n,
        "locus_size": len(locus),
        "coordinates": len(irreducibles),
        "heavy_coordinates": sum(w > 1 for w in weights.values()),
        "weight_one_components": nx.number_connected_components(weight_one),
    }


def main() -> None:
    rng = random.Random(6108)
    cases = [
        g for g in nx.graph_atlas_g()
        if len(g) and nx.is_connected(g) and nx.is_bipartite(g)
    ]
    cases += [
        nx.cartesian_product(nx.complete_bipartite_graph(2, t), nx.path_graph(k))
        for t in range(3, 7)
        for k in range(2, 5)
    ]
    for _ in range(2000):
        n = rng.randrange(7, 15)
        left = rng.randrange(2, n - 1)
        graph = nx.bipartite.random_graph(
            left, n - left, rng.random(), seed=rng.randrange(2**32)
        )
        if nx.is_connected(graph):
            cases.append(graph)

    checked = 0
    rooted = 0
    heavy = 0
    total_locus_vertices = 0
    for graph in cases:
        result = verify_graph(graph)
        checked += 1
        if result is not None:
            rooted += 1
            total_locus_vertices += result["locus_size"]
            heavy += int(result["heavy_coordinates"] > 0)

    print(
        f"PASS graphs={checked} nonempty_loci={rooted} "
        f"locus_vertices={total_locus_vertices} "
        f"heavy_coordinate_graphs={heavy}"
    )


if __name__ == "__main__":
    main()
