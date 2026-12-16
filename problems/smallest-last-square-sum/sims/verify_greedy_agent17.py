"""Exact subset DP and theorem diagnostics; Python 3, networkx for Atlas."""
from functools import lru_cache
from random import Random
import networkx as nx

def costs(w):
    n = len(w)
    @lru_cache(None)
    def dp(s):
        if not s:
            return 0, 0, 0, 0
        vs = [v for v in range(n) if (s >> v) & 1]
        ds = {v: sum(w[v][u] for u in vs) for v in vs}
        d = min(ds.values())
        tails = {v: dp(s ^ (1 << v)) for v in vs}
        opt2 = min(ds[v]**2 + tails[v][0] for v in vs)
        greedy2 = d*d + max(tails[v][1] for v in vs if ds[v] == d)
        opt3 = min(ds[v]**3 + tails[v][2] for v in vs)
        greedy3 = d**3 + max(tails[v][3] for v in vs if ds[v] == d)
        return opt2, greedy2, opt3, greedy3
    return dp((1 << n)-1)

def matrix(g):
    n = len(g)
    w = [[0]*n for _ in range(n)]
    for i,j in g.edges:
        w[i][j] = w[j][i] = g[i][j].get('weight', 1)
    return w

def chain(k):
    g = nx.Graph()
    g.add_nodes_from(range(4*k-1))
    for i in range(k):
        a,b,c = 3*i, 3*i+1, 3*i+2
        g.add_edges_from([(a,b),(b,c),(a,c)])
        if i:
            t = 3*k+i-1
            g.add_edges_from([(3*(i-1)+1,t),(t,a)])
    return g

def run():
    atlas = nx.graph_atlas_g()
    low = 0
    for g in atlas:
        o,d,o3,d3 = costs(matrix(g))
        assert d <= 2*o and d3 <= 4*o3
        assert 6*d <= 11*o
        degen = max(nx.core_number(g).values(), default=0)
        if degen <= 3:
            assert 7*d <= 9*o
            low += 1
    rng = Random(1733)
    weighted = 0
    for n in range(1,10):
        for _ in range(30):
            g = nx.Graph()
            g.add_nodes_from(range(n))
            for i in range(n):
                for j in range(i):
                    if rng.random() < 0.6:
                        g.add_edge(i,j,weight=rng.randrange(1,10))
            o,d,o3,d3 = costs(matrix(g))
            assert d <= 2*o and d3 <= 4*o3
            weighted += 1
    for k in range(1,5):
        o,d,_,_ = costs(matrix(chain(k)))
        assert (o,d) == (7*k-2,9*k-4), (k,o,d)
    print(f'PASS Atlas {len(atlas)} graphs, degeneracy<=3 {low}; weighted {weighted}; exact triangle-chain k=1..4')

if __name__ == '__main__':
    run()
