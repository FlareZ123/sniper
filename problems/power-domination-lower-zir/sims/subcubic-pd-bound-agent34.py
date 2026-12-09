import itertools
import random
from collections import defaultdict
import networkx as nx


def closure(g, seeds, trace=False):
    blue = set(seeds)
    sources = set()
    while True:
        move = next(((p, next(iter(g[p] - blue))) for p in blue
                     if len(g[p] - blue) == 1), None)
        if move is None:
            return (blue, blue - sources) if trace else blue
        p, w = move
        blue.add(w)
        sources.add(p)


def z_ir(g, S):
    return all(s not in closure(g, S - {s}) for s in S)


def maximal(g, S):
    return z_ir(g, S) and all(not z_ir(g, S | {v}) for v in g.keys() - S)


def neighborhood(g, Y):
    return Y | set().union(*(g[v] for v in Y))


def certificate(g, S):
    C, T = closure(g, S, True)
    B = g.keys() - C
    W = neighborhood(g, C) - C
    U = B - W
    assert len(T) == len(S)
    assert all(len(g[u]) == 1 and g[u] <= W for u in U)
    D = {w for w in W if len(g[w] & U) >= 2}
    p_of = {d: next(iter(g[d] & C)) for d in D}
    P = set(p_of.values())
    assert len(P) == len(D) and P <= T
    assert all(len(g[d] & C) == 1 and len(g[p] & B) == 2 for d,p in p_of.items())
    w_of = {d: next(iter((g[p] & B) - {d})) for d,p in p_of.items()}
    assert set(w_of.values()) <= W-D
    Q = T-P
    Y = D | Q
    R = W-D
    W0 = neighborhood(g, Y) & R
    multi = {w for w in R-W0 if len(g[w] & C) >= 2}
    Y |= multi
    remaining = R - neighborhood(g, Y)
    assert all(len(g[w] & C) == 1 and len(g[w]) == 2 and len(g[w] & R) == 1 for w in remaining)
    partner = {w: next(iter(g[w] & R)) for w in remaining}
    for w in sorted(remaining):
        if partner[w] in remaining and w < partner[w]:
            Y.add(w)
    remaining = R-neighborhood(g, Y)
    groups = defaultdict(list)
    for w in remaining:
        assert partner[w] not in remaining
        groups[partner[w]].append(w)
    exceptions = defaultdict(list)
    for v, ws in groups.items():
        if len(ws) >= 2:
            Y.add(v)
        elif g[v] & U:
            q = next(iter(g[v] & C))
            assert q in Q and len(g[v] & C) == 1
            exceptions[q].append(v)
    for q, vs in exceptions.items():
        if len(vs) >= 2:
            Y.remove(q)
        Y.update(vs)
    assert len(Y) <= len(S) + (len(D)+len(exceptions))//2
    assert closure(g, neighborhood(g,Y)) == set(g)
    return len(D), len(exceptions), len(Y)-len(S)


def adj(G):
    return {v:set(G[v]) for v in G}


def run():
    rng = random.Random(34081202)
    counts = [0]*5
    def test(G,S):
        g=adj(G)
        if not maximal(g,S):
            return
        d,e,extra = certificate(g,S)
        counts[0]+=1
        counts[1]+=bool(d)
        counts[2]+=bool(e)
        counts[3]+=extra>0
        counts[4]=max(counts[4],extra)
    for G in nx.graph_atlas_g():
        if max(dict(G.degree()).values(),default=0)>3:
            continue
        for mask in range(1<<len(G)):
            test(G,{i for i in G if mask>>i&1})
    print('atlas',counts,flush=True)
    for _ in range(2500):
        n=rng.randrange(5,15)
        G=nx.empty_graph(n)
        pairs=list(itertools.combinations(range(n),2));rng.shuffle(pairs)
        for a,b in pairs:
            if G.degree(a)<3 and G.degree(b)<3 and rng.random()<0.45:
                G.add_edge(a,b)
        g=adj(G)
        S=set()
        order=list(g);rng.shuffle(order)
        for v in order:
            if z_ir(g,S|{v}):S.add(v)
        test(G,S)
    print('random',counts,flush=True)
    for k in range(4,26,2):
        for _ in range(70):
            G=nx.Graph();S=set(range(k));G.add_nodes_from(S)
            for i in S:
                p,d,l,r=4*i+k,4*i+k+1,4*i+k+2,4*i+k+3
                G.add_edges_from([(i,p),(p,d),(d,l),(d,r)])
            order=list(S);rng.shuffle(order)
            for i,j in zip(order[::2],order[1::2]): G.add_edge(i,j)
            order=list(S);rng.shuffle(order)
            for a,(i,j) in enumerate(zip(order[::2],order[1::2])):
                w=5*k+a;G.add_edges_from([(w,4*i+k),(w,4*j+k)])
            test(G,S)
    print('structured',counts,flush=True)
    G=nx.Graph()
    G.add_edges_from([(0,5),(1,6),(2,7),(3,8),(4,9),(1,3),(2,4),
                      (5,10),(10,11),(10,12),(6,13),(13,14),(13,15),
                      (5,16),(16,17),(17,18),(17,7),(7,19),(19,6)])
    assert maximal(adj(G),set(range(5)))
    assert certificate(adj(G),set(range(5))) == (2,1,1)
    print('exceptional leaf blocker PASS')


if __name__ == '__main__': run()
