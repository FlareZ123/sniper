"""Independent finite diagnostics for fixed clique caps; Python 3 + NetworkX.
The universal theorem is analytic, not inferred from these checks.
"""
import itertools as it
import random
import networkx as nx


def forbidden(g, a, b):
    n = len(g)
    universe = (1 << n) - 1
    anti = [universe ^ ((1 << u) | sum(1 << v for v in g[u])) for u in range(n)]
    for chosen in it.combinations(range(n), a):
        common = universe
        for u in chosen:
            common &= anti[u]
        if common.bit_count() >= b:
            return True
    return False


def universal_cap(a, b):
    if a == b == 1:
        return 1
    if a == 1:
        return max(2, b-2)
    return a+b-(2 if b <= 3 else 3)


def bound(a, b, t):
    if t <= 2 or a == b == 1:
        return 1
    if t == 3:
        return (a+b+3)//3
    if t == 4:
        return max(2, (a+b)//2)
    return universal_cap(a, b)


class MinorOracle:
    """All connected sets, exact disjoint-and-touching clique search."""
    def __init__(self, g):
        self.n = n = len(g)
        adj = [sum(1 << j for j in g[i]) for i in range(n)]
        sets, neigh = [], []
        self.mask = [0]*(n+1)
        for k in range(1, n+1):
            for S in it.combinations(range(n), k):
                m = sum(1 << i for i in S)
                z = 1 << S[0]
                while True:
                    old = z
                    for i in S:
                        if z >> i & 1:
                            z |= adj[i] & m
                    if z == old:
                        break
                if z != m:
                    continue
                self.mask[k] |= 1 << len(sets)
                sets.append(m)
                w = 0
                for i in S:
                    w |= adj[i]
                neigh.append(w)
            self.mask[k] |= self.mask[k-1]
        self.compat = [0]*len(sets)
        for i, m in enumerate(sets):
            x = 0
            for j in range(i):
                if not (m & sets[j]) and neigh[i] & sets[j]:
                    x |= 1 << j
            self.compat[i] = x

    def has(self, t, cap):
        def search(cands, k):
            if k == 0:
                return True
            while cands.bit_count() >= k:
                i = cands.bit_length()-1
                cands ^= 1 << i
                if search(cands & self.compat[i], k-1):
                    return True
            return False
        return search(self.mask[min(self.n, cap)], t)

    def minimum(self, t):
        for c in range(1, self.n-t+2):
            if self.has(t, c):
                return c
        return None


def sharp(a, b, t):
    c = bound(a,b,t)
    if c == 1:
        return nx.complete_graph(t)
    if t == 3:
        return nx.cycle_graph(a+b+1)
    if c == 2:
        # Join C4 with t-3 universal vertices; clique number t-1.
        g = nx.complete_graph(t+1)
        g.remove_edges_from([(0,2),(1,3)])
        return g
    if t == 4:
        # Subdivide one edge of K4 into a path of a+b-1 vertices.
        p = a+b-1
        g = nx.path_graph(p)
        g.add_edges_from([(p,p+1),(0,p),(0,p+1),(p-1,p),(p-1,p+1)])
        return g
    # The A24 K4+path family, joined with t-5 universal vertices.
    g = nx.complete_graph(t-1)
    g.add_edges_from(nx.utils.pairwise(range(t-1,t-1+c)))
    g.add_edges_from([(0,t-1),(1,t-1),(2,t-2+c),(3,t-2+c)])
    g.add_edges_from((u,v) for u in range(4,t-1) for v in range(t-1,t-1+c))
    return g


def check_graph(g):
    n = len(g)
    if n < 3:
        return 0
    oracle = MinorOracle(g)
    caps = {t: oracle.minimum(t) for t in range(3,n+1)}
    total = 0
    for a in range(1,min(6,n)+1):
        for b in range(a,min(8,n)+1):
            if forbidden(g,a,b):
                continue
            for t, c in caps.items():
                if c is not None:
                    assert c <= bound(a,b,t), (list(g.edges()),a,b,t,c)
                    total += 1
    return total


def main():
    atlas = nx.graph_atlas_g()
    total = sum(check_graph(g) for g in atlas)
    print('atlas', len(atlas), 'implications', total)
    rng = random.Random(261207)
    total = 0
    for i in range(100):
        n = 8+i%3
        g = nx.gnp_random_graph(n, (1+i%9)/10, seed=rng.randrange(2**32))
        total += check_graph(g)
    print('random',100,'implications',total)
    explicit = exhaustive = 0
    for a in range(1,9):
        for b in range(a,9):
            for t in range(3,8):
                g = sharp(a,b,t)
                c = bound(a,b,t)
                assert not forbidden(g,a,b), (a,b,t,list(g.edges()))
                explicit += 1
                if len(g)<=11:
                    oracle = MinorOracle(g)
                    assert oracle.has(t,c), (a,b,t,c)
                    assert c==1 or not oracle.has(t,c-1), (a,b,t,c)
                    exhaustive += 1
    print('sharp forbidden checks',explicit,'exact minor/cap checks',exhaustive)

if __name__ == '__main__':
    main()
