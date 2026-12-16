#!/usr/bin/env python3
"""Exact checks of the incidence-transpose four-statistic theorem.

Standard library only. Run:
    python3 incidence_transpose_check_agent41.py
The test exhausts 5,821 admissible connected labelled incidence models with
1 <= |C|, |S| <= 3, private weights in {1,2}, and leaf weights in {0,1}.
It also checks clique/star exceptions, book graphs, and two named examples.
"""
import itertools
import json
from collections import Counter

def graph(n):
    return [set() for _ in range(n)]

def add_edge(g, u, v):
    assert u != v
    g[u].add(v)
    g[v].add(u)

def normalize(m, leaves, neighbours):
    return tuple(m), tuple(leaves), tuple(tuple(sorted(ns)) for ns in neighbours)

def admissible(model):
    m, leaves, neighbours = model
    c, s = len(m), len(leaves)
    if c + s == 0 or len(neighbours) != c:
        return False
    if any(w < 1 for w in m) or any(w < 0 for w in leaves):
        return False
    if any(len(set(ns)) != len(ns) or any(j < 0 or j >= s for j in ns) for ns in neighbours):
        return False
    degrees_s = [sum(j in ns for ns in neighbours) for j in range(s)]
    if any(len(neighbours[i]) + m[i] < 3 for i in range(c)):
        return False
    if any(degrees_s[j] + leaves[j] < 2 for j in range(s)):
        return False
    h = graph(c + s)
    for i, ns in enumerate(neighbours):
        for j in ns:
            add_edge(h, i, c + j)
    seen, todo = {0}, [0]
    while todo:
        for w in h[todo.pop()]:
            if w not in seen:
                seen.add(w)
                todo.append(w)
    return len(seen) == c + s

def realize(model):
    assert admissible(model)
    m, leaves, neighbours = model
    s = len(leaves)
    n = sum(m) + sum(1 + ell for ell in leaves)
    g = graph(n)
    nxt = s
    for weight, ns in zip(m, neighbours):
        private = list(range(nxt, nxt + weight))
        nxt += weight
        bag = private + list(ns)
        for u, v in itertools.combinations(bag, 2):
            add_edge(g, u, v)
    for j, ell in enumerate(leaves):
        for _ in range(ell):
            add_edge(g, j, nxt)
            nxt += 1
    assert nxt == n
    return g

def nonleaf_simplicial(g):
    return [
        v for v, ns in enumerate(g)
        if len(ns) >= 2 and all(w in g[u] for u, w in itertools.combinations(ns, 2))
    ]

def recover(g):
    """Recover the canonical weighted incidence model of a realized graph."""
    simplicial = nonleaf_simplicial(g)
    simplicial_set = set(simplicial)
    supports = [v for v, ns in enumerate(g) if len(ns) >= 2 and v not in simplicial_set]
    s_index = {v: j for j, v in enumerate(supports)}
    classes = {}
    for v in simplicial:
        classes.setdefault(frozenset(g[v] | {v}), []).append(v)
    packets = sorted(classes.values(), key=min)
    m = [len(packet) for packet in packets]
    leaves = [sum(len(g[w]) == 1 for w in g[v]) for v in supports]
    neighbours = [
        sorted(s_index[w] for w in g[packet[0]] if w in s_index)
        for packet in packets
    ]
    closed = [g[v] | {v} for v in simplicial]
    for u, ns in enumerate(g):
        for v in ns:
            if u < v and len(g[u]) >= 2 and len(g[v]) >= 2:
                assert any(u in bag and v in bag for bag in closed)
    model = normalize(m, leaves, neighbours)
    assert admissible(model)
    return model

def transpose(model):
    m, leaves, neighbours = model
    return normalize(
        [ell + 1 for ell in leaves],
        [weight - 1 for weight in m],
        [[i for i, ns in enumerate(neighbours) if j in ns] for j in range(len(leaves))],
    )

def multiplicity_excess(keys):
    return max(Counter(keys).values(), default=1) - 1

def incidence_statistics(model):
    m, leaves, neighbours = model
    p = max((weight - 1 for weight in m), default=0)
    t = max(leaves, default=0)
    a = multiplicity_excess(
        tuple(i for i, ns in enumerate(neighbours) if j in ns)
        for j, ell in enumerate(leaves) if ell == 0
    )
    b = multiplicity_excess(
        ns for weight, ns in zip(m, neighbours) if weight == 1
    )
    return p, t, a, b

