#!/usr/bin/env python3
"""Constructive strong-domination stability DP with whole deletion profiles.

The theorem is FPT in supplied treewidth w plus the original optimum g.
This reference implementation accepts an elimination order and constructs
a corresponding nice decomposition. Its optional min-fill heuristic is
only a convenience, not an FPT algorithm for finding optimal treewidth.

Reconstructed 2026-11-30 after a workspace reset. No third-party libraries.
CLI:
  python treewidth-gamma-stability-agent17.py --adjacency '[[1],[0,2],[1]]'
"""
import argparse
import itertools
import json
from functools import lru_cache

U, D, P = 0, 1, 2

def validate(adjacency):
    n = len(adjacency)
    adj = [set(row) for row in adjacency]
    for u, row in enumerate(adj):
        if any(not isinstance(v, int) or v < 0 or v >= n or v == u
               for v in row):
            raise ValueError("Expected a simple graph on 0,...,n-1")
        for v in row:
            if u not in adj[v]:
                raise ValueError("Adjacency must be symmetric")
    return adj

def min_fill_order(adj):
    """Convenience heuristic; no optimal-width or FPT guarantee."""
    work = [set(row) for row in adj]
    live = set(range(len(adj)))
    order = []
    while live:
        def score(u):
            row = work[u]
            missing = sum(v not in work[x]
                          for x, v in itertools.combinations(row, 2))
            return missing, len(row), u
        u = min(live, key=score)
        row = list(work[u])
        for x, v in itertools.combinations(row, 2):
            work[x].add(v)
            work[v].add(x)
        for v in row:
            work[v].remove(u)
        live.remove(u)
        work[u].clear()
        order.append(u)
    return order

def nice_from_order(adj, order):
    """Return a postorder list of nice-decomposition nodes."""
    n = len(adj)
    if sorted(order) != list(range(n)):
        raise ValueError("Order must be a permutation of the vertices")
    rank = {u: i for i, u in enumerate(order)}
    work = [set(row) for row in adj]
    bags = [set() for _ in range(n + 1)]
    children = [[] for _ in range(n + 1)]
    for u in order:
        later = set(work[u])
        bags[u] = later | {u}
        parent = min(later, key=rank.get) if later else n
        children[parent].append(u)
        for x, v in itertools.combinations(later, 2):
            work[x].add(v)
            work[v].add(x)
        for v in later:
            work[v].remove(u)
        work[u].clear()
    hosted = [[] for _ in range(n + 1)]
    for u in range(n):
        for v in adj[u]:
            if u < v:
                host = u if rank[u] < rank[v] else v
                hosted[host].append((u, v))
    nodes = []
    degree = list(map(len, adj))
    def add(kind, bag, child=(), vertex=None, edge=None):
        bag = tuple(sorted(bag))
        if kind == "leaf":
            counts = {}
        elif kind == "intro":
            counts = dict(zip(nodes[child[0]]["bag"],
                              nodes[child[0]]["processed"]))
            counts[vertex] = 0
        elif kind == "forget":
            counts = dict(zip(nodes[child[0]]["bag"],
                              nodes[child[0]]["processed"]))
            assert counts.pop(vertex) == degree[vertex]
        elif kind == "edge":
            counts = dict(zip(nodes[child[0]]["bag"],
                              nodes[child[0]]["processed"]))
            for v in edge:
                counts[v] += 1
        else:
            left, right = (nodes[x] for x in child)
            counts = {v: a + b for v, a, b in
                      zip(bag, left["processed"], right["processed"])}
        node = {"kind": kind, "bag": bag, "children": tuple(child),
                "vertex": vertex, "edge": edge,
                "processed": tuple(counts[v] for v in bag)}
        nodes.append(node)
        return len(nodes) - 1
    def lift(node, target):
        current = set(nodes[node]["bag"])
        for u in sorted(current - target):
            current.remove(u)
            node = add("forget", current, (node,), vertex=u)
        for u in sorted(target - current):
            current.add(u)
            node = add("intro", current, (node,), vertex=u)
        return node
    top = {}
    for u in list(order) + [n]:
        branches = [lift(top[v], bags[u]) for v in children[u]]
        if branches:
            node = branches[0]
            for other in branches[1:]:
                node = add("join", bags[u], (node, other))
        else:
            node = lift(add("leaf", ()), bags[u])
        for edge in hosted[u]:
            assert set(edge) <= bags[u]
            node = add("edge", bags[u], (node,), edge=edge)
        top[u] = node
    assert top[n] == len(nodes) - 1 and nodes[-1]["bag"] == ()
    return nodes

