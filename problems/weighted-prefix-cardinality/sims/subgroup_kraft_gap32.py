#!/usr/bin/env python3
"""Exact diagnostics for the subgroup-rank Bernoulli Kraft gap.

This is a finite diagnostic of an analytic theorem, not an exhaustive UD
classification.  All probability and linear-algebra calculations are rational.
The graph census is independent of literal-source folding and of first-return
truncation checks.  Python standard library only.
"""

from __future__ import annotations

import argparse
import itertools
import json
from collections import deque
from fractions import Fraction as Q
from random import Random


def inverse(a):
    n = len(a)
    b = [[Q(a[i][j]) for j in range(n)] +
         [Q(int(i == j)) for j in range(n)] for i in range(n)]
    for j in range(n):
        h = next(i for i in range(j, n) if b[i][j])
        b[j], b[h] = b[h], b[j]
        p = b[j][j]
        b[j] = [x / p for x in b[j]]
        for i in range(n):
            if i != j and b[i][j]:
                p = b[i][j]
                b[i] = [x - p * y for x, y in zip(b[i], b[j])]
    return [row[n:] for row in b]


def partial_bijections(n):
    for d in range(n + 1):
        for domain in itertools.combinations(range(n), d):
            for image in itertools.permutations(range(n), d):
                a = [-1] * n
                for x, y in zip(domain, image):
                    a[x] = y
                yield tuple(a)


def strongly_connected(maps):
    n = len(maps[0])
    adj = [[a[v] for a in maps if a[v] >= 0] for v in range(n)]
    rev = [[] for _ in range(n)]
    for u, row in enumerate(adj):
        for v in row:
            rev[v].append(u)
    for graph in (adj, rev):
        seen, todo = {0}, [0]
        while todo:
            for v in graph[todo.pop()]:
                if v not in seen:
                    seen.add(v)
                    todo.append(v)
        if len(seen) != n:
            return False
    return True


def transitions(maps, probs):
    n = len(maps[0])
    p = [[Q(0) for _ in range(n)] for _ in range(n)]
    for a, w in zip(maps, probs):
        for u, v in enumerate(a):
            if v >= 0:
                p[u][v] += w
    return p


def defect_path(maps, root, incoming=False):
    """Return original directed labeled edges and the deficient endpoint.

    For incoming=True the stored edge list points from the deficient endpoint
    to root.  Breadth-first traversal itself is in the reverse graph.
    """
    n, k = len(maps[0]), len(maps)
    use = [list(a) for a in maps]
    if incoming:
        use = [[-1] * n for _ in maps]
        for letter, a in enumerate(maps):
            for u, v in enumerate(a):
                if v >= 0:
                    assert use[letter][v] == -1
                    use[letter][v] = u
    queue = deque([root])
    prev = {root: None}
    while queue:
        u = queue.popleft()
        if any(a[u] < 0 for a in use):
            end = u
            walk = []
            while prev[u] is not None:
                v, letter = prev[u]
                walk.append((u, letter, v) if incoming else (v, letter, u))
                u = v
            if not incoming:
                walk.reverse()
            missing = tuple(i for i, a in enumerate(use) if a[end] < 0)
            return walk, end, missing
        for letter, a in enumerate(use):
            v = a[u]
            assert v >= 0
            if v not in prev:
                prev[v] = (u, letter)
                queue.append(v)
    raise AssertionError("No defect in an incomplete strongly connected core")


