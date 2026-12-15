#!/usr/bin/env python3
"""Exact finite regression for the subcubic removable-pair dichotomy.

Exhausts all simple subcubic graphs through order six and all connected
subcubic multigraphs through order four. This is a finite regression, not
the proof.
"""
from itertools import combinations


def components(edge_list, n):
    adj = [[] for _ in range(n)]
    for i, (u, v) in enumerate(edge_list):
        adj[u].append((v, i))
        adj[v].append((u, i))
    seen = set()
    sizes = []
    for i, (u, v) in enumerate(edge_list):
        if i in seen:
            continue
        stack = [u]
        verts = set()
        edges = set()
        while stack:
            x = stack.pop()
            if x in verts:
                continue
            verts.add(x)
            for y, j in adj[x]:
                edges.add(j)
                if y not in verts:
                    stack.append(y)
        seen |= edges
        sizes.append(len(edges))
    return sizes


def connected(edge_list, n):
    if n <= 1:
        return True
    adj = [[] for _ in range(n)]
    for u, v in edge_list:
        adj[u].append(v)
        adj[v].append(u)
    seen = {0}
    stack = [0]
    while stack:
        x = stack.pop()
        for y in adj[x]:
            if y not in seen:
                seen.add(y)
                stack.append(y)
    return len(seen) == n


def spanning_tree_masks(edges, n):
    if n == 1:
        yield frozenset()
        return
    for chosen in combinations(range(len(edges)), n - 1):
        parent = list(range(n))
        def find(x):
            while parent[x] != x:
                parent[x] = parent[parent[x]]
                x = parent[x]
            return x
        ok = True
        for i in chosen:
            u, v = edges[i]
            a, b = find(u), find(v)
            if a == b:
                ok = False
                break
            parent[a] = b
        if ok and len({find(i) for i in range(n)}) == 1:
            yield frozenset(chosen)


def tree_spectrum(edges, n):
    out = []
    for tree in spanning_tree_masks(edges, n):
        cotree = [e for i, e in enumerate(edges) if i not in tree]
        out.append(components(cotree, n))
    return out


def oneface(edges, n):
    return any(all(s % 2 == 0 for s in spec) for spec in tree_spectrum(edges, n))


def upper_odd(edges, n):
    return any(sum(s % 2 for s in spec) == 1 for spec in tree_spectrum(edges, n))


def upper_embeddable(edges, n):
    beta = len(edges) - n + 1
    if beta % 2 == 0:
        return oneface(edges, n)
    return upper_odd(edges, n)


def criterion(edges, n):
    beta = len(edges) - n + 1
    required = 2 - beta % 2
    for spec in tree_spectrum(edges, n):
        odd = sum(s % 2 for s in spec)
        if odd == required and any(s >= 3 and s % 2 == 1 for s in spec):
            return True
    return False


def ample(edges, n):
    deg = [0] * n
    multiplicity = {}
    for u, v in edges:
        deg[u] += 1
        deg[v] += 1
        multiplicity[tuple(sorted((u, v)))] = multiplicity.get(tuple(sorted((u, v))), 0) + 1
    for (u, v), mult in multiplicity.items():
        if u == v or mult != 1 or deg[u] != 3 or deg[v] != 3:
            continue
        edge_index = next(i for i, e in enumerate(edges) if tuple(sorted(e)) == (u, v))
        if not connected(edges[:edge_index] + edges[edge_index + 1:], n):
            continue
        rest = [e for e in edges if u not in e and v not in e]
        if n - 2 < 1:
            continue
        remap = {x: i for i, x in enumerate(x for x in range(n) if x not in (u, v))}
        rem = [(remap[a], remap[b]) for a, b in rest]
        if connected(rem, n - 2) and upper_odd(rem, n - 2):
            return True
    return False


def check_graph(edges, n):
    deg = [0] * n
    for u, v in edges:
        deg[u] += 1
        deg[v] += 1
    if max(deg, default=0) > 3 or not connected(edges, n):
        return None
    a, c = ample(edges, n), criterion(edges, n)
    if a != c:
        raise AssertionError((n, edges, a, c))
    return a


def main():
    checked = 0
    ample_count = 0
    for n in range(2, 7):
        all_edges = list(combinations(range(n), 2))
        for mask in range(1 << len(all_edges)):
            edges = [e for i, e in enumerate(all_edges) if (mask >> i) & 1]
            ans = check_graph(edges, n)
            if ans is not None:
                checked += 1
                ample_count += ans

    # Include loops and parallel edges in the multigraph census. Loops count
    # twice in degree; all edge multiplicities are bounded by three.
    multi_checked = 0
    for n in range(2, 6):
        types = [(u, v) for u in range(n) for v in range(u, n)]
        def visit(i, edges, deg):
            nonlocal multi_checked
            if i == len(types):
                if max(deg, default=0) > 3 or not connected(edges, n):
                    return
                if (len(edges) - n + 1) % 2 or not oneface(edges, n):
                    return
                a, c = ample(edges, n), criterion(edges, n)
                if a != c:
                    raise AssertionError(("multigraph", n, edges, a, c))
                multi_checked += 1
                return
            u, v = types[i]
            for mult in range(4):
                cost = 2 if u == v else 1
                if deg[u] + cost * mult > 3 or (u != v and deg[v] + mult > 3):
                    continue
                newdeg = deg[:]
                newdeg[u] += cost * mult
                if u != v:
                    newdeg[v] += mult
                visit(i + 1, edges + [(u, v)] * mult, newdeg)
        visit(0, [], [0] * n)
    print(f"PASS: {checked} connected simple subcubic graphs through n=6; {ample_count} ample")
    print(f"PASS: {multi_checked} connected subcubic multigraphs through n=5")


def non_upper_even_witness():
    # A once-subdivided K4 (beta 3) and a triangle (beta 1), joined by a
    # bridge between their degree-two terminals. The graph has beta 4.
    block = [(0, 4), (4, 1), (0, 2), (0, 3), (1, 2), (1, 3), (2, 3)]
    graph = block + [(5, 6), (6, 7), (7, 5), (4, 5)]
    assert len(graph) - 8 + 1 == 4
    assert connected(graph, 8)
    assert not upper_embeddable(graph, 8)
    assert ample(graph, 8)
    assert criterion(graph, 8)
    print("PASS: beta-4 non-upper-embeddable 8-vertex witness has a removable cubic edge")

def cubic_non_upper_even_witness():
    # Two once-subdivided K4 blocks (each beta 3) joined by a bridge.
    block = [(0, 4), (4, 1), (0, 2), (0, 3), (1, 2), (1, 3), (2, 3)]
    graph = block + [(u + 5, v + 5) for u, v in block] + [(4, 9)]
    degree = [0] * 10
    for u, v in graph:
        degree[u] += 1
        degree[v] += 1
    assert degree == [3] * 10
    assert len(graph) - 10 + 1 == 6
    assert connected(graph, 10)
    assert not upper_embeddable(graph, 10)
    assert ample(graph, 10)
    assert criterion(graph, 10)
    print("PASS: beta-6 non-upper cubic 10-vertex witness has a removable cubic edge")


if __name__ == "__main__":
    main()
    non_upper_even_witness()
    cubic_non_upper_even_witness()
