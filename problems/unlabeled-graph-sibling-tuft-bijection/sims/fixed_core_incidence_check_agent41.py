#!/usr/bin/env python3
"""Exact checks for the tagged fixed-core incidence involution (standard library).

Run:
    python3 fixed_core_incidence_check_agent41.py
The checker reconstructs the core packets from the graph, preserving private
branch weights, and verifies the map in both directions.
"""
import itertools
import json
import random
from collections import Counter

def add(g, u, v):
    assert u != v
    g[u].add(v)
    g[v].add(u)

def new_vertex(g):
    g.append(set())
    return len(g) - 1

def core_graph(n, edges):
    g = [set() for _ in range(n)]
    for u, v in edges:
        add(g, u, v)
    return tuple(tuple(sorted(ns)) for ns in g)

def cores():
    cycle = lambda n: core_graph(n, [(i, (i + 1) % n) for i in range(n)])
    return {
        "C4": cycle(4),
        "C5": cycle(5),
        "K2_3": core_graph(5, [(i, j) for i in (0, 1) for j in (2, 3, 4)]),
        "3-sun": core_graph(6, [(0, 1), (1, 2), (2, 0), (3, 0), (3, 1),
                              (4, 1), (4, 2), (5, 2), (5, 0)]),
        "two_C4_one_vertex": core_graph(7, [(0, 1), (1, 2), (2, 3), (3, 0),
                                              (0, 4), (4, 5), (5, 6), (6, 0)]),
    }

def model(core, packets, branches):
    assert len(core) == len(packets) == len(branches)
    return core, tuple(packets), tuple(tuple(sorted(bs)) for bs in branches)

def build(data):
    core, packets, branches = data
    r = len(core)
    assert r > 1 and min(map(len, core)) >= 2
    assert len({frozenset(ns) | {v} for v, ns in enumerate(core)}) == r
    g = []
    core_packets = []
    for a, b in packets:
        assert a >= 1 and b >= 0 and (a - 1) * b == 0
        aa = [new_vertex(g) for _ in range(a)]
        core_packets.append(aa)
        for u, v in itertools.combinations(aa, 2):
            add(g, u, v)
    for u, ns in enumerate(core):
        for v in ns:
            if u < v:
                for x in core_packets[u]:
                    for y in core_packets[v]:
                        add(g, x, y)
    for v, (a, b) in enumerate(packets):
        for _ in range(b):
            add(g, core_packets[v][0], new_vertex(g))
    for port, codes in enumerate(branches):
        for code in codes:
            nodes = []
            def allocate(c, parent=None):
                kind, weight, children = c
                idx = len(nodes)
                vertices = [new_vertex(g) for _ in range(weight if kind == "C" else 1)]
                nodes.append({"kind": kind, "weight": weight, "vertices": vertices,
                              "parent": parent, "children": []})
                for child in children:
                    assert child[0] != kind
                    nodes[idx]["children"].append(allocate(child, idx))
                return idx
            root = allocate(code)
            for idx, node in enumerate(nodes):
                neighbours = node["children"] + ([] if node["parent"] is None else [node["parent"]])
                q = len(neighbours) + (idx == root)
                if node["kind"] == "C":
                    assert node["weight"] >= 1 and q + node["weight"] >= 3
                    bag = list(node["vertices"])
                    for j in neighbours:
                        assert nodes[j]["kind"] == "S"
                        bag.extend(nodes[j]["vertices"])
                    if idx == root:
                        bag.extend(core_packets[port])
                    for u, v in itertools.combinations(bag, 2):
                        add(g, u, v)
                else:
                    assert node["weight"] >= 0 and q + node["weight"] >= 2
                    v = node["vertices"][0]
                    for _ in range(node["weight"]):
                        add(g, v, new_vertex(g))
                    if idx == root:
                        for x in core_packets[port]:
                            add(g, v, x)
    return g

def true_classes(g):
    groups = {}
    items = g.items() if isinstance(g, dict) else enumerate(g)
    for v, ns in items:
        groups.setdefault(frozenset(ns) | {v}, []).append(v)
    return sorted((tuple(sorted(vs)) for vs in groups.values()), key=min)

def quotient(g, classes):
    index = {v: i for i, cc in enumerate(classes) for v in cc}
    out = {i: set() for i in range(len(classes))}
    for i, cc in enumerate(classes):
        for v in cc:
            out[i].update(index[w] for w in g[v] if index[w] != i)
    return out

