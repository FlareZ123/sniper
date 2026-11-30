#!/usr/bin/env python3
"""Exact local-complementation check for the six-type book orbit.

Standard library only. Run:
    python3 local_complementation_book_check_agent41.py
The proof is parameter-uniform; these checks are an implementation regression.
"""
import json
from collections import Counter, defaultdict

def graph(n, edges):
    g = [set() for _ in range(n)]
    for u, v in edges:
        assert u != v
        g[u].add(v)
        g[v].add(u)
    return g

def families(m):
    assert m >= 3
    n = m + 2
    a = graph(n, [(0, 1), (1, 2)] + [(0, v) for v in range(3, n)])
    b = graph(n, [(0, 1), (1, 2), (2, 0)] + [(0, v) for v in range(3, n)])
    c = graph(n, [(u, v) for u in (0, 1) for v in range(2, n)])
    d = graph(n, [(u, v) for u in range(m + 1) for v in range(u + 1, m + 1)] + [(0, m + 1)])
    e = graph(n, [(0, 1)] + [(u, v) for u in (0, 1) for v in range(2, n)])
    f = graph(n, [(u, v) for u in range(n) for v in range(u + 1, n) if (u, v) != (0, 1)])
    return dict(zip("ABCDEF", (a, b, c, d, e, f)))

def local_complement(g, v):
    h = [set(ns) for ns in g]
    ns = sorted(g[v])
    for i, u in enumerate(ns):
        for w in ns[i + 1:]:
            if w in h[u]:
                h[u].remove(w)
                h[w].remove(u)
            else:
                h[u].add(w)
                h[w].add(u)
    return h

def stats(g):
    closed = Counter(tuple(sorted(ns | {v})) for v, ns in enumerate(g))
    s = max(closed.values()) - 1
    t = max(sum(len(g[w]) == 1 for w in ns) for ns in g)
    return s, t

def signature_groups(g):
    groups = defaultdict(list)
    degrees = [len(ns) for ns in g]
    for v, ns in enumerate(g):
        key = degrees[v], tuple(sorted(degrees[w] for w in ns))
        groups[key].append(v)
    return groups

def explicit_isomorphism(g, h):
    """Try a canonical pairing of degree/neighbour-degree signature groups.

    Success is certified by checking every adjacency, so this function cannot
    produce a false positive. For the six families at m >= 3 these signature
    groups are twin classes or singletons, making the pairing sufficient.
    """
    if len(g) != len(h):
        return False
    gg, hh = signature_groups(g), signature_groups(h)
    if set(gg) != set(hh) or any(len(gg[k]) != len(hh[k]) for k in gg):
        return False
    mapping = {}
    for k in gg:
        mapping.update(zip(gg[k], hh[k]))
    return all({mapping[w] for w in g[v]} == h[mapping[v]] for v in range(len(g)))

def expected_transition(kind, v, m):
    if kind == "A":
        return "D" if v == 0 else "B" if v == 1 else "A"
    if kind == "B":
        return "F" if v == 0 else "A" if v in (1, 2) else "B"
    if kind == "C":
        return "F" if v < 2 else "E"
    if kind == "D":
        return "E" if v == 0 else "D" if v == m + 1 else "A"
    if kind == "E":
        return "D" if v < 2 else "C"
    if kind == "F":
        return "C" if v < 2 else "B"
    raise ValueError(kind)

def main():
    transitions = 0
    by_parameter = {}
    for m in range(3, 26):
        gs = families(m)
        expected_stats = {
            "A": (0, m - 1), "B": (1, m - 1), "C": (0, 0),
            "D": (m - 1, 1), "E": (1, 0), "F": (m - 1, 0),
        }
        assert len({tuple(sorted(map(len, g))) for g in gs.values()}) == 6
        for kind, g in gs.items():
            assert stats(g) == expected_stats[kind], (m, kind, stats(g))
            assert stats(g) != (0, 1)
            for v in range(m + 2):
                image = local_complement(g, v)
                target = expected_transition(kind, v, m)
                assert explicit_isomorphism(image, gs[target]), (m, kind, v, target)
                transitions += 1
        by_parameter[str(m)] = {
            "vertices": m + 2,
            "unlabelled_types": 6,
            "vertex_complementations_checked": 6 * (m + 2),
        }
    assert transitions == 2208
    print(json.dumps({
        "status": "pass",
        "parameters": [3, 25],
        "types_per_parameter": 6,
        "vertex_complementations_checked": transitions,
        "missing_target_statistic": [0, 1],
        "by_parameter": by_parameter,
    }, indent=2, sort_keys=True))

if __name__ == "__main__":
    main()
