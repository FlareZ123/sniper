#!/usr/bin/env python3
"""Reproduce the bounded recovery checks for Agent17's three companions.

No third-party dependencies. Run from any directory:
  python recovery-check-agent17.py

The checks load exact sibling source files and record their SHA-256 hashes.
Historical pre-reset checks are intentionally not included in these totals.
"""
import hashlib
import itertools
import json
from pathlib import Path
import time
import types

FILENAMES = {
    "forest": "forest-stability-agent17.py",
    "events": "singleton-events-agent17.py",
    "fpt": "treewidth-gamma-stability-agent17.py",
}

def brute_gamma(adj, deleted=()):
    deleted = set(deleted)
    live = [u for u in range(len(adj)) if u not in deleted]
    if not live:
        return 0
    rem = {u: adj[u] - deleted for u in live}
    full = sum(1 << u for u in live)
    cover = {u: (1 << u) | sum(1 << v for v in rem[u]
                 if len(rem[u]) >= len(rem[v])) for u in live}
    for k in range(len(live) + 1):
        for selected in itertools.combinations(live, k):
            mask = 0
            for u in selected:
                mask |= cover[u]
            if mask == full:
                return k
    raise AssertionError("Selecting all surviving vertices must work")

def brute_stability(adj, gamma):
    n = len(adj)
    for k in range(1, n + 1):
        for deleted in itertools.combinations(range(n), k):
            if brute_gamma(adj, deleted) != gamma:
                return k
    raise AssertionError("Deleting all vertices changes a nonempty optimum")

def graphs(n):
    pairs = list(itertools.combinations(range(n), 2))
    for mask in range(1 << len(pairs)):
        adj = [set() for _ in range(n)]
        for i, (u, v) in enumerate(pairs):
            if (mask >> i) & 1:
                adj[u].add(v)
                adj[v].add(u)
        yield adj

def is_forest(adj):
    parent = list(range(len(adj)))
    def find(u):
        while parent[u] != u:
            parent[u] = parent[parent[u]]
            u = parent[u]
        return u
    for u in range(len(adj)):
        for v in adj[u]:
            if u < v:
                a, b = find(u), find(v)
                if a == b:
                    return False
                parent[a] = b
    return True

def prufer_trees(n):
    for code in itertools.product(range(n), repeat=n - 2):
        degree = [1] * n
        for u in code:
            degree[u] += 1
        adj = [set() for _ in range(n)]
        for u in code:
            leaf = next(v for v in range(n) if degree[v] == 1)
            adj[u].add(leaf)
            adj[leaf].add(u)
            degree[u] -= 1
            degree[leaf] -= 1
        u, v = [u for u in range(n) if degree[u] == 1]
        adj[u].add(v)
        adj[v].add(u)
        yield adj

def make_graph(n, edges):
    adj = [set() for _ in range(n)]
    for u, v in edges:
        adj[u].add(v)
        adj[v].add(u)
    return adj

def verify(sources=None):
    start = time.perf_counter()
    if sources is None:
        here = Path(__file__).resolve().parent
        sources = {key: (here / name).read_text()
                   for key, name in FILENAMES.items()}
    modules = {}
    for key, source in sources.items():
        module = types.ModuleType("checked_" + key)
        exec(compile(source, FILENAMES[key], "exec"), module.__dict__)
        modules[key] = module
    f, e, p = (modules[key] for key in ("forest", "events", "fpt"))
    def check_solution(adj, answer):
        g = brute_gamma(adj)
        assert answer["gamma"] == g
        optimum = brute_stability(adj, g)
        assert answer["stability"] == optimum
        assert len(answer["witness"]) == optimum
        after = brute_gamma(adj, answer["witness"])
        assert answer["gamma_after"] == after != g
    forest_count = forest_responses = event_count = event_responses = 0
    fpt_count = 0
    for n in range(1, 6):
        for adj in graphs(n):
            data = e.generate_events(adj)
            assert data["adjacency_scan_upper_bound"] <= data["six_k_m"]
            for deleted in range(n):
                rem = {u: adj[u] - {deleted}
                       for u in range(n) if u != deleted}
                expected = {(u, v): (len(rem[u]) >= len(rem[v]),
                                      len(rem[v]) >= len(rem[u]))
                            for u in rem for v in rem[u] if u < v}
                assert e.relations_after_deletion(data, deleted) == expected
            event_count += 1
            event_responses += n
            if is_forest(adj):
                answer = f.analyze(adj)
                check_solution(adj, answer)
                assert answer["singleton_gamma"] == [
                    brute_gamma(adj, [v]) for v in range(n)]
                forest_count += 1
                forest_responses += n
            if n <= 4:
                check_solution(adj, p.analyze(adj))
                fpt_count += 1
    for adj in prufer_trees(6):
        answer = f.analyze(adj)
        check_solution(adj, answer)
        assert answer["singleton_gamma"] == [
            brute_gamma(adj, [v]) for v in range(6)]
        forest_count += 1
        forest_responses += 6
    examples = {
        "path_5": make_graph(5, [(i, i+1) for i in range(4)]),
        "star_7": make_graph(7, [(0, i) for i in range(1, 7)]),
        "cycle_6": make_graph(6, [(i, (i+1) % 6) for i in range(6)]),
        "binary_tree_7": make_graph(7, [(0,1),(0,2),(1,3),(1,4),(2,5),(2,6)]),
        "branched_tree_8": make_graph(8, [(0,1),(0,2),(0,3),(1,4),(2,5),(4,6),(5,7)]),
        "complete_bipartite_3_3": make_graph(6, [(u,v) for u in range(3)
                                                for v in range(3,6)]),
        "four_isolates": make_graph(4, []),
    }
    targets = {}
    for name, adj in examples.items():
        targets[name] = p.analyze(adj)
        check_solution(adj, targets[name])
    reverse = p.analyze(examples["cycle_6"], list(reversed(range(6))))
    check_solution(examples["cycle_6"], reverse)
    targets["cycle_6_reverse_order"] = reverse
    assert f.analyze([])["stability"] is None
    assert p.analyze([])["stability"] is None
    assert e.generate_events([])["event_count"] == 0
    return {
        "status": "PASS",
        "fresh_reconstructed_source": True,
        "historical_checks_excluded": True,
        "source_sha256": {FILENAMES[key]: hashlib.sha256(source.encode()).hexdigest()
                          for key, source in sources.items()},
        "forest": {"graphs": forest_count, "singleton_responses": forest_responses,
                   "scope": "All labeled forests through order 5; all 1296 labeled trees of order 6."},
        "events": {"graphs": event_count, "singleton_responses": event_responses,
                   "scope": "All labeled simple graphs through order 5."},
        "fpt": {"exhaustive_graphs": fpt_count,
                "scope": "All labeled simple graphs through order 4.",
                "targeted": targets},
        "empty_boundary": "PASS",
        "seconds": round(time.perf_counter() - start, 3),
    }

if __name__ == "__main__":
    print(json.dumps(verify(), indent=2))