def surviving_core_atoms(q):
    g = {v: set(ns) for v, ns in q.items()}
    origins = {v: {v} for v in g}
    while True:
        before = len(g)
        leaves = {v for v, ns in g.items() if len(ns) == 1}
        if leaves:
            g = {v: ns - leaves for v, ns in g.items() if v not in leaves}
            origins = {v: origins[v] for v in g}
        classes = true_classes(g)
        if len(classes) < len(g):
            g = quotient(g, classes)
            origins = {i: set().union(*(origins[v] for v in cc))
                       for i, cc in enumerate(classes)}
        if len(g) == before:
            break
    assert all(len(origins[v]) == 1 for v in g)
    return sorted(next(iter(origins[v])) for v in g)

def decode_branch(g, component, port):
    simp = [v for v in component if len(g[v]) >= 2
            and all(w in g[u] for u, w in itertools.combinations(g[v], 2))]
    ss = set(simp)
    support = sorted(v for v in component if len(g[v]) >= 2 and v not in ss)
    groups = {}
    for v in simp:
        groups.setdefault(frozenset(g[v]) | {v}, []).append(v)
    private = sorted((tuple(sorted(vs)) for vs in groups.values()), key=min)
    c = len(private)
    nodes = [("C", len(pp)) for pp in private]
    nodes += [("S", sum(len(g[w]) == 1 for w in g[v])) for v in support]
    incidence = [set() for _ in nodes]
    for i, pp in enumerate(private):
        for j, v in enumerate(support):
            if v in g[pp[0]]:
                incidence[i].add(c + j)
                incidence[c + j].add(i)
    root_c = [i for i, pp in enumerate(private) if port in g[pp[0]]]
    if root_c:
        assert len(root_c) == 1
        root = root_c[0]
        assert g[port] & component == set(private[root]) | {
            support[j - c] for j in incidence[root]}
    else:
        root_s = [c + j for j, v in enumerate(support) if port in g[v]]
        assert len(root_s) == 1
        root = root_s[0]
        assert g[port] & component == {support[root - c]}
    assert sum(map(len, incidence)) == 2 * (len(nodes) - 1)
    seen = set()
    def rooted(v, parent=None):
        assert v not in seen
        seen.add(v)
        kind, w = nodes[v]
        q = len(incidence[v]) + (v == root)
        assert q + w >= (3 if kind == "C" else 2)
        children = [rooted(u, v) for u in incidence[v] if u != parent]
        return kind, w, tuple(sorted(children))
    answer = rooted(root)
    assert len(seen) == len(nodes)
    return answer

def decode(g):
    initial_classes = true_classes(g)
    q = quotient(g, initial_classes)
    atoms = surviving_core_atoms(q)
    atoms.sort(key=lambda a: min(initial_classes[a]))
    core_packets = [initial_classes[a] for a in atoms]
    r = len(atoms)
    atom_index = {a: v for v, a in enumerate(atoms)}
    core = tuple(tuple(sorted(atom_index[w] for w in q[a] if w in atom_index))
                 for a in atoms)
    core_vertices = set().union(*(set(cc) for cc in core_packets))
    # Crucial: collapse only core packets in the ORIGINAL graph.
    partitions = core_packets + [(v,) for v in range(len(g)) if v not in core_vertices]
    g0dict = quotient(g, partitions)
    g0 = [g0dict[i] for i in range(len(g0dict))]
    outside = set(range(r, len(g0)))
    b = [0] * r
    branches = [[] for _ in range(r)]
    while outside:
        start = min(outside)
        component, todo = {start}, [start]
        outside.remove(start)
        while todo:
            v = todo.pop()
            for w in g0[v] & outside:
                outside.remove(w)
                component.add(w)
                todo.append(w)
        ports = set().union(*(g0[v] & set(range(r)) for v in component))
        assert len(ports) == 1
        port = next(iter(ports))
        if len(component) == 1:
            assert len(g0[start]) == 1
            b[port] += 1
        else:
            branches[port].append(decode_branch(g0, component, port))
    packets = [(len(cc), b[v]) for v, cc in enumerate(core_packets)]
    assert all((a - 1) * ell == 0 for a, ell in packets)
    return model(core, packets, branches)