def run_profiles(adj, nodes, budget, cap):
    """Return empty-root profiles and statistics.

    A key is (forgotten_deletions, z, a, c, entire_domination_table).
    Each value is a representative set of forgotten deleted vertices.
    Equal keys are merged. Different tables are NEVER minimized entrywise.
    """
    degree = list(map(len, adj))

    @lru_cache(None)
    def states(b):
        return tuple(itertools.product((U, D, P), repeat=b))

    def index(state):
        result = 0
        for value in state:
            result = 3 * result + value
        return result

    @lru_cache(None)
    def intro_table(phi, b, pos, deleted):
        out = [cap] * (3 ** (b + 1))
        choices = (U,) if deleted else (U, P)
        for state, cost in zip(states(b), phi):
            if cost >= cap:
                continue
            for value in choices:
                new = state[:pos] + (value,) + state[pos:]
                out[index(new)] = cost
        return tuple(out)

    @lru_cache(None)
    def edge_table(phi, b, i, j, forward, backward):
        out = [cap] * (3 ** b)
        for state, cost in zip(states(b), phi):
            if cost >= cap:
                continue
            new = list(state)
            if state[i] == P and state[j] != P and forward:
                new[j] = D
            if state[j] == P and state[i] != P and backward:
                new[i] = D
            dest = index(new)
            out[dest] = min(out[dest], cost)
        return tuple(out)

    @lru_cache(None)
    def forget_table(phi, b, pos, deleted):
        out = [cap] * (3 ** (b - 1))
        for state, cost in zip(states(b), phi):
            if cost >= cap:
                continue
            value = state[pos]
            if (deleted and value == P) or (not deleted and value == U):
                continue
            charge = int(not deleted and value == P)
            dest = index(state[:pos] + state[pos + 1:])
            out[dest] = min(out[dest], cost + charge, cap)
        return tuple(out)

    @lru_cache(None)
    def join_indices(b):
        triples = ((U, U, U), (U, D, D), (D, U, D),
                   (D, D, D), (P, P, P))
        return tuple((index(x[0] for x in choice),
                      index(x[1] for x in choice),
                      index(x[2] for x in choice))
                     for choice in itertools.product(triples, repeat=b))

    @lru_cache(None)
    def join_table(left, right, b):
        out = [cap] * (3 ** b)
        for i, j, dest in join_indices(b):
            out[dest] = min(out[dest], left[i] + right[j], cap)
        return tuple(out)

    def insert(seq, pos, value):
        return seq[:pos] + (value,) + seq[pos:]

    def remove(seq, pos):
        return seq[:pos] + seq[pos + 1:]

    tables = []
    peak = total = 0
    for node in nodes:
        bag = node["bag"]
        b = len(bag)
        kind = node["kind"]
        result = {}
        def put(key, witness):
            j, z, a, c, phi = key
            if j + sum(z) > budget:
                return
            for i, u in enumerate(bag):
                remaining_edges = degree[u] - node["processed"][i]
                if not (c[i] <= a[i] <= c[i] + remaining_edges):
                    return
            result.setdefault(key, witness)
        if kind == "leaf":
            put((0, (), (), (), (0,)), frozenset())
        elif kind == "intro":
            child = tables[node["children"][0]]
            u = node["vertex"]
            pos = bag.index(u)
            for (j, z, a, c, phi), witness in child.items():
                for deleted in (0, 1):
                    if j + sum(z) + deleted > budget:
                        continue
                    new_phi = intro_table(phi, b - 1, pos, deleted)
                    for lost in range(min(degree[u], budget - deleted) + 1):
                        put((j, insert(z, pos, deleted),
                             insert(a, pos, lost), insert(c, pos, 0),
                             new_phi), witness)
        elif kind == "edge":
            child = tables[node["children"][0]]
            u, v = node["edge"]
            i, h = bag.index(u), bag.index(v)
            for (j, z, a, c, phi), witness in child.items():
                new_c = list(c)
                new_c[i] += z[h]
                new_c[h] += z[i]
                new_phi = phi
                if not z[i] and not z[h]:
                    du, dv = degree[u] - a[i], degree[v] - a[h]
                    new_phi = edge_table(phi, b, i, h, du >= dv, dv >= du)
                put((j, z, a, tuple(new_c), new_phi), witness)
        elif kind == "forget":
            child_node = nodes[node["children"][0]]
            child = tables[node["children"][0]]
            u = node["vertex"]
            pos = child_node["bag"].index(u)
            for (j, z, a, c, phi), witness in child.items():
                if c[pos] != a[pos]:
                    continue
                new_phi = forget_table(phi, b + 1, pos, z[pos])
                new_witness = witness | {u} if z[pos] else witness
                put((j + z[pos], remove(z, pos), remove(a, pos),
                     remove(c, pos), new_phi), new_witness)
        elif kind == "join":
            left = tables[node["children"][0]]
            right = tables[node["children"][1]]
            groups = {}
            for key, witness in right.items():
                groups.setdefault((key[1], key[2]), []).append((key, witness))
            for (jl, z, a, cl, pl), wl in left.items():
                for (jr, zr, ar, cr, pr), wr in groups.get((z, a), ()):
                    if jl + jr + sum(z) > budget:
                        continue
                    c = tuple(x + y for x, y in zip(cl, cr))
                    if any(x > y for x, y in zip(c, a)):
                        continue
                    phi = join_table(pl, pr, b)
                    put((jl + jr, z, a, c, phi), wl | wr)
        else:
            raise ValueError("Unknown nice-decomposition node type")
        tables.append(result)
        peak = max(peak, len(result))
        total += len(result)
    return tables[-1], {"peak_profiles": peak, "total_profiles": total,
                        "nice_nodes": len(nodes)}

