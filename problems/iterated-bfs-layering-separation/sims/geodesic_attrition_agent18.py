"""Finite diagnostics for the geodesic attrition proof; no rank premise."""
from collections import Counter
from itertools import combinations
import networkx as nx


def walk(G, x, r, prev=None):
    if r == 0:
        yield (x,)
    else:
        for y in G[x]:
            if y != prev:
                for p in walk(G, y, r-1, x):
                    yield (x,) + p


def cycles(G, length):
    if length > len(G):
        return 0
    def extend(path):
        x=path[0]
        if len(path)==length:
            return int(path[1]<path[-1] and G.has_edge(path[-1],x))
        return sum(extend(path+(y,)) for y in G[path[-1]]
                   if y>x and y not in path)
    return sum(extend((x,)) for x in G)


def check(G, r):
    D = max(dict(G.degree()).values(), default=0)
    if D == 0:
        return 0, 0
    dist = dict(nx.all_pairs_shortest_path_length(G))
    geod = {}
    g, h = 1, 0
    for x in G:
        for i in range(1, r+1):
            paths = [p for p in walk(G, x, i) if dist[x][p[-1]] == i]
            for k, v in Counter(p[-1] for p in paths).items():
                g = max(g, v)
            if i < r:
                h = max([h]+[sum(dist[x][z] == i for z in G[y])
                              for y in G if dist[x][y] == i])
            if i == r:
                geod[x] = paths
    no_even = all(cycles(G, 2*i) == 0 for i in range(2, r+1))
    for x in G:
        bad = [p for p in walk(G, x, r) if dist[x][p[-1]] != r]
        assert len(bad) <= (r-1)*(g-1+h)*D**(r-1)
        for p in bad:
            i = next(i for i in range(1, r+1) if dist[x][p[i]] != i)
            assert i >= 2 and dist[x][p[i]] in (i-1, i-2)
        if no_even:
            assert g == 1 and h <= 1
    overlap = 0
    for u,v in G.edges:
        left = {p[-1]:p for p in geod[u]}
        right = {p[-1]:p for p in geod[v]}
        for z in left.keys() & right.keys():
            p, q = left[z], right[z]
            w = next(w for w in p if w in q)
            t = p.index(w)
            assert t == q.index(w) and 1 <= t <= r
            assert not (set(p[:t]) & set(q[:t]))
            assert G.has_edge(u,v)
            overlap += G.degree(z)
    L = cycles(G, 2*r+1)
    assert overlap <= (r-1)*h*G.number_of_edges()*D**r + (2*r+1)*L*D
    return len(G), G.number_of_edges()


def book(n):
    G=nx.Graph([(0,1)])
    for i in range(n):
        a,b=2+2*i,3+2*i
        G.add_edges_from([(0,a),(a,b),(b,1)])
    G.add_edges_from([(0,2*n+2),(2*n+2,2*n+3),(2*n+3,0)])
    return G


if __name__ == '__main__':
    totals=Counter()
    for G in nx.graph_atlas_g():
        if len(G) < 2 or not nx.is_connected(G):
            continue
        for r in range(2,5):
            v,m=check(G,r)
            totals['graphs/radii']+=1
            totals['roots']+=v
            totals['edge/radius pairs']+=m
    for n in range(1,5):
        G=book(n)
        assert len([p for p in walk(G,0,3) if p[-1]==1 and len(set(p))==4])==n
        for k in range(1,len(G)+1):
            for S in combinations(G,k):
                K=G.subgraph(S)
                for x in K:
                    dist=nx.single_source_shortest_path_length(K,x)
                    for y,d in dist.items():
                        if d<=3:
                            assert sum(1 for _ in nx.all_shortest_paths(K,x,y))<=3
                        if d<3:
                            assert sum(dist[z]==d for z in K[y])<=1
                totals['book induced subgraphs']+=1
    print(dict(totals), 'PASS')