def graph_statistics(g):
    simplicial = nonleaf_simplicial(g)
    ss = set(simplicial)
    support = [v for v, ns in enumerate(g) if len(ns) >= 2 and v not in ss]
    closed = lambda v: tuple(sorted(g[v] | {v}))
    p = multiplicity_excess(closed(v) for v in simplicial)
    a = multiplicity_excess(closed(v) for v in support)
    b = multiplicity_excess(tuple(sorted(g[v])) for v in simplicial)
    s = multiplicity_excess(closed(v) for v in range(len(g)))
    t = max(sum(len(g[w]) == 1 for w in ns) for ns in g)
    return p, t, a, b, s

def check(model):
    assert admissible(model)
    g = realize(model)
    assert recover(g) == model
    dual_model = transpose(recover(g))
    assert admissible(dual_model)
    h = realize(dual_model)
    assert recover(h) == dual_model
    gg = realize(transpose(recover(h)))
    assert gg == g
    p, t, a, b = incidence_statistics(model)
    pp, tt, aa, bb = incidence_statistics(dual_model)
    assert (pp, tt, aa, bb) == (t, p, b, a)
    assert graph_statistics(g) == (p, t, a, b, max(p, a))
    assert graph_statistics(h) == (pp, tt, aa, bb, max(pp, aa))
    domain = a <= p and b <= t
    actual_swap = (max(pp, aa), tt) == (t, max(p, a))
    assert domain == actual_swap
    assert domain == (aa <= pp and bb <= tt)
    return len(g), domain

def main():
    count = 0
    domain_count = 0
    by_sizes = Counter()
    by_order = Counter()
    for c in range(1, 4):
        for s in range(1, 4):
            for bits in range(1 << (c * s)):
                neighbours = [
                    [j for j in range(s) if bits & (1 << (i * s + j))]
                    for i in range(c)
                ]
                for m in itertools.product((1, 2), repeat=c):
                    for leaves in itertools.product((0, 1), repeat=s):
                        model = normalize(m, leaves, neighbours)
                        if not admissible(model):
                            continue
                        n, domain = check(model)
                        count += 1
                        domain_count += domain
                        by_sizes[f"{c},{s}"] += 1
                        by_order[str(n)] += 1
    assert count == 5821
    extras = 0
    for n in range(3, 13):
        check(normalize([n], [], [[]]))
        check(normalize([], [n - 1], []))
        extras += 2
    for m in range(3, 11):
        book = normalize([1] * m, [0, 0], [(0, 1)] * m)
        check(book)
        assert incidence_statistics(book) == (0, 0, 1, m - 1)
        extras += 1
    strict_domain = normalize([2, 1], [0, 0], [(0, 1), (0, 1)])
    check(strict_domain)
    assert incidence_statistics(strict_domain) == (1, 0, 1, 0)
    core_change = normalize(
        [1, 1, 1], [0, 0, 0, 0],
        [(0, 1, 3), (0, 2, 3), (1, 2, 3)],
    )
    check(core_change)
    g, h = realize(core_change), realize(transpose(core_change))
    assert incidence_statistics(core_change) == (0, 0, 0, 0)
    assert sorted(map(len, g), reverse=True) == [6, 5, 5, 5, 3, 3, 3]
    assert sorted(map(len, h), reverse=True) == [5, 5, 5, 3, 2, 2, 2]
    extras += 2
    print(json.dumps({
        "status": "pass",
        "exhaustive_labelled_incidence_models": count,
        "models_in_exact_swap_domain": domain_count,
        "extra_cases": extras,
        "by_incidence_side_sizes": dict(sorted(by_sizes.items())),
        "by_graph_order": dict(sorted(by_order.items(), key=lambda kv: int(kv[0]))),
        "checks": [
            "canonical recovery",
            "admissibility after transposition",
            "double transposition",
            "four-statistic permutation",
            "direct graph statistics",
            "necessary and sufficient swap-domain inequalities",
            "swap-domain stability",
            "nontrivial reduced-core change example",
        ],
    }, indent=2, sort_keys=True))

if __name__ == "__main__":
    main()
