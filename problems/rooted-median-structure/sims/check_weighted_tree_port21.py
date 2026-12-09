"""Independent finite diagnostic for the weighted-tree construction.
The universal lower bound is proved analytically, not by this enumeration.
Run with Python 3 (standard library only)."""
from collections import deque
from itertools import product
import random


def construct(parents, weights):
    n = len(parents) + 1
    assert len(weights) == n - 1
    root = [0] * n
    base = {0}
    segments = []
    primary = [[] for _ in range(n)]
    secondary = [[] for _ in range(n)]
    bits = 0
    for v, (u, w) in enumerate(zip(parents, weights), 1):
        assert 0 <= u < v and w >= 1
        whole = ((1 << w) - 1) << bits
        root[v] = root[u] | whole
        base.add(root[v])
        if w >= 2:
            def cell(i, j):
                return root[u] | ((((1 << i) - 1) | (j << (w - 1))) << bits)
            base.update(cell(i, j) for i in range(w) for j in (0, 1))
            left = len(segments)
            right = left + 1
            segments.extend([{cell(0, 0), cell(0, 1), cell(1, 1)},
                             {cell(w-2, 0), cell(w-1, 0), cell(w-1, 1)}])
            primary[u].append(left)
            if w == 2:
                primary[v].append(left)
                secondary[u].append(right)
                secondary[v].append(right)
            else:
                primary[v].append(right)
        bits += w
    dsu = list(range(len(segments)))
    def find(i):
        while i != dsu[i]:
            i = dsu[i]
        return i
    for group in primary + secondary:
        if group:
            for i in group[1:]:
                dsu[find(i)] = find(group[0])
    fibers = {}
    for i, segment in enumerate(segments):
        fibers.setdefault(find(i), set()).update(segment)
    graph = set(base)
    for i, f in enumerate(fibers.values()):
        graph.update(x | (1 << (bits+i)) for x in f)
    heavy_deg = [0] * n
    two_deg = [0] * n
    for v, (u, w) in enumerate(zip(parents, weights), 1):
        if w >= 2:
            heavy_deg[u] += 1
            heavy_deg[v] += 1
        if w == 2:
            two_deg[u] += 1
            two_deg[v] += 1
    g = sum(w >= 2 for w in weights)
    c = g - sum(max(d-1, 0) for d in heavy_deg)
    a = sum(max(d-1, 0) for d in two_deg)
    expect = 1 + sum(2*w-1 for w in weights) + 5*g+c-a
    assert len(graph) == expect, (parents, weights, len(graph), expect)
    return graph, set(root), bits + len(fibers)


def check(parents, weights):
    graph, roots, dim = construct(parents, weights)
    vertices = sorted(graph)
    adj = {x: [x ^ (1 << i) for i in range(dim) if x ^ (1 << i) in graph]
           for x in vertices}
    for x in vertices:
        d = {x: 0}
        q = deque([x])
        while q:
            u = q.popleft()
            for v in adj[u]:
                if v not in d:
                    d[v] = d[u]+1
                    q.append(v)
        assert len(d) == len(vertices)
        assert all(d[y] == (x ^ y).bit_count() for y in vertices)
    def medico(p):
        return all(((p & x) | (p & y) | (x & y)) in graph
                   for i, x in enumerate(vertices) for y in vertices[i:])
    actual = {p for p in vertices if medico(p)}
    assert actual == roots, (parents, weights, actual, roots)
    return len(vertices)


if __name__ == '__main__':
    cases = vertices = 0
    for n in range(1, 6):
        for parents in product(*(range(v) for v in range(1, n))):
            for weights in product((1, 2, 3), repeat=n-1):
                vertices += check(parents, weights)
                cases += 1
    rng = random.Random(211108)
    for _ in range(200):
        n = rng.randint(2, 8)
        parents = tuple(rng.randrange(v) for v in range(1, n))
        weights = tuple(rng.randint(1, 5) for _ in parents)
        vertices += check(parents, weights)
        cases += 1
    print(f'{cases} weighted trees, {vertices} total constructed vertices: BFS isometry, order and exact medico locus pass')
