#!/usr/bin/env python3
"""Exact local signatures and literal promised order-four hardness witnesses."""
from itertools import combinations, product


def add(x, y, elementary):
    return x ^ y if elementary else (x + y) % 4


def total(xs, elementary):
    r = 0
    for x in xs:
        r = add(r, x, elementary)
    return r


def triangle_options(a, b, W, elementary, close):
    return [z for z in close if a != b and W not in
            (add(a, z, elementary), add(b, z, elementary))]


def gadget_options(t, W, palette, elementary, unrestricted=False):
    for x in palette:
        for pairs in product(list(combinations(palette, 2)), repeat=t):
            V = total([x] + [e for p in pairs for e in p], elementary)
            if V == W:
                continue
            zz = [triangle_options(a, b, V, elementary, palette) for a, b in pairs]
            if all(zz):
                yield x, V, [(a, b, z[0]) for (a, b), z in zip(pairs, zz)]


def local_checks():
    checks = 0
    for a, b in combinations(range(4), 2):
        P = (a, b)
        paw = any(x == W for W in range(4) for x, _, _ in gadget_options(1, W, P, False))
        allowed = {W for W in range(4) if all(list(gadget_options(t, W, P, False)) for t in (1, 2))}
        if paw:
            assert len(allowed) <= 3
        else:
            assert P in ((0, 2), (1, 3))
        checks += 1
    for W in range(4):
        for t in (1, 2):
            assert list(gadget_options(t, W, (2, 3), True))
            assert list(gadget_options(t, W, tuple(range(4)), False, True))
            if W:
                assert list(gadget_options(t, W, (1, 2), False))
            checks += 3
    return checks


class Graph:
    def __init__(self, n):
        self.n = n
        self.edges = []
        self.labels = []
    def new(self):
        v = self.n
        self.n += 1
        return v
    def edge(self, u, v, x):
        self.edges.append((u, v))
        self.labels.append(x)
    def check(self, elementary, palette):
        assert len(set(tuple(sorted(e)) for e in self.edges)) == len(self.edges)
        W = [0] * self.n
        for (u, v), x in zip(self.edges, self.labels):
            assert u != v and x in palette
            W[u] = add(W[u], x, elementary)
            W[v] = add(W[v], x, elementary)
        assert all(W[u] != W[v] for u, v in self.edges)
        return W
    def attach(self, root, option):
        x, _, triangles = option
        c = self.new()
        self.edge(root, c, x)
        for a, b, z in triangles:
            u, v = self.new(), self.new()
            self.edge(c, u, a)
            self.edge(c, v, b)
            self.edge(u, v, z)
        return x


def core(n, E, coloring=None):
    H = Graph(0)
    occ = [[] for _ in range(n)]
    C = []
    for u, v in E:
        a, b = H.new(), H.new()
        H.edge(a, b, 0)
        occ[u].append(a)
        occ[v].append(b)
        C.extend((0, 1) if coloring is None else (coloring[u], coloring[v]))
    for row in occ:
        for a, b in zip(row, row[1:]):
            x, y = H.new(), H.new()
            for i, j in ((x, y), (a, x), (a, y), (b, x), (b, y)):
                H.edge(i, j, 0)
            C.extend([i for i in range(4 if coloring is None else 3) if i not in (C[a], C[b])][:2])
    assert len(C) == H.n and all(C[u] != C[v] for u, v in H.edges)
    return H, C


def construct(H, C4, W, elementary, unrestricted=False):
    P = (2, 3) if elementary else (1, 2)
    Q = tuple(range(4)) if unrestricted else P
    J = Graph(H.n)
    deg = [0]*H.n
    for u, v in H.edges:
        J.edge(u, v, P[0])
        deg[u] += 1
        deg[v] += 1
    for v in range(H.n):
        N = 3 + ((C4[v]//2 - deg[v] - 2 - 3) % 2)
        labels = [P[0]]*deg[v]
        for t in (1, 2):
            labels.append(J.attach(v, next(gadget_options(t, W[v], Q, elementary, unrestricted))))
        C = total(labels, elementary)
        for bits in product(P, repeat=N):
            if add(C, total(bits, elementary), elementary) == W[v]:
                break
        else:
            raise AssertionError('port adjustment failed')
        for x in bits:
            y = next(y for y in P if add(x, y, elementary) not in (W[v], y))
            a, b = J.new(), J.new()
            J.edge(v, a, x)
            J.edge(a, b, y)
    root = J.new()
    option = next(opt for w in range(4) for opt in gadget_options(1, w, P, elementary) if opt[0] == w)
    J.attach(root, option)
    assert J.check(elementary, Q)[:H.n] == W
    return len(J.edges)


def main():
    loc = local_checks()
    instances = positive = labeled = 0
    for n in range(2, 6):
        pairs = list(combinations(range(n), 2))
        for mask in range(1, 1 << len(pairs)):
            E = [e for i, e in enumerate(pairs) if mask >> i & 1]
            H, C4 = core(n, E)
            labeled += construct(H, C4, C4, True)
            labeled += construct(H, C4, C4, False, True)
            instances += 1
            C = next((c for c in product(range(3), repeat=n) if all(c[u]!=c[v] for u,v in E)), None)
            if C is not None:
                H2, C3 = core(n, E, C)
                assert H2.edges == H.edges
                labeled += construct(H, C4, [x+1 for x in C3], False)
                positive += 1
    print(f'PASS {loc} local cases, {instances} literal promised inputs, {positive} positive constructions, {labeled} labeled edges')

if __name__ == '__main__':
    main()
