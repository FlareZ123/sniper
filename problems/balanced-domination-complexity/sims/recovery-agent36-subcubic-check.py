#!/usr/bin/env python3
"""Exact checker for Agent 36's subcubic/high-girth BDF reduction.

Only the Python standard library is required. The checker exhausts Boolean
gate tables and the local P7/length-seven gadgets, constructs occurrence
systems and graphs, and obtains complete ternary censuses by rational RREF.
Full-graph censuses are run on the small cases; larger cases use the exact
occurrence-system census and verify every resulting graph labeling.
The manuscript, not these finite examples, proves the unbounded theorem.
"""
from collections import Counter, defaultdict, deque
from fractions import Fraction
from itertools import product
import json


def add_edge(edges, u, v):
    assert u != v
    e = tuple(sorted((u, v)))
    assert e not in edges
    edges.add(e)


def neighbors(n, edges):
    adj = [set() for _ in range(n)]
    for u, v in edges:
        adj[u].add(v); adj[v].add(u)
    return adj


def bdf(adj, f):
    return all(x in (-1, 0, 1) for x in f) and all(
        f[u] + sum(f[v] for v in adj[u]) == 0 for u in range(len(f)))


def census(rows, n):
    """All ternary vectors in an exact rational nullspace; free coordinates
    are actual matrix coordinates, not the manuscript's Boolean parameters."""
    a = [{j: Fraction(v) for j, v in row.items() if v} for row in rows]
    pivots = []; r = 0
    for c in range(n):
        pivot = next((i for i in range(r, len(a)) if a[i].get(c)), None)
        if pivot is None:
            continue
        a[r], a[pivot] = a[pivot], a[r]
        d = a[r][c]
        a[r] = {j: v / d for j, v in a[r].items()}
        for i in range(len(a)):
            if i == r or not a[i].get(c):
                continue
            d = a[i][c]
            row = a[i]
            for j, v in a[r].items():
                w = row.get(j, Fraction(0)) - d * v
                if w:
                    row[j] = w
                else:
                    row.pop(j, None)
        pivots.append(c); r += 1
        if r == len(a):
            break
    pset = set(pivots)
    free = [j for j in range(n) if j not in pset]
    positions = {j: i for i, j in enumerate(free)}
    coefficients = [[(positions[j], -v) for j, v in a[i].items()
                     if j in positions] for i in range(len(pivots))]
    output = []
    for values in product((-1, 0, 1), repeat=len(free)):
        pv = []
        for row in coefficients:
            x = sum((v * values[t] for t, v in row), Fraction(0))
            if x not in (-1, 0, 1):
                break
            pv.append(int(x))
        else:
            f = [0] * n
            for j, x in zip(free, values):
                f[j] = x
            for j, x in zip(pivots, pv):
                f[j] = x
            assert all(sum(v * f[j] for j, v in row.items()) == 0
                       for row in rows)
            output.append(tuple(f))
    return output, len(free)


def graph_census(n, edges):
    adj = neighbors(n, edges)
    rows = [{j: 1 for j in adj[i] | {i}} for i in range(n)]
    vectors, nullity = census(rows, n)
    return Counter(map(sum, vectors)), nullity


def verify_gadgets():
    # Positive exact-one constants and complement.
    assert [(z, o) for z, o in product((0, 1), repeat=2)
            if 2*z + o == 1] == [(0, 1)]
    for a in (0, 1):
        assert [b for b in (0, 1) if a+b == 1] == [1-a]
    # AND gadget: exhaust every auxiliary Boolean assignment.
    for a, b in product((0, 1), repeat=2):
        extensions = [(c, d, e, f)
                      for c, d, e, f in product((0, 1), repeat=4)
                      if c+d+(1-a) == 1
                      and c+e+(1-b) == 1 and d+e+f == 1]
        c = a*b
        assert extensions == [(c, a-c, b-c, 1-a-b+2*c)]
    # Exhaust every ternary labeling of the seven replacement vertices.
    observed = defaultdict(list)
    for f in product((-1, 0, 1), repeat=7):
        if all(f[i-1]+f[i]+f[i+1] == 0 for i in range(1, 6)):
            left = -f[0]-f[1]
            right = -f[5]-f[6]
            observed[(left, right)].append(f)
    for left, right in product(range(-2, 3), repeat=2):
        x = -left-right
        expected = [(x, right, left, x, right, left, x)] \
            if all(v in (-1, 0, 1) for v in (left, right, x)) else []
        assert observed[(left, right)] == expected
        for f in expected:
            assert sum(f) == x
    # Exhaust the length-seven edge path (eight vertices).
    observed = defaultdict(list)
    for f in product((-1, 0, 1), repeat=8):
        if all(f[i-1]+f[i]+f[i+1] == 0 for i in range(1, 7)):
            observed[(f[0], f[7])].append(f)
    for x, y in product((-1, 0, 1), repeat=2):
        expected = [tuple((x, y, -x-y)[i % 3] for i in range(8))] \
            if abs(x+y) <= 1 else []
        assert observed[(x, y)] == expected
        for f in expected:
            assert f[1] == y and f[-2] == x and sum(f[1:-1]) == 0
    # Explicit path/cycle degree-two boundary through order twelve.
    for n in range(1, 13):
        edges = {(i, i+1) for i in range(n-1)}
        counts, _ = graph_census(n, edges)
        assert counts == Counter({0: 3 if n % 3 == 2 else 1})
        if n >= 3:
            edges.add((0, n-1))
            counts, _ = graph_census(n, edges)
            assert counts == Counter({0: 7 if n % 3 == 0 else 1})