def exact_core_checks(maps, probs):
    n, k = len(maps[0]), len(maps)
    assert n >= 1 and k >= 2 and sum(probs) == 1 and min(probs) > 0
    assert strongly_connected(maps)
    e = sum(v >= 0 for a in maps for v in a)
    assert e >= n
    for a in maps:
        image = [v for v in a if v >= 0]
        assert len(image) == len(set(image))
    rank = e - n + 1
    if e == k * n:
        assert rank - 1 == n * (k - 1)
        return None
    cap = 1 + (rank - 1) // (k - 1)
    p = transitions(maps, probs)
    rowdef = [1 - sum(row) for row in p]
    coldef = [1 - sum(p[i][j] for i in range(n)) for j in range(n)]
    assert min(rowdef + coldef) >= 0
    green = inverse([[int(i == j) - p[i][j] for j in range(n)]
                     for i in range(n)])
    minimum_ratio = None
    for root in range(n):
        u = green[root]
        assert min(u) >= 0 and u[root] > 0
        for j in range(n):
            assert u[j] - sum(u[i] * p[i][j] for i in range(n)) == int(j == root)
        gap = 1 / u[root]
        # A separate killed first-hit solve checks the renewal interpretation.
        others = [i for i in range(n) if i != root]
        hit = [Q(int(i == root)) for i in range(n)]
        if others:
            ih = inverse([[int(i == j) - p[i][j] for j in others] for i in others])
            for ii, i in enumerate(others):
                hit[i] = sum(ih[ii][jj] * p[j][root] for jj, j in enumerate(others))
        first_return = sum(p[root][j] * hit[j] for j in range(n))
        assert 1 - first_return == gap
        energy2 = sum(probs[a] * (u[i] - u[j]) ** 2
                      for a, mapping in enumerate(maps)
                      for i, j in enumerate(mapping) if j >= 0)
        energy2 += sum((rowdef[i] + coldef[i]) * u[i] ** 2 for i in range(n))
        assert energy2 == 2 * u[root]
        po, vo, miss_o = defect_path(maps, root)
        pi, vi, miss_i = defect_path(maps, root, incoming=True)
        assert len(po) + 1 <= cap and len(pi) + 1 <= cap
        assert sum(probs[a] for a in miss_o) == rowdef[vo]
        assert sum(probs[a] for a in miss_i) == coldef[vi]
        channels = {}
        for edge in po:
            channels[edge] = channels.get(edge, 0) + 1
        for edge in pi:
            channels[edge] = channels.get(edge, 0) - 1
        assert set(channels.values()) <= {-1, 0, 1}
        telescoping = sum(s * (u[i] - u[j]) for (i, a, j), s in channels.items())
        assert telescoping + u[vo] + u[vi] == 2 * u[root]
        selected_energy = sum(probs[a] * (u[i] - u[j]) ** 2
                              for (i, a, j), s in channels.items() if s)
        selected_energy += rowdef[vo] * u[vo] ** 2 + coldef[vi] * u[vi] ** 2
        resistance = sum(1 / probs[a] for (i, a, j), s in channels.items() if s)
        resistance += 1 / rowdef[vo] + 1 / coldef[vi]
        assert selected_energy <= energy2
        assert 4 * u[root] ** 2 <= resistance * selected_energy
        assert gap >= 2 / resistance
        assert gap >= 2 * min(probs) / (len(po) + len(pi) + 2)
        assert gap >= min(probs) / cap
        if len(set(probs)) == 1:
            d, j = divmod(rank - 1, k - 1)
            j += 1
            uniform_bound = 1 / (k * (Q(d) + Q(1, k - j)))
            assert gap >= uniform_bound
        ratio = gap * cap / min(probs)
        if minimum_ratio is None or ratio < minimum_ratio:
            minimum_ratio = ratio
    return {"rank": rank, "vertices": n, "roots": n,
            "minimum_ratio": minimum_ratio, "green": green}


def folded_positive_core(words, alphabet="ab"):
    # Independent literal input -> flower -> outgoing AND incoming folds.
    parent = [0]
    edges = []
    for word in words:
        assert word
        u = 0
        for j, a in enumerate(word):
            if j == len(word) - 1:
                v = 0
            else:
                v = len(parent)
                parent.append(v)
            edges.append((u, alphabet.index(a), v))
            u = v

    def find(x):
        while parent[x] != x:
            parent[x] = parent[parent[x]]
            x = parent[x]
        return x

    def union(a, b):
        a, b = find(a), find(b)
        if a != b:
            parent[max(a, b)] = min(a, b)
            return True
        return False

    while True:
        change = False
        out, inc = {}, {}
        for u, a, v in edges:
            u, v = find(u), find(v)
            if (u, a) in out:
                change |= union(v, out[u, a])
            else:
                out[u, a] = v
            if (v, a) in inc:
                change |= union(u, inc[v, a])
            else:
                inc[v, a] = u
        if not change:
            break
    vertices = sorted({find(0)} | {find(x) for u, a, v in edges for x in (u, v)})
    rename = {v: i for i, v in enumerate(vertices)}
    assert rename[find(0)] == 0
    maps = [[-1] * len(vertices) for _ in alphabet]
    for u, a, v in edges:
        u, v = rename[find(u)], rename[find(v)]
        assert maps[a][u] in (-1, v)
        maps[a][u] = v
    maps = tuple(tuple(a) for a in maps)
    assert strongly_connected(maps)
    rank = sum(v >= 0 for a in maps for v in a) - len(vertices) + 1
    assert rank <= len(words)
    for word in words:
        v = 0
        for a in word:
            v = maps[alphabet.index(a)][v]
            assert v >= 0
        assert v == 0
    return maps


