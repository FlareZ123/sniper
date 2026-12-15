"""Independent exact product oracle, parity solver and cubic reduction tests."""
from itertools import combinations
from random import Random


def graph(n, edges):
    g = [set() for _ in range(n)]
    for u, v in edges:
        assert 0 <= u < n and 0 <= v < n and u != v
        g[u].add(v)
        g[v].add(u)
    return g


def product(B, C):
    n = len(B)
    return tuple(tuple(sum(j in C[w] for w in B[i]) for j in range(n))
                 for i in range(n))


def matrix(G):
    return tuple(tuple(j in G[i] for j in range(len(G))) for i in range(len(G)))


def allgraphs(n):
    es = list(combinations(range(n), 2))
    return [graph(n, (e for k, e in enumerate(es) if mask >> k & 1))
            for mask in range(1 << len(es))]


def pair(u, v):
    return min(u, v), max(u, v)


def degree_two(B, A):
    """Ordinary integer product; pair variables enforce symmetry."""
    n = len(B)
    assert all(len(row) <= 2 for row in B)
    zero = (-1, -1)
    adj = {v: [] for v in combinations(range(n), 2)}
    adj[zero] = []

    def impose(u, v, bit):
        adj[u].append((v, bit))
        adj[v].append((u, bit))

    for i in range(n):
        for j in range(n):
            vs = [pair(w, j) for w in B[i] if w != j]
            if not A[i][j]:
                for v in vs:
                    impose(v, zero, 0)
            elif len(vs) == 0:
                return None
            elif len(vs) == 1:
                impose(vs[0], zero, 1)
            else:
                impose(*vs, 1)
    values = {}
    for start in [zero, *adj]:
        if start in values:
            continue
        values[start] = 0
        stack = [start]
        while stack:
            u = stack.pop()
            for v, bit in adj[u]:
                x = values[u] ^ bit
                if v in values:
                    if values[v] != x:
                        return None
                else:
                    values[v] = x
                    stack.append(v)
    C = graph(n, (p for p, x in values.items() if x and p != zero))
    assert product(B, C) == A
    return C


def exact_cover_product(B, A):
    """Independent direct solver: an edge of C covers its full product footprint."""
    n = len(B)
    ones = {(i, j) for i in range(n) for j in range(n) if A[i][j]}
    footprints = {}
    options = {cell: set() for cell in ones}
    for u, v in combinations(range(n), 2):
        cells = {(i, v) for i in B[u]} | {(i, u) for i in B[v]}
        if cells and cells <= ones:
            footprints[u, v] = cells
            for cell in cells:
                options[cell].add((u, v))

    def search(rem):
        if not rem:
            return []
        opts = min(([p for p in options[cell] if footprints[p] <= rem]
                    for cell in rem), key=len)
        for p in opts:
            tail = search(rem - footprints[p])
            if tail is not None:
                return [p] + tail
        return None

    es = search(ones)
    if es is None:
        return None
    C = graph(n, es)
    assert product(B, C) == A
    return C


def cubic_reduction(X):
    n = len(X)
    E = [(v, w) for v in range(n) for w in X[v] if v < w]
    assert all(len(row) == 3 for row in X)
    m = 3 * len(E)
    assert m == 3*n + len(E)
    # U = vertex copies followed by shared edge dummies; V = edge copies.
    edges = []
    for k, (v, w) in enumerate(E):
        for i in range(3):
            e = m + 3*k+i
            edges += [(3*v+i, e), (3*w+i, e), (3*n+k, e)]
    L = range(2*m, 2*m+3)
    R = range(2*m+3, 2*m+6)
    B = graph(2*m+6, edges + [(u, v) for u in L for v in R])
    G = graph(2*m+6, [(u, r) for u in range(m) for r in R] +
              [(v, l) for v in range(m, 2*m) for l in L])
    assert all(len(row) == 3 for row in B)
    return B, matrix(G)


def edge_colorable(X):
    es = [(v, w) for v in range(len(X)) for w in X[v] if v < w]
    used = [0]*len(X)
    def go(k):
        if k == len(es):
            return True
        u, v = es[k]
        for bit in (1, 2, 4):
            if not (used[u] | used[v]) & bit:
                used[u] ^= bit
                used[v] ^= bit
                if go(k+1):
                    return True
                used[u] ^= bit
                used[v] ^= bit
        return False
    return go(0)


def main():
    checked = 0
    for n in range(1, 5):
        gs = allgraphs(n)
        for B in gs:
            if max(map(len, B)) > 2:
                continue
            reachable = {product(B, C) for C in gs}
            for G in gs:
                A = matrix(G)
                truth = A in reachable
                assert (degree_two(B, A) is not None) == truth
                assert (exact_cover_product(B, A) is not None) == truth
                checked += 1
    rng = Random(13410)
    gs = allgraphs(5)
    bs = [B for B in gs if max(map(len, B)) <= 2]
    for B in rng.sample(bs, min(32, len(bs))):
        reachable = {product(B, C) for C in gs}
        for G in gs:
            A = matrix(G)
            truth = A in reachable
            assert (degree_two(B, A) is not None) == truth
            assert (exact_cover_product(B, A) is not None) == truth
            checked += 1
    print('degree-two and exact-cover comparisons:', checked)
    K33 = graph(6, [(i, j) for i in range(3) for j in range(3, 6)])
    cube = graph(8, [(i, i ^ b) for i in range(8) for b in (1,2,4) if i < (i ^ b)])
    petersen = graph(10, [(i,(i+1)%5) for i in range(5)] +
                     [(i,i+5) for i in range(5)] + [(i+5,(i+2)%5+5) for i in range(5)])
    for name, X, expected in [('K3,3', K33, True), ('cube', cube, True), ('Petersen', petersen, False)]:
        truth = edge_colorable(X)
        assert truth == expected
        B, A = cubic_reduction(X)
        C = exact_cover_product(B, A)
        assert (C is not None) == truth
        print(name, 'cubic reduction', len(B), 'vertices, answer', truth)
    print('PASS')

if __name__ == '__main__':
    main()
