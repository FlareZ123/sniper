"""Finite regression for rooted radius-two DRS with repeated parent types.

Exhausts all branch graphs, parent-type families and multiplicities for up to
three branches. Then tests 20,000 deterministic four-branch samples with
arbitrary sink-sink edges. Checks signatures, 2-connectivity and cycle-rank
budget; supplementary evidence, not the proof.
"""
from itertools import combinations
from collections import deque
import random


def bfs(adj, source, deleted=None):
    dist = [None] * len(adj)
    if source == deleted:
        return dist
    dist[source] = 0
    queue = deque([source])
    while queue:
        u = queue.popleft()
        for v in adj[u]:
            if v != deleted and dist[v] is None:
                dist[v] = dist[u] + 1
                queue.append(v)
    return dist


def connected_type_graph(n, edge_b, types, type_edges):
    size = n + len(types)
    adj = [[] for _ in range(size)]
    for u, v in edge_b:
        adj[u].append(v)
        adj[v].append(u)
    for i, parent_set in enumerate(types):
        z = n + i
        for u in parent_set:
            adj[z].append(u)
            adj[u].append(z)
    for i, j in type_edges:
        a, b = n + i, n + j
        adj[a].append(b)
        adj[b].append(a)
    dist = bfs(adj, 0)
    if any(x is None for x in dist):
        return False, False
    edges = len(edge_b) + sum(map(len, types)) + len(type_edges)
    return True, edges - size + 1 > 0


def is_drs(adj, marks):
    if len(marks) < 2:
        return False, ("too few marks",)
    profiles = {z: bfs(adj, z) for z in marks}
    for x in range(len(adj)):
        for y in range(x + 1, len(adj)):
            diffs = {profiles[z][x] - profiles[z][y] for z in marks}
            if len(diffs) < 2:
                return False, (x, y, sorted(diffs))
    return True, None


def check(n, edge_b, types, mult, sink_edges):
    by_type = []
    next_node = 1 + n
    for count in mult:
        nodes = list(range(next_node, next_node + count))
        by_type.append(nodes)
        next_node += count
    sink_type = {z: i for i, nodes in enumerate(by_type) for z in nodes}
    type_edges = {
        tuple(sorted((sink_type[u], sink_type[v])))
        for u, v in sink_edges if sink_type[u] != sink_type[v]
    }
    connected, has_cycle = connected_type_graph(n, edge_b, types, type_edges)
    if not connected:
        return 0

    adj = [[] for _ in range(next_node)]
    for u in range(n):
        adj[0].append(1 + u)
        adj[1 + u].append(0)
    for u, v in edge_b:
        a, b = 1 + u, 1 + v
        adj[a].append(b)
        adj[b].append(a)
    for i, parent_set in enumerate(types):
        for z in by_type[i]:
            for u in parent_set:
                adj[z].append(1 + u)
                adj[1 + u].append(z)
    for u, v in sink_edges:
        adj[u].append(v)
        adj[v].append(u)

    cycle_rank = len(edge_b) + sum(
        mult[i] * (len(types[i]) - 1) for i in range(len(types))
    ) + len(sink_edges)
    debt = sum(t - 1 for t in mult)
    if cycle_rank < n - 1 + debt:
        raise AssertionError(("budget", n, edge_b, types, mult, sink_edges,
                              cycle_rank, debt))

    for deleted in range(len(adj)):
        source = 0 if deleted != 0 else 1
        dist = bfs(adj, source, deleted)
        if sum(d is not None for d in dist) != len(adj) - 1:
            raise AssertionError(("not 2-connected", n, edge_b, types, mult,
                                  sink_edges, deleted))

    marks0 = {0} | set(range(1, 1 + n))
    for nodes in by_type:
        marks0.update(nodes[:-1])
    good, why = is_drs(adj, sorted(marks0))
    if not good:
        raise AssertionError(("M0", n, edge_b, types, mult, sink_edges, why))

    for i, nodes in enumerate(by_type):
        for gate in nodes:
            if len(nodes) >= 2:
                marks = {0} | set(range(1, 1 + n))
                for j, other_nodes in enumerate(by_type):
                    omitted = (other_nodes[0] if j == i and
                               other_nodes[0] != gate else other_nodes[-1])
                    marks.update(z for z in other_nodes if z != omitted)
            elif has_cycle:
                marks = set(marks0) | {gate}
            else:
                x = next(iter(types[i]))
                marks = {0, gate} | (set(range(1, 1 + n)) - {1 + x})
                for j, other_nodes in enumerate(by_type):
                    if j != i:
                        marks.update(other_nodes[:-1])
            good, why = is_drs(adj, sorted(marks))
            if not good:
                raise AssertionError(("sink gate", n, edge_b, types, mult,
                                      sink_edges, gate, why))
    return 1


def main():
    random.seed(20261214)
    tested = 0
    for n in (2, 3):
        all_b = list(combinations(range(n), 2))
        all_f = [frozenset(c) for r in range(2, n + 1)
                 for c in combinations(range(n), r)]
        for mask_b in range(1 << len(all_b)):
            edge_b = [e for i, e in enumerate(all_b) if mask_b >> i & 1]
            for mask_f in range(1 << len(all_f)):
                types = [all_f[i] for i in range(len(all_f))
                         if mask_f >> i & 1]
                for mask_m in range(1 << len(types)):
                    mult = [1 + ((mask_m >> i) & 1)
                            for i in range(len(types))]
                    tested += check(n, edge_b, types, mult, [])

    all_b = list(combinations(range(4), 2))
    all_f = [frozenset(c) for r in range(2, 5)
             for c in combinations(range(4), r)]
    for _ in range(20_000):
        edge_b = [e for e in all_b if random.random() < 0.35]
        types = random.sample(all_f, random.randint(1, 5))
        mult = [random.randint(1, 3) for _ in types]
        sink_count = sum(mult)
        all_sinks = list(range(5, 5 + sink_count))
        sink_edges = [e for e in combinations(all_sinks, 2)
                      if random.random() < 0.18]
        tested += check(4, edge_b, types, mult, sink_edges)
    print(f"PASS {tested} connected configurations; exhaustive n<=3, "
          "20,000 seeded n=4 samples with arbitrary sink edges")


if __name__ == "__main__":
    main()