def ud(words):
    words = tuple(words)
    if not words or any(not w for w in words) or len(words) != len(set(words)):
        return False
    residual = {v[len(u):] for u in words for v in words
                if u != v and v.startswith(u)}
    seen = set()
    while residual - seen:
        r = (residual - seen).pop()
        if not r:
            return False
        seen.add(r)
        for w in words:
            if r.startswith(w):
                residual.add(r[len(w):])
            if w.startswith(r):
                residual.add(w[len(r):])
    return True


def mass(words, probs, alphabet="ab"):
    total = Q(0)
    for word in words:
        term = Q(1)
        for a in word:
            term *= probs[alphabet.index(a)]
        total += term
    return total


def path_core(m, k=2, first_letter=0):
    assert m >= 1 and k >= 2
    maps = [[-1] * m for _ in range(k)]
    for j in range(m - 1):
        a = (first_letter + j) % 2
        maps[a][j] = j + 1
        maps[a][j + 1] = j
    # Root's unused binary letter is a loop.  The other endpoint stays deficient.
    if m == 1:
        maps[1 - first_letter][0] = 0
    else:
        maps[1 - first_letter][0] = 0
    for a in range(2, k):
        maps[a] = list(range(m))
    return tuple(tuple(a) for a in maps)


def rank_path_core(rank, k):
    """Sharp uniform-law core at every positive rank and alphabet size."""
    assert rank >= 1 and k >= 2
    d, j0 = divmod(rank - 1, k - 1)
    j = j0 + 1
    if d == 0:
        return tuple((0 if a < j else -1,) for a in range(k))
    maps = [list(a) for a in path_core(d + 1, k)]
    # Keep the backward edge and j-1 of the available k-2 extra loops.
    for a in range(j + 1, k):
        assert maps[a][d] == d
        maps[a][d] = -1
    return tuple(tuple(a) for a in maps)


def uniform_rank_checks():
    count = 0
    for k in range(2, 6):
        for rank in range(1, 25):
            maps = rank_path_core(rank, k)
            result = exact_core_checks(maps, (Q(1, k),) * k)
            assert result["rank"] == rank
            d, j0 = divmod(rank - 1, k - 1)
            j = j0 + 1
            expected = 1 / (k * (Q(d) + Q(1, k - j)))
            assert 1 / result["green"][0][0] == expected
            count += 1
    return {"status": "PASS", "uniform_rank_exact": count,
            "alphabets": [2, 3, 4, 5], "ranks": [1, 24]}


def truncation_gap(maps, integer_weights, cutoff):
    """Exact first-return-prefix mass using a count DP, not path enumeration."""
    base = sum(integer_weights)
    n = len(maps[0])
    live = [0] * n
    live[0] = 1
    returned = 0
    scale = 1
    for _ in range(cutoff):
        nxt = [0] * n
        returned *= base
        scale *= base
        for u, count in enumerate(live):
            if not count:
                continue
            for a, weight in enumerate(integer_weights):
                v = maps[a][u]
                if v == 0:
                    returned += count * weight
                elif v > 0:
                    nxt[v] += count * weight
        live = nxt
    return Q(scale - returned, scale)


