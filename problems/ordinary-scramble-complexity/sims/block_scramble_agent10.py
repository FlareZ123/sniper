"""Independent exact finite diagnostics for articulation/root-transfer theorem.
Requires networkx only for graph atlas and articulation/block enumeration.
The scramble decisions themselves use exhaustive vertex-deletion CSPs.
"""
from functools import lru_cache
from itertools import combinations
import random
import networkx as nx


def bits(S):
    while S:
        x = S & -S
        yield x
        S ^= x


class Graph:
    def __init__(self, V, edges):
        self.V = V
        self.edges = tuple((u, v, w) for u, v, w in edges if u & V and v & V)
        self.adj = {u: 0 for u in bits(V)}
        for u, v, _ in self.edges:
            self.adj[u] |= v
            self.adj[v] |= u

    def subgraph(self, V):
        return Graph(V, self.edges)

    @lru_cache(None)
    def components(self, S):
        out = []
        while S:
            queue = S & -S
            C = 0
            while queue:
                x = queue & -queue
                queue ^= x
                if C & x:
                    continue
                C |= x
                queue |= self.adj[x] & S & ~C
            out.append(C)
            S ^= C
        return tuple(out)

    @lru_cache(None)
    def cheap(self, r):
        out = []
        S = self.V
        while S:
            S = (S - 1) & self.V
            if S and sum(w for u, v, w in self.edges if bool(u & S) != bool(v & S)) < r:
                out.append(S)
        return tuple(out)

    @lru_cache(None)
    def robust(self, C, v, r):
        return bool(C & v) or all(C & ~S or S & v for S in self.cheap(r))

    @lru_cache(None)
    def compatible(self, C, D, r):
        return not any(not (C & ~S) and not (D & S) for S in self.cheap(r))

    def domains(self, h, roots):
        if h > self.V.bit_count():
            return [()]
        return [tuple(C for C in self.components(self.V ^ sum(H))
                      if all(C & R for R in roots))
                for H in combinations(bits(self.V), h - 1)]

    def exact(self, h, r, roots=()):
        @lru_cache(None)
        def search(dom):
            if not dom:
                return True
            if not dom[0]:
                return False
            for C in dom[0]:
                nxt = {tuple(D for D in ds if self.compatible(C, D, r))
                       for ds in dom[1:] if C not in ds}
                if search(tuple(sorted(nxt, key=lambda x: (len(x), x)))):
                    return True
            return False
        return search(tuple(sorted(set(self.domains(h, roots)), key=lambda x: (len(x), x))))

    def canonical(self, h, r, v, roots=()):
        return all(any(self.robust(C, v, r) for C in ds) for ds in self.domains(h, roots))

    def transfer(self, W, v, roots):
        return tuple((R & W) | (v if R & ~W else 0) for R in roots)

    def split(self, h, r, v, roots):
        comps = self.components(self.V ^ v)
        return self.canonical(h, r, v, roots) or any(
            self.subgraph(C | v).exact(h, r, self.transfer(C | v, v, roots)) for C in comps)

    def block_formula(self, h, r, roots=()):
        g = nx.Graph()
        g.add_nodes_from(bits(self.V))
        g.add_edges_from((u, v) for u, v, _ in self.edges)
        if g.number_of_nodes() <= 1:
            return self.exact(h, r, roots)
        for v in nx.articulation_points(g):
            if self.canonical(h, r, v, roots):
                return True
        for B in nx.biconnected_components(g):
            W = sum(B)
            marks = [R & W for R in roots]
            for C in self.components(self.V ^ W):
                a = 0
                for u in bits(C):
                    a |= self.adj[u] & W
                assert a.bit_count() == 1
                for i, R in enumerate(roots):
                    if R & C:
                        marks[i] |= a
            if self.subgraph(W).exact(h, r, tuple(marks)):
                return True
        return False


def main():
    rng = random.Random(10154)
    counts = [0, 0, 0]
    for X in nx.graph_atlas_g():
        n = len(X)
        if n < 3 or not nx.is_connected(X):
            continue
        vs = list(nx.articulation_points(X))
        if not vs:
            continue
        V = (1 << n) - 1
        for weighted in (False, True):
            G = Graph(V, [(1 << u, 1 << v, rng.randint(1, 4) if weighted else 1)
                          for u, v in X.edges()])
            root_choices = [(), (rng.randint(1, V),), (rng.randint(1, V), rng.randint(1, V))]
            for roots in root_choices:
                for h, r in [(2, 2), (3, 3), (4, 4), (3, 2), (2, 4), (n, n)]:
                    direct = G.exact(h, r, roots)
                    for v in vs:
                        assert direct == G.split(h, r, 1 << v, roots), (n, X.edges(), roots, h, r, v)
                        counts[0] += 1
                    assert direct == G.block_formula(h, r, roots)
                    counts[1] += 1
                    counts[2] += int(direct)
            # Bound memory of the caches, which retain graph instances.
            for f in (Graph.components, Graph.cheap, Graph.robust, Graph.compatible):
                f.cache_clear()
    print('PASS articulation tests, whole-block tests, YES cases:', *counts)


if __name__ == '__main__':
    main()
