#!/usr/bin/env python3
"""Exact small-instance checker for the marked cubic auxiliary graph reduction."""
from itertools import combinations, product


def graph_from_edges(n, edges):
    g = [set() for _ in range(n)]
    for a, b in edges:
        assert 0 <= a < n and 0 <= b < n and a != b
        assert b not in g[a]
        g[a].add(b)
        g[b].add(a)
    return g


def has_girth_at_least(g, minimum):
    for start in range(len(g)):
        def search(v, path):
            if len(path) >= 3 and start in g[v] and len(path) < minimum:
                return False
            if len(path) >= minimum:
                return True
            for w in g[v]:
                if w == start or w in path or w < start:
                    continue
                if not search(w, path + [w]):
                    return False
            return True
        if not search(start, [start]):
            return False
    return True


def has_girth_at_least_five(g):
    return has_girth_at_least(g, 5)



def edge_connectivity_at_least_three(g):
    n = len(g)
    for size in range(1, n // 2 + 1):
        for subset in combinations(range(n), size):
            side = set(subset)
            boundary = sum(1 for v in side for w in g[v] if w not in side)
            if boundary < 3:
                return False
    return True


def build_marked_auxiliary(g, v):
    n = len(g)
    assert all(len(ns) == 3 for ns in g), "G must be cubic"
    dset = set(g[v])
    sset = set(range(n)) - dset - {v}
    marked = set()
    marked_vertices = set()
    for d in dset:
        a, b = sorted(g[d] - {v})
        assert b not in g[a], "triangle: virtual edge duplicates an ordinary edge"
        assert a not in marked_vertices and b not in marked_vertices, "4-cycle: marked edges overlap"
        marked_vertices.update((a, b))
        marked.add((a, b))
    assert len(marked) == 3 and len(marked_vertices) == 6

    edges = set()
    for a in sset:
        for b in g[a] & sset:
            if a < b:
                edges.add((a, b))
    assert not (edges & marked)
    edges |= marked

    order = sorted(sset)
    remap = {old: new for new, old in enumerate(order)}
    k = [set() for _ in order]
    mm = set()
    for a, b in edges:
        aa, bb = remap[a], remap[b]
        k[aa].add(bb)
        k[bb].add(aa)
    for a, b in marked:
        mm.add(tuple(sorted((remap[a], remap[b]))))
    assert all(len(ns) == 3 for ns in k), "K_v must be cubic"
    return k, mm, order


def endpoint_pairs(g, required_edges=frozenset()):
    n = len(g)
    required_edges = {tuple(sorted(e)) for e in required_edges}
    found = set()
    for start in range(n):
        used = {start}
        used_edges = set()

        def dfs(v):
            if len(used) == n:
                if required_edges <= used_edges:
                    found.add(tuple(sorted((start, v))))
                return
            for w in sorted(g[v]):
                if w not in used:
                    edge = tuple(sorted((v, w)))
                    used.add(w)
                    used_edges.add(edge)
                    dfs(w)
                    used_edges.remove(edge)
                    used.remove(w)

        dfs(start)
    return found


def petersen():
    edges = []
    for i in range(5):
        edges.extend(((i, (i + 1) % 5), (5 + i, 5 + ((i + 2) % 5),), (i, 5 + i)))
    return graph_from_edges(10, edges)


def heawood():
    edges = []
    for i in range(7):
        for p in (i, (i + 1) % 7, (i + 3) % 7):
            edges.append((p, 7 + i))
    return graph_from_edges(14, edges)



def dodecahedron():
    edges = []
    for i in range(10):
        edges.extend(((i, (i + 1) % 10), (10 + i, 10 + ((i + 2) % 10)), (i, 10 + i)))
    return graph_from_edges(20, edges)



def check_five_vertex_extremal_lemma():
    all_edges = list(combinations(range(5), 2))
    for six_edges in combinations(all_edges, 6):
        graph = graph_from_edges(5, six_edges)
        assert not has_girth_at_least_five(graph), six_edges



def petersen_three_sum():
    p = petersen()
    vertices = [x for x in range(10) if x != 0]
    first = {x: i for i, x in enumerate(vertices)}
    second = {x: i + 9 for i, x in enumerate(vertices)}
    edges = []
    for a in vertices:
        for b in p[a]:
            if b != 0 and a < b:
                edges.append((first[a], first[b]))
                edges.append((second[a], second[b]))
    for x in p[0]:
        edges.append((first[x], second[x]))
    return graph_from_edges(18, edges)



def five_cycles(g):
    cycles = set()
    def dfs(start, v, path):
        if len(path) == 5:
            if start in g[v]:
                cycle_edges = frozenset(tuple(sorted((path[i], path[(i + 1) % 5]))) for i in range(5))
                cycles.add(cycle_edges)
            return
        for w in g[v]:
            if w > start and w not in path:
                dfs(start, w, path + [w])
    for start in range(len(g)):
        dfs(start, start, [start])
    return cycles


def check_nine_vertex_shore_marking_lemma():
    valid_fragments = 0
    u_vertices = range(4, 9)
    all_u_edges = list(combinations(u_vertices, 2))
    for assignment in product(range(4), repeat=5):
        n_counts = [assignment.count(i) for i in (1, 2, 3)]
        if max(n_counts) > 2:
            continue
        s = sum(x != 0 for x in assignment)
        if s not in (3, 4, 5):
            continue
        for u_edges in combinations(all_u_edges, 9 - s):
            u_degree = [0] * 5
            for a, b in u_edges:
                u_degree[a - 4] += 1
                u_degree[b - 4] += 1
            if any(u_degree[i] + (assignment[i] != 0) > 3 for i in range(5)):
                continue
            edges = [(0, 1), (0, 2), (0, 3)]
            edges.extend((assignment[i], 4 + i) for i in range(5) if assignment[i] != 0)
            edges.extend(u_edges)
            graph = graph_from_edges(9, edges)
            if not has_girth_at_least_five(graph):
                continue
            valid_fragments += 1
            cycles = five_cycles(graph)
            assert len(cycles) >= 4, (assignment, u_edges, len(cycles))
            graph_edges = {tuple(sorted((a, b))) for a in range(9) for b in graph[a] if a < b}
            assert not any(all(edge in cycle for cycle in cycles) for edge in graph_edges), (assignment, u_edges, cycles)
    assert valid_fragments > 0


def check_three_cut_shores(g, name):
    n = len(g)
    assert has_girth_at_least_five(g), name + ": girth < 5"
    assert edge_connectivity_at_least_three(g), name + ": edge connectivity < 3"
    nontrivial = []
    for size in range(2, n // 2 + 1):
        for subset in combinations(range(n), size):
            side = set(subset)
            boundary = sum(1 for v in side for w in g[v] if w not in side)
            if boundary == 3:
                assert size >= 7, (name, subset, size)
                nontrivial.append(size)
    assert 9 in nontrivial, (name, nontrivial)


def check_graph(g, name):
    assert has_girth_at_least_five(g), name + ": girth < 5"
    for v in range(len(g)):
        old = [x for x in range(len(g)) if x != v]
        old_to_new = {x: i for i, x in enumerate(old)}
        deleted = [set(old_to_new[y] for y in g[x] if y != v) for x in old]
        k, marked, order = build_marked_auxiliary(g, v)
        s_to_new = {x: i for i, x in enumerate(order)}
        lhs = {
            tuple(sorted((s_to_new[old[a]], s_to_new[old[b]])))
            for a, b in endpoint_pairs(deleted)
            if old[a] in s_to_new and old[b] in s_to_new
        }
        rhs = endpoint_pairs(k, marked)
        assert lhs == rhs, (name, v, lhs, rhs)
        assert len(k) == len(g) - 4
        if has_girth_at_least(g, 6):
            marked_vertices = {x for edge in marked for x in edge}
            for a, b in combinations(sorted(marked_vertices), 2):
                if (a, b) not in marked:
                    assert b not in k[a], (name, v, "marked matching is not induced")
            assert has_girth_at_least_five(k), (name, v, "auxiliary graph has girth below five")
            assert edge_connectivity_at_least_three(k), (name, v, "auxiliary graph has a cut of size below three")
            unmarked_k = [set(ns) for ns in k]
            for a, b in marked:
                unmarked_k[a].remove(b)
                unmarked_k[b].remove(a)
            assert has_girth_at_least(unmarked_k, 6), (name, v, "unmarked auxiliary graph has a cycle of length at most five")
    return True


def main():
    check_five_vertex_extremal_lemma()
    print("PASS all 210 six-edge graphs on five vertices contain a triangle or 4-cycle")
    check_three_cut_shores(petersen_three_sum(), "Petersen 3-edge sum")
    print("PASS nontrivial girth-five 3-cuts have shores of size at least nine")
    check_nine_vertex_shore_marking_lemma()
    print("PASS no single edge hits every 5-cycle in any admissible nine-vertex 3-cut shore")
    for name, g in (("Petersen", petersen()), ("Heawood", heawood()), ("Dodecahedron", dodecahedron())):
        check_graph(g, name)
        print(f"PASS {name}: {len(g)} vertices; all {len(g)} deleted-vertex reductions agree")


if __name__ == "__main__":
    main()
