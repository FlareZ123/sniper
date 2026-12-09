"""Supplementary exact small-graph checks, not a proof premise. Python 3 + NetworkX."""
import itertools
from fractions import Fraction
import networkx as nx

def forest_order(g):
    for k in range(len(g), 0, -1):
        if any(nx.is_forest(g.subgraph(S)) for S in itertools.combinations(g, k)):
            return k
    raise AssertionError

def independence(g):
    for k in range(len(g), 0, -1):
        if any(not g.subgraph(S).number_of_edges() for S in itertools.combinations(g, k)):
            return k
    raise AssertionError

def stats(g):
    d = dict(nx.all_pairs_shortest_path_length(g))
    D = max(max(v.values()) for v in d.values())
    B = [b for b, v in d.items() if max(v.values()) == D]
    p, n = len(B), len(g)
    A = Fraction(sum(sum(d[b].values()) for b in B), p * (n - 1))
    return D, p, A, forest_order(g), independence(g)

def shared(t, L):
    g = nx.Graph()
    S, C = list(range(t)), list(range(t, 2*t))
    g.add_edges_from(itertools.product(S, C))
    for i in S:
        g.add_edges_from((i, 2*t+i*L+j) for j in range(L))
    return g

if __name__ == '__main__':
    count = d4 = threshold = 0
    for g in nx.graph_atlas_g():
        if len(g) < 2 or not nx.is_connected(g):
            continue
        D, p, A, f, a = stats(g)
        n = len(g)
        count += 1
        if D == 4 and f-a == 1:
            s = n-a
            assert p <= n-s and s >= 2
            lower = Fraction(s,n-1) + Fraction(2*n,s*(n-1)) - Fraction(4,n-1)
            assert 4-A >= lower
            assert ((4-A)*(n-1)+4)**2 >= 8*n
            d4 += 1
        if D >= 4 and f <= D+2:
            c = (D-1)*(D-2)//2 - (f-D)
            assert A <= D-1-Fraction(c,n-1)
            threshold += 1
    print('atlas',count,'D4 gap1',d4,'D>=4 f<=D+2',threshold)
    cnt = 0
    for t in range(2,5):
        for L in range(1,4):
            if t*(L+2) > 15:
                continue
            g = shared(t,L)
            n = len(g)
            D,p,A,f,a = stats(g)
            assert D == 4 and p == t*L and f-a == 1
            assert a == t*(L+1) and A == 4-Fraction(2*L+3*t,n-1)
            cnt += 1
    print('shared-core exact subsets',cnt)