def occurrence_system(nvars, clauses):
    original = []
    for i in range(nvars):
        original.append([(("x", i), 1), (("x", i), 1),
                         (("z", 0), -1), (("u", i), -1)])
    for clause in clauses:
        original.append([(("x", i), 1) for i in clause] + [(("z", 0), -1)])
    rows = []; column_source = []; occurrences = defaultdict(list)
    for row in original:
        ids = []
        for w, sign in row:
            j = len(column_source); column_source.append((w, sign))
            occurrences[w].append((j, sign)); ids.append(j)
        rows.append(ids)
    for w, occ in occurrences.items():
        for (r, sr), (s, ss) in zip(occ, occ[1:]):
            if sr != ss:
                rows.append([r, s])
            else:
                h = len(column_source); column_source.append((w, -sr))
                rows.append([r, h]); rows.append([h, s])
    special, epsilon = occurrences[("z", 0)][0]
    degree = Counter(j for row in rows for j in row)
    assert max(map(len, rows)) <= 4 and max(degree.values()) <= 3
    return rows, column_source, special, epsilon


def base_graph(rows, ncolumns, special):
    r = len(rows); nv = r+ncolumns
    edges = set(); marked = set()
    for i, row in enumerate(rows):
        for j in row:
            add_edge(edges, i, r+j); marked.add(tuple(sorted((i, r+j))))
    leaves = {}; special_vertices = None
    for j in range(ncolumns):
        root = r+j
        if j != special:
            leaf = nv; nv += 1
            add_edge(edges, root, leaf); leaves[j] = leaf
        else:
            a, b, l1, l2, l3 = range(nv, nv+5); nv += 5
            for u, v in ((root, a), (a, b), (a, l1), (b, l2), (b, l3)):
                add_edge(edges, u, v)
            special_vertices = (a, b, l1, l2, l3)
    def extend(x):
        f = [0]*nv
        for j, value in enumerate(x):
            f[r+j] = value
            if j != special:
                f[leaves[j]] = -value
        a, b, l1, l2, l3 = special_vertices
        f[a] = f[b] = -x[special]
        f[l1] = f[l2] = f[l3] = x[special]
        assert bdf(neighbors(nv, edges), f)
        assert sum(f) == 2*x[special]
        return f
    return nv, edges, marked, extend


def split_graph(n, edges, marked, rows, nvars):
    adj = neighbors(n, edges)
    paths = {}; pairings = {}; port = {}; nv = n
    for v in range(n):
        if len(adj[v]) != 4:
            continue
        if v < len(rows):
            ns = [len(rows)+j for j in rows[v]]
            assert len(ns) == 4
            if v < nvars:
                first = [ns[0], ns[2]]; second = [ns[1], ns[3]]
            else:
                first = [ns[0], ns[3]]; second = [ns[1], ns[2]]
        else:
            ns = sorted(adj[v]); first = ns[:2]; second = ns[2:]
        path = [v] + list(range(nv, nv+6)); nv += 6
        paths[v] = path; pairings[v] = (first, second)
        for u in first:
            port[(v, u)] = path[0]
        for u in second:
            port[(v, u)] = path[-1]
    new = set(); new_marked = set()
    for u, v in edges:
        a, b = port.get((u, v), u), port.get((v, u), v)
        add_edge(new, a, b)
        if (u, v) in marked:
            new_marked.add(tuple(sorted((a, b))))
    for path in paths.values():
        for u, v in zip(path, path[1:]):
            add_edge(new, u, v)
    def extend(f):
        result = list(f) + [0]*(nv-n)
        for v, path in paths.items():
            first, second = pairings[v]
            left = sum(f[u] for u in first)
            right = sum(f[u] for u in second)
            values = (f[v], right, left, f[v], right, left, f[v])
            assert all(x in (-1, 0, 1) for x in values)
            for u, x in zip(path, values):
                result[u] = x
        assert sum(result) == sum(f) and bdf(neighbors(nv, new), result)
        return result
    return nv, new, new_marked, extend


