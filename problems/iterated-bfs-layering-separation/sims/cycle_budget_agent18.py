"""Finite diagnostics for the half-cycle arc and averaged-cycle-budget lemmas.
NetworkX 3.6.1; analytic theorem does not depend on these tests.
"""
from collections import Counter
from fractions import Fraction
import networkx as nx


def walks(G, q):
    def extend(w):
        if len(w) == q + 1:
            yield w
        else:
            for z in G[w[-1]]:
                if len(w) < 2 or z != w[-2]:
                    yield from extend(w + (z,))
    for x in G:
        yield from extend((x,))


def cycle_data(G, bound):
    C = Counter()
    arcs = {l: set() for l in range(3, bound + 1)}
    for cy in nx.simple_cycles(G, length_bound=bound):
        l = len(cy)
        if l < 3:
            continue
        C[l] += 1
        s = (l + 1) // 2
        for seq in (cy, cy[::-1]):
            for i in range(l):
                arcs[l].add(tuple(seq[(i + j) % l] for j in range(s + 1)))
    return C, arcs


def has_arc(w, arcs, bound):
    return any(w[i:i + (l + 1)//2 + 1] in arcs[l]
               for l in range(3, bound + 1)
               for i in range(len(w) - (l + 1)//2))


def stats(G, r):
    d = dict(G.degree())
    j, D, m = max(d.values()), min(d.values()), G.number_of_edges()
    C, arcs = cycle_data(G, 2*r+1)
    dist = dict(nx.all_pairs_shortest_path_length(G))
    counts = {}
    for x in G:
        cnt = {x: 1}
        for y in sorted(dist[x], key=dist[x].get):
            if y != x:
                cnt[y] = sum(cnt[z] for z in G[y] if dist[x][z] == dist[x][y] - 1)
        counts[x] = cnt
    nwalk = nbad = ndouble = 0
    pb = Fraction(0)
    pdouble = Fraction(0)
    goodends = {}
    def prob(w):
        ans = Fraction(1, 2*m)
        for v in w[1:-1]:
            ans /= d[v]-1
        return ans
    for w in walks(G, r):
        nwalk += 1
        x, y = w[0], w[-1]
        geo = dist[x][y] == r
        bad = not geo or counts[x][y] != 1
        if bad:
            nbad += 1
            assert has_arc(w, arcs, 2*r if geo else 2*r-1), (w, geo)
            if D >= 2:
                pb += prob(w)
    for w in walks(G, r+1):
        v, u, z = w[0], w[1], w[-1]
        geofull = dist[v][z] == r+1
        geosuffix = dist[u][z] == r
        good = geofull and geosuffix and counts[u][z] == 1
        if good:
            s = goodends.setdefault((v,u), set())
            assert z not in s
            s.add(z)
        else:
            ndouble += 1
            assert (not geofull and has_arc(w, arcs, 2*r+1)) or (
                not geosuffix and has_arc(w[1:], arcs, 2*r-1)) or (
                geosuffix and counts[u][z] != 1 and has_arc(w[1:], arcs, 2*r))
            if D >= 2:
                pdouble += prob(w)
    for u,v in G.edges():
        assert not goodends.get((u,v), set()) & goodends.get((v,u), set())
    def arc_bound(q, lmax):
        return sum(Fraction(l * (q-(l+1)//2+1)*C[l], m*(D-1)**((l+1)//2-1))
                   for l in range(3,lmax+1))
    if D >= 2:
        assert pb <= arc_bound(r,2*r)
        assert pdouble <= arc_bound(r+1,2*r+1)+arc_bound(r,2*r)
    for t in range(1,r):
        actual = sum(dist[x][u] == dist[x][v] == t
                     for u,v in G.edges() for x in G)
        upper = sum((2*s+1)*C[2*s+1]*j**(t-s) for s in range(1,t+1))
        assert actual <= upper, (t,actual,upper)
    return nwalk, nbad, ndouble


def book(n):
    G=nx.Graph()
    for i in range(n):
        G.add_edges_from([(0,2*i+2),(2*i+2,2*i+3),(2*i+3,1)])
    return G


def main():
    totals=Counter()
    for G in nx.graph_atlas_g():
        if len(G)<2 or not nx.is_connected(G):
            continue
        for r in range(2,4 if len(G)>=7 else 5):
            w,b,z=stats(G,r)
            totals.update(graph_radii=1,walks=w,bad_walks=b,bad_extensions=z)
    # Hereditary budget for the length-three path book; any surviving six-cycle
    # uses two complete paths. No other simple cycles exist.
    G=book(5)
    vertices=list(G)
    for mask in range(1<<len(vertices)):
        K=G.subgraph([x for i,x in enumerate(vertices) if mask>>i&1])
        if not K.number_of_edges():
            continue
        C,_=cycle_data(K,9)
        assert all(l==6 for l in C)
        assert 6*C[6] <= K.number_of_edges()*max(dict(K.degree()).values())
        totals['book_subgraphs']+=1
    assert len(list(nx.all_shortest_paths(book(32),0,1)))==32
    print(dict(totals))

if __name__=='__main__':
    main()
