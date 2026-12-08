"""Finite diagnostics for simultaneous medico factors (not the general proof)."""
import itertools as it
import random
import networkx as nx


def check(G):
    V = list(G)
    d = dict(nx.all_pairs_shortest_path_length(G))
    I = {(x,y): {v for v in V if d[x][v]+d[v][y]==d[x][y]}
         for x,y in it.product(V, repeat=2)}
    M = {}
    for r in V:
        m = {(x,y): I[r,x]&I[r,y]&I[x,y] for x,y in it.product(V, repeat=2)}
        if all(len(t)==1 for t in m.values()):
            M[r] = {k:next(iter(t)) for k,t in m.items()}
    S = set(M)
    if not S:
        return None
    a = next(iter(S))
    K = nx.Graph()
    K.add_nodes_from(S)
    K.add_edges_from((x,y) for x,y in it.combinations(S,2) if I[x,y]&S=={x,y})
    D = dict(nx.all_pairs_shortest_path_length(K))
    edges = list(K.edges())
    classes = []
    for u,v in edges:
        for C in classes:
            p,q = C[0]
            if D[u][p]+D[v][q]!=D[u][q]+D[v][p]:
                C.append((u,v))
                break
        else:
            classes.append([(u,v)])
    P = []
    W = []
    for C in classes:
        u,v = C[0]
        if D[a][u]>D[a][v]:
            u,v=v,u
        pi = {x:M[u][v,x] for x in V}
        P.append(pi)
        W.append(d[u][v])
        for p,q in C:
            rho = {x:M[p][q,x] for x in V}
            assert all(d[pi[x]][pi[y]]==d[rho[x]][rho[y]]
                       for x,y in it.product(V,repeat=2))
    ds = {(x,y):sum(d[p[x]][p[y]] for p in P) for x,y in it.product(V,repeat=2)}
    e = {(x,y):d[x][y]-ds[x,y] for x,y in ds}
    assert all(v>=0 for v in e.values())
    assert all(e[x,y]==0 for x,y in it.product(S,repeat=2))
    assert all(sum(p[x]!=p[y] for p in P)<=1 for x,y in G.edges())
    for x,y,z in it.product(V,repeat=3):
        assert e[x,z]<=e[x,y]+e[y,z]
        for m in M.values():
            assert e[m[x,z],m[y,z]]<=e[x,y]
    H = set(S)
    while True:
        n = len(H)
        for x,y in it.combinations(tuple(H),2):
            H.update(I[x,y])
        if len(H)==n:
            break
    assert H=={x for x in V if e[x,a]==0}
    for x in V:
        gate = [y for y in H if all(d[x][v]==d[x][y]+d[y][v] for v in H)]
        assert len(gate)==1
        y = gate[0]
        assert all(p[x]==p[y] for p in P)
        assert d[x][y]==e[x,a]
        ell = [d[p[a]][p[x]] for p in P]
        for s in S:
            assert d[x][s]==e[x,a]+sum(l if p[s]==p[a] else w-l for p,w,l in zip(P,W,ell))
        gs = [y for y in S if all(d[x][v]==d[x][y]+d[y][v] for v in S)]
        predicted = [s for s in S if all(p[s]==p[x] for p in P)]
        assert gs==predicted
    return len(S),len(P),len(H),max(W,default=0)


def main():
    rng = random.Random(700541)
    count=0
    nonmod=0
    thick=0
    maxf=0
    for G in nx.graph_atlas_g():
        if not G or not nx.is_connected(G) or not nx.is_bipartite(G):
            continue
        r=check(G)
        if r:
            count+=1
            thick+=r[3]>1
            maxf=max(maxf,r[1])
    print('atlas rooted graphs',count,'thick factors',thick,'max factors',maxf)
    count=thick=maxf=0
    for _ in range(3000):
        n=rng.randrange(7,15)
        a=rng.randrange(2,n-1)
        G=nx.bipartite.random_graph(a,n-a,rng.random(),seed=rng.randrange(2**32))
        if not nx.is_connected(G):
            continue
        r=check(G)
        if r:
            count+=1
            thick+=r[3]>1
            maxf=max(maxf,r[1])
    print('random rooted graphs',count,'thick factors',thick,'max factors',maxf)
    G=nx.cartesian_product(nx.complete_bipartite_graph(2,3),nx.path_graph(3))
    print('non-distributive-factor example',check(G))


if __name__=='__main__':
    main()