def stretch_graph(n, edges, marked, length):
    assert length % 6 == 1
    nv = n; new = set(); paths = {}
    for u, v in edges:
        if (u, v) in marked:
            path = [u] + list(range(nv, nv+length-1)) + [v]
            nv += length-1; paths[(u, v)] = path
            for a, b in zip(path, path[1:]):
                add_edge(new, a, b)
        else:
            add_edge(new, u, v)
    def extend(f):
        result = list(f) + [0]*(nv-n)
        for (u, v), path in paths.items():
            x, y = f[u], f[v]
            assert abs(x+y) <= 1
            for i, w in enumerate(path):
                value = (x, y, -x-y)[i % 3]
                if i in (0, len(path)-1):
                    assert result[w] == value
                result[w] = value
        assert sum(result) == sum(f) and bdf(neighbors(nv, new), result)
        return result
    return nv, new, extend


def graph_properties(n, edges, maximum_degree, girth_bound):
    adj = neighbors(n, edges)
    assert max(map(len, adj)) <= maximum_degree
    color = {0: 0}; queue = deque([0])
    while queue:
        u = queue.popleft()
        for v in adj[u]:
            if v in color:
                assert color[v] != color[u]
            else:
                color[v] = 1-color[u]; queue.append(v)
    assert len(color) == n
    # Search all shortest paths only far enough to reveal a prohibited cycle.
    for root in range(n):
        distance = {root: 0}; parent = {root: -1}; queue = deque([root])
        while queue:
            u = queue.popleft()
            if 2*distance[u] >= girth_bound:
                continue
            for v in adj[u]:
                if v not in distance:
                    distance[v] = distance[u]+1; parent[v] = u; queue.append(v)
                elif parent[u] != v and parent[v] != u:
                    assert distance[u]+distance[v]+1 >= girth_bound
    return adj


def and_circuit_formula():
    # Variables: Z,O,a,b,c,abar,bbar,cbar,d,e,f.
    Z, O, a, b, c, aa, bb, cc, d, e, f = range(11)
    clauses = [(Z, Z, O), (a, aa, Z), (b, bb, Z), (c, cc, Z),
               (c, d, aa), (c, e, bb), (d, e, f), (c, Z, Z)]
    return 11, clauses


def run_case(name, nvars, clauses, length=7):
    satisfying = [bits for bits in product((0, 1), repeat=nvars)
                  if all(sum(bits[i] for i in row) == 1 for row in clauses)]
    rows, source, special, epsilon = occurrence_system(nvars, clauses)
    vectors, nullity = census([{j: 1 for j in row} for row in rows], len(source))
    expected = Counter({0: 1})
    if satisfying:
        expected[-2] = expected[2] = len(satisfying)
    assert Counter(2*x[special] for x in vectors) == expected
    n0, e0, marked0, ext0 = base_graph(rows, len(source), special)
    n1, e1, marked1, ext1 = split_graph(n0, e0, marked0, rows, nvars)
    n2, e2, ext2 = stretch_graph(n1, e1, marked1, length)
    graph_properties(n0, e0, 4, 4)
    graph_properties(n1, e1, 3, 4)
    final_adj = graph_properties(n2, e2, 3, 4*length)
    witnesses = [ext2(ext1(ext0(x))) for x in vectors]
    assert Counter(map(sum, witnesses)) == expected
    assert len(set(map(tuple, witnesses))) == len(vectors)
    # Independently test the claimed injectivity on deficient vertex labels.
    deficient = [i for i, ns in enumerate(final_adj) if len(ns) <= 2]
    assert len({tuple(f[i] for i in deficient) for f in witnesses}) == len(vectors)
    full_censuses = []
    if nvars <= 2:
        for stage, n, edges in (("base", n0, e0), ("split", n1, e1),
                               ("high-girth", n2, e2)):
            actual, d = graph_census(n, edges)
            assert actual == expected and d == nullity
            full_censuses.append(stage)
    return {"case": name, "formula_variables": nvars, "clauses": len(clauses),
            "satisfying_assignments": len(satisfying),
            "vertices_base_split_stretched": [n0, n1, n2],
            "girth_lower_bound": 4*length, "nullity": nullity,
            "bdf_weight_counts": dict(sorted(expected.items())),
            "full_adjacency_censuses": full_censuses}


def main():
    verify_gadgets()
    cases = [
        ("one free Boolean variable", 1, []),
        ("repeated-variable contradiction", 1, [(0, 0, 0)]),
        ("repeated-variable unique solution", 2, [(0, 0, 1)]),
        ("one three-variable clause", 3, [(0, 1, 2)]),
        ("two-clause contradiction", 3, [(0, 0, 1), (1, 1, 2)]),
    ]
    n, clauses = and_circuit_formula()
    cases.append(("parsimonious AND circuit", n, clauses))
    for name, n, clauses in cases:
        print(json.dumps(run_case(name, n, clauses)), flush=True)
    print(json.dumps({"status": "PASS", "cases": len(cases),
                      "arithmetic": "integers and exact fractions",
                      "local_gadgets": "exhaustive ternary/Boolean tables",
                      "degree_two_boundary": "all paths/cycles through order12"}))


if __name__ == "__main__":
    main()