def graph_census(max_vertices=3, ternary=True):
    counts = {"binary_cores": 0, "binary_roots": 0,
              "ternary_cores": 0, "ternary_roots": 0}
    minimum = None
    binary_biases = (Q(1, 2), Q(2, 3))
    for k, limit in ((2, max_vertices), (3, min(max_vertices, 3) if ternary else 0)):
        for n in range(1, limit + 1):
            choices = tuple(partial_bijections(n))
            for maps in itertools.product(choices, repeat=k):
                e = sum(v >= 0 for a in maps for v in a)
                if e < n or e == k * n or not strongly_connected(maps):
                    continue
                weights = tuple((p, 1-p) for p in binary_biases) if k == 2 else ((Q(1, 2), Q(1, 3), Q(1, 6)),)
                for probs in weights:
                    result = exact_core_checks(maps, probs)
                    assert result is not None
                    if minimum is None or result["minimum_ratio"] < minimum:
                        minimum = result["minimum_ratio"]
                prefix = "binary" if k == 2 else "ternary"
                counts[prefix + "_cores"] += 1
                counts[prefix + "_roots"] += n
    counts["minimum_gap_over_bound"] = str(minimum)
    return counts


def source_checks(samples=30):
    rng = Random(2026121432)
    count = infinite = finite = 0
    examples = []
    for _ in range(samples):
        words = sorted({"".join(rng.choice("ab") for _ in range(rng.randrange(1, 13)))
                        for _ in range(rng.randrange(1, 11))})
        if not ud(words):
            continue
        maps = folded_positive_core(words)
        probs = (Q(2, 3), Q(1, 3))
        value = exact_core_checks(maps, probs)
        count += 1
        if value is None:
            finite += 1
            assert len(maps[0]) <= len(words) - 1
        else:
            infinite += 1
            delta = 1 - mass(words, probs)
            g = 1 / value["green"][0][0]
            assert delta >= g >= Q(1, 3 * value["rank"])
            if len(examples) < 6:
                examples.append({"words": words, "rank": value["rank"],
                                 "vertices": len(maps[0]), "delta": str(delta),
                                 "escape": str(g)})
    # Finite index is genuinely outside the conclusion, even n=rank=2.
    maps = folded_positive_core(["a", "ba"])
    assert maps == ((0,), (0,))
    assert ud(["a", "ba"])
    assert 1 - mass(["a", "ba"], (Q(2, 3), Q(1, 3))) == Q(1, 9)
    assert Q(1, 9) < Q(1, 6)
    return {"ud_samples": count, "infinite_index": infinite,
            "finite_index": finite, "examples": examples}


def sharpness_checks():
    uniform, biased, truncations = 0, 0, 0
    for k in range(2, 6):
        for m in range(1, 18):
            maps = path_core(m, k)
            probs = (Q(1, k),) * k
            result = exact_core_checks(maps, probs)
            assert result["rank"] == (k - 1) * m
            g = 1 / result["green"][0][0]
            assert g == Q(1, k * m)
            uniform += 1
    for m in range(1, 25):
        for first in (0, 1):
            maps = path_core(m, 2, first)
            result = exact_core_checks(maps, (Q(2, 3), Q(1, 3)))
            g = 1 / result["green"][0][0]
            if m % 2 == 0:
                expected = Q(4, 9 * m)
            else:
                expected = Q(4, 9 * m + (3 if first == 1 else -3))
            assert g == expected
            biased += 1
    for m in range(1, 13):
        maps = path_core(m)
        gap = truncation_gap(maps, (1, 1), 32 * m * m)
        assert Q(1, 2 * m) <= gap <= Q(1, 2 * m) * Q(m + 1, m)
        truncations += 1
    return {"uniform_exact": uniform, "biased_exact": biased,
            "finite_first_return_truncations": truncations}


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--max-vertices", type=int, default=3)
    ap.add_argument("--source-samples", type=int, default=30)
    ap.add_argument("--skip-ternary", action="store_true")
    args = ap.parse_args()
    report = {"status": "PASS", "seed": 2026121432,
              "graphs": graph_census(args.max_vertices, not args.skip_ternary),
              "literal_sources": source_checks(args.source_samples),
              "sharpness": sharpness_checks(),
              "uniform_rank_refinement": uniform_rank_checks()}
    print(json.dumps(report, indent=2))


if __name__ == "__main__":
    main()
