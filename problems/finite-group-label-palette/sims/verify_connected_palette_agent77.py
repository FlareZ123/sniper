#!/usr/bin/env python3
"""Independent verifier for the finite connected fixed-pair atlas certificates."""
from collections import defaultdict
from pathlib import Path
import argparse
import csv
import networkx as nx


def classify(n, edges):
    degree = [0] * n
    for u, v in edges:
        degree[u] += 1
        degree[v] += 1
    h = [[] for _ in range(n)]
    for u, v in edges:
        if (degree[u] & 1) == (degree[v] & 1):
            h[u].append(v)
            h[v].append(u)

    color = [-1] * n
    components = []
    for start in range(n):
        if color[start] >= 0:
            continue
        component = []
        queue = [start]
        color[start] = 0
        for u in queue:
            component.append(u)
            for v in h[u]:
                if color[v] < 0:
                    color[v] = color[u] ^ 1
                    queue.append(v)
                elif color[v] == color[u]:
                    return None
        components.append(component)

    if sum(color) & 1:
        odd = next((component for component in components if len(component) & 1), None)
        if odd is None:
            return None
        for v in odd:
            color[v] ^= 1

    assert sum(color) % 2 == 0
    p = [color[v] ^ ((degree[v] // 2) & 1) for v in range(n)]
    return degree, p, (sum(p) & 1)


def parity_completion(n, edges, degree, p):
    """Solve the even-sum incidence equation by peeling a rooted spanning tree."""
    adjacency = [[] for _ in range(n)]
    for i, (u, v) in enumerate(edges):
        adjacency[u].append((v, i))
        adjacency[v].append((u, i))
    parent = [-1] * n
    parent_edge = [-1] * n
    order = [0]
    parent[0] = 0
    for u in order:
        for v, edge_index in adjacency[u]:
            if parent[v] < 0:
                parent[v] = u
                parent_edge[v] = edge_index
                order.append(v)
    assert len(order) == n
    residual = p[:]
    mask = 0
    for v in reversed(order[1:]):
        if residual[v]:
            mask |= 1 << parent_edge[v]
            residual[parent[v]] ^= 1
            residual[v] = 0
    assert residual[0] == 0
    return mask


def verify_label(n, edges, mask):
    degree = [0] * n
    red_degree = [0] * n
    for i, (u, v) in enumerate(edges):
        degree[u] += 1
        degree[v] += 1
        if (mask >> i) & 1:
            red_degree[u] += 1
            red_degree[v] += 1
    weight = [(degree[v] + 2 * red_degree[v]) % 8 for v in range(n)]
    return all(weight[u] != weight[v] for u, v in edges)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--seeds", default="connected8.g6")
    parser.add_argument("--order8", default="connected8-witnesses.csv")
    parser.add_argument("--order9", default="connected9-witnesses.csv")
    parser.add_argument("--check-isomorphism-duplicates", action="store_true")
    args = parser.parse_args()

    seeds = [line.strip() for line in Path(args.seeds).read_text().splitlines() if line.strip()]
    assert len(seeds) == 11117
    seed_edges = []
    buckets = defaultdict(list)
    for g6 in seeds:
        graph = nx.from_graph6_bytes(g6.encode("ascii"))
        assert len(graph) == 8 and nx.is_connected(graph)
        edges = sorted((min(u, v), max(u, v)) for u, v in graph.edges)
        seed_edges.append((g6, edges))
        if args.check_isomorphism_duplicates:
            key = nx.weisfeiler_lehman_graph_hash(graph, iterations=3)
            assert not any(nx.is_isomorphic(graph, old) for old in buckets[key])
            buckets[key].append(graph)

    # Order eight: every parity-bad isomorphism class has one stored witness.
    rows8 = iter(csv.DictReader(Path(args.order8).open(newline="")))
    n8_elementary = n8_good = n8_bad = 0
    for g6, edges in seed_edges:
        data = classify(8, edges)
        if data is None:
            continue
        degree, p, parity_bad = data
        n8_elementary += 1
        if not parity_bad:
            n8_good += 1
            assert verify_label(8, edges, parity_completion(8, edges, degree, p))
            continue
        n8_bad += 1
        row = next(rows8)
        assert row["seed_g6"] == g6
        mask = int(row["edge_label_mask"])
        assert mask.bit_count() == int(row["min_red_edges"])
        assert int(row["subsets_examined"]) == (1 << len(edges))
        assert int(row["feasible_labelings"]) > 0
        assert verify_label(8, edges, mask)
    try:
        next(rows8)
        raise AssertionError("extra order-eight certificates")
    except StopIteration:
        pass

    # Order nine: all 255 nonempty attachments of a new vertex to each seed.
    rows9 = iter(csv.DictReader(Path(args.order9).open(newline="")))
    n9_extensions = n9_elementary = n9_good = n9_bad = 0
    for g6, base in seed_edges:
        for added in range(1, 256):
            n9_extensions += 1
            edges = base + [(v, 8) for v in range(8) if (added >> v) & 1]
            data = classify(9, edges)
            if data is None:
                continue
            degree, p, parity_bad = data
            n9_elementary += 1
            if not parity_bad:
                n9_good += 1
                assert verify_label(9, edges, parity_completion(9, edges, degree, p))
                continue
            n9_bad += 1
            row = next(rows9)
            assert row["seed_g6"] == g6
            assert int(row["added_vertex_mask"]) == added
            assert int(row["edge_count"]) == len(edges)
            assert verify_label(9, edges, int(row["edge_label_mask"]))
    try:
        next(rows9)
        raise AssertionError("extra order-nine certificates")
    except StopIteration:
        pass

    assert (n8_elementary, n8_good, n8_bad) == (2666, 1365, 1301)
    assert (n9_extensions, n9_elementary, n9_good, n9_bad) == (2834835, 452141, 225632, 226509)
    print(f"order8: elementary={n8_elementary}, mod4_good={n8_good}, parity_bad_certified={n8_bad}")
    print(f"order9: extensions={n9_extensions}, elementary={n9_elementary}, "
          f"mod4_good={n9_good}, parity_bad_certified={n9_bad}")
    print("all parity-completion witnesses and all stored edge-label certificates verified")


if __name__ == "__main__":
    main()