def swap_branch(code):
    kind, w, children = code
    return ("S" if kind == "C" else "C",
            w - 1 if kind == "C" else w + 1,
            tuple(sorted(swap_branch(ch) for ch in children)))

def swap(data):
    core, packets, branches = data
    return model(core, [(b + 1, a - 1) for a, b in packets],
                 [[swap_branch(code) for code in bs] for bs in branches])

def statistics(g):
    s = max(Counter(frozenset(ns) | {v} for v, ns in enumerate(g)).values()) - 1
    t = max(sum(len(g[w]) == 1 for w in ns) for ns in g)
    return s, t

def check(data):
    g = build(data)
    recovered = decode(g)
    assert recovered == data
    target = swap(recovered)
    h = build(target)
    assert decode(h) == target
    assert swap(decode(h)) == data
    assert len(g) == len(h)
    assert statistics(h) == statistics(g)[::-1]
    assert build(swap(decode(h))) == g
    return len(g)

def branch_codes(max_nodes):
    trees = {1: {()}}
    for n in range(2, max_nodes + 1):
        choices = [(k, tree) for k in range(1, n) for tree in sorted(trees[k])]
        out = set()
        def collect(left, start, children):
            if left == 0:
                out.add(tuple(sorted(children)))
            for i in range(start, len(choices)):
                k, tree = choices[i]
                if k <= left:
                    collect(left - k, i, children + [tree])
        collect(n - 1, 0, [])
        trees[n] = out
    def decorate(shape, kind):
        child_options = [decorate(child, "S" if kind == "C" else "C") for child in shape]
        q = len(shape) + 1
        candidates = (1, 2) if kind == "C" else (0, 1)
        weights = [w for w in candidates if q + w >= (3 if kind == "C" else 2)]
        return {(kind, w, tuple(sorted(cs)))
                for cs in itertools.product(*child_options) for w in weights}
    by_size = {}
    for n, shapes in trees.items():
        answers = set()
        for shape in shapes:
            answers.update(decorate(shape, "C"))
            answers.update(decorate(shape, "S"))
        by_size[n] = sorted(answers)
    return by_size

def main():
    by_size = branch_codes(6)
    branches = [code for n in sorted(by_size) for code in by_size[n]]
    assert [len(by_size[n]) for n in range(1, 7)] == [2, 4, 12, 36, 120, 408]
    all_cores = cores()
    exhaustive = 0
    maximum_order = 0
    for core in all_cores.values():
        r = len(core)
        templates = [
            [(1, 0)] * r,
            [(2, 0)] + [(1, 1) if v % 2 else (3, 0) for v in range(1, r)],
            [(1, 2)] + [(2, 0) if v % 2 else (1, 1) for v in range(1, r)],
        ]
        for code in branches:
            bb = [[code]] + [[] for _ in range(r - 1)]
            for packets in templates:
                maximum_order = max(maximum_order, check(model(core, packets, bb)))
                exhaustive += 1
    assert exhaustive == 8730
    rng = random.Random(41020261130)
    small_branches = [code for n in range(1, 5) for code in by_size[n]]
    options = [(1, 0), (2, 0), (3, 0), (1, 1), (1, 2)]
    random_cases = 240
    for _ in range(random_cases):
        core = rng.choice(list(all_cores.values()))
        r = len(core)
        packets = [rng.choice(options) for _ in range(r)]
        bb = [[rng.choice(small_branches) for _ in range(rng.randrange(3))]
              for _ in range(r)]
        maximum_order = max(maximum_order, check(model(core, packets, bb)))
    print(json.dumps({
        "status": "pass",
        "cores": list(all_cores),
        "unlabelled_weighted_rooted_branch_codes_by_node_count":
            {str(n): len(by_size[n]) for n in by_size},
        "total_branch_codes": len(branches),
        "core_packet_templates_per_core": 3,
        "single_branch_cases": exhaustive,
        "seeded_multiple_branch_cases": random_cases,
        "random_seed": 41020261130,
        "total_graph_pairs": exhaustive + random_cases,
        "maximum_graph_order": maximum_order,
        "checks": [
            "canonical original true-twin quotient",
            "literal surviving reduced core and lifted packets",
            "recovery after collapsing only core packets",
            "rooted branch reconstruction",
            "direct graph sibling and tuft statistics",
            "order preservation",
            "two-sided inverse and exact double reconstruction",
        ],
    }, indent=2, sort_keys=True))

if __name__ == "__main__":
    main()