def analyze(adjacency, order=None):
    adj = validate(adjacency)
    n = len(adj)
    if not n:
        return {"gamma": 0, "stability": None, "witness": [],
                "gamma_after": None, "width": 0, "order": []}
    order = min_fill_order(adj) if order is None else list(order)
    nodes = nice_from_order(adj, order)
    original, _ = run_profiles(adj, nodes, 0, n + 1)
    assert len(original) == 1
    g = next(iter(original))[4][0]
    budget = min(map(len, adj)) + 1
    root, stats = run_profiles(adj, nodes, budget, g + 1)
    candidates = [(key[0], sorted(witness), key[4][0])
                  for key, witness in root.items()
                  if key[0] > 0 and key[4][0] != g]
    stability, witness, capped_after = min(candidates)
    assert len(witness) == stability
    deleted = set(witness)
    live = [u for u in range(n) if u not in deleted]
    if live:
        relabel = {u: i for i, u in enumerate(live)}
        residual = [{relabel[v] for v in adj[u] if v not in deleted}
                    for u in live]
        residual_order = [relabel[u] for u in order if u not in deleted]
        residual_nodes = nice_from_order(residual, residual_order)
        exact, _ = run_profiles(residual, residual_nodes, 0, len(live) + 1)
        gamma_after = next(iter(exact))[4][0]
    else:
        gamma_after = 0
    assert min(gamma_after, g + 1) == capped_after
    return {"gamma": g, "stability": stability, "witness": witness,
            "gamma_after": gamma_after, "capped_gamma_after": capped_after,
            "cap": g + 1, "width": max(len(x["bag"]) for x in nodes) - 1,
            "order": order, "stats": stats}

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--adjacency", required=True,
                        help="JSON adjacency list")
    parser.add_argument("--order", help="Optional JSON elimination order")
    args = parser.parse_args()
    order = json.loads(args.order) if args.order else None
    print(json.dumps(analyze(json.loads(args.adjacency), order), indent=2))
