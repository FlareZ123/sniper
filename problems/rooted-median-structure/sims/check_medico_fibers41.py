#!/usr/bin/env python3
"""Literal graph-distance check of the two-root fiber and local-clamp theorems."""
from itertools import combinations, product
from collections import defaultdict
import random
import networkx as nx


def distances(G):
    return dict(nx.all_pairs_shortest_path_length(G))


def med(D, a, b, c):
    return [z for z in D if all(D[x][z]+D[z][y] == D[x][y]
                                for x, y in ((a,b),(a,c),(b,c)))]


def roots(D):
    return [a for a in D if all(len(med(D,a,b,c)) == 1
                               for b,c in combinations(D,2))]


def verify_pair(G,D,a,b):
    P = [p for p in D if D[a][p]+D[p][b] == D[a][b]]
    pi = {v:med(D,a,b,v)[0] for v in D}
    for v,p in pi.items():
        assert all(D[v][z] == D[v][p]+D[p][z] for z in P)
    E = {v:{w:D[v][w]-D[pi[v]][pi[w]] for w in D} for v in D}
    classes = []
    q = {}
    for v in D:
        if v not in q:
            j = len(classes)
            C = [w for w in D if E[v][w] == 0]
            assert all(w not in q for w in C)
            classes.append(C)
            q.update((w,j) for w in C)
    o=q[a]
    Q=nx.Graph(); Q.add_nodes_from(range(len(classes)))
    Q.add_edges_from((q[v],q[w]) for v,w in G.edges if q[v]!=q[w])
    DQ=distances(Q)
    for v,w in product(D,repeat=2):
        assert E[v][w] == DQ[q[v]][q[w]]
    assert o in roots(DQ)
    F=[{pi[v] for v in C} for C in classes]
    assert F[o]==set(P)
    assert all(len(C)==len(F[i]) for i,C in enumerate(classes))
    DP={p:{r:D[p][r] for r in P} for p in P}
    meet={(p,r):med(DP,a,p,r)[0] for p,r in product(P,repeat=2)}
    join={(p,r):med(DP,b,p,r)[0] for p,r in product(P,repeat=2)}
    thick=[]
    for l,u in product(P,repeat=2):
        if D[a][u]-D[a][l]==2 and D[l][u]==2:
            mids=[z for z in P if D[l][z]==D[z][u]==1]
            if len(mids)>=3: thick.append((l,u,set(mids)))
    actual=set(roots(D)); pr=set(roots(DP))
    # The thick-diamond criterion is checked against literal medians in P.
    loc={p for p in P if all(join[l,meet[p,u]] not in mids for l,u,mids in thick)}
    assert loc==pr
    bounds=[]
    for j,S in enumerate(F):
        for k,T in enumerate(F):
            if DQ[o][k]+DQ[k][j]==DQ[o][j]: assert S <= T
        assert all(meet[x,y] in S and join[x,y] in S for x,y in product(S,repeat=2))
        lo=min(S,key=lambda x:D[a][x]); hi=max(S,key=lambda x:D[a][x]); bounds.append((lo,hi))
        assert all(meet[lo,x]==lo and join[hi,x]==hi for x in S)
        H=G.subgraph(S); DH=distances(H)
        assert all(DH[x][y]==DP[x][y] for x,y in product(S,repeat=2))
    pred={p for p in loc if all(join[l,meet[p,u]] in F[j] for j,(l,u) in enumerate(bounds))}
    assert pred==actual.intersection(P)
    # Full root projections, and the factorwise membership criterion.
    qr=set(roots(DQ)); members={(pi[v],q[v]) for v in D}
    assert len(members)==len(D)
    for v in D:
        p,t=pi[v],q[v]
        if v in actual: assert p in pr and t in qr
        if p not in pr or t not in qr: continue
        good=True
        for x,y in combinations(D,2):
            z=med(DP,p,pi[x],pi[y])[0]; w=med(DQ,t,q[x],q[y])[0]
            if (z,w) not in members: good=False; break
        assert good==(v in actual)
    return len(P),len(Q),len(thick)


def atlas():
    graphs=pairs=thick=0
    for G in nx.graph_atlas_g():
        if len(G)<2 or not nx.is_connected(G) or not nx.is_bipartite(G): continue
        D=distances(G); rr=roots(D)
        if len(rr)<2: continue
        graphs+=1
        for a,b in combinations(rr,2):
            _,_,t=verify_pair(G,D,a,b); pairs+=1; thick+=t
    print(f'atlas PASS graphs={graphs} root_pairs={pairs} thick_intervals={thick}')


def build(P,Q,F):
    G=nx.Graph(); G.add_nodes_from((p,q) for q in Q for p in F[q])
    for q in Q:
        G.add_edges_from(((p,q),(r,q)) for p,r in P.edges if p in F[q] and r in F[q])
    for q,s in Q.edges:
        G.add_edges_from(((p,q),(p,s)) for p in F[q]&F[s])
    return G


def constructed():
    rng=random.Random(410812)
    # Boolean 3-cube, thick rank-two lattice, product of a thick diamond and edge.
    B=nx.convert_node_labels_to_integers(nx.hypercube_graph(3),ordering='sorted')
    M=nx.complete_bipartite_graph(2,3)
    X=nx.cartesian_product(M,nx.path_graph(2))
    cases=0
    for P,a,b in [(B,0,7),(M,0,1),(X,(0,0),(1,1))]:
        D=distances(P); V=list(P)
        meet={(p,r):med(D,a,p,r)[0] for p,r in product(V,repeat=2)}
        join={(p,r):med(D,b,p,r)[0] for p,r in product(V,repeat=2)}
        subs=[]
        for m in range(1,1<<len(V)):
            S={V[i] for i in range(len(V)) if m>>i&1}
            if not all(meet[p,r] in S and join[p,r] in S for p,r in product(S,repeat=2)): continue
            H=P.subgraph(S)
            if nx.is_connected(H):
                DH=distances(H)
                if all(DH[p][r]==D[p][r] for p,r in product(S,repeat=2)): subs.append(S)
        for Q,o in [(nx.path_graph(4),0),(nx.complete_bipartite_graph(2,3),0),
                    (nx.convert_node_labels_to_integers(nx.hypercube_graph(2),ordering='sorted'),0)]:
            DQ=distances(Q)
            for k in range(12):
                # Force a common p so every parent-intersection admits a singleton.
                p0=rng.choice(V); F={o:set(P)}
                for q in sorted(Q,key=lambda q:DQ[o][q]):
                    if q==o: continue
                    cap=set(P)
                    for r in F:
                        if DQ[o][r]+DQ[r][q]==DQ[o][q]: cap &= F[r]
                    F[q]=rng.choice([S for S in subs if p0 in S and S<=cap])
                G=build(P,Q,F); DG=distances(G)
                assert all(DG[p,q][r,s]==D[p][r]+DQ[q][s] for (p,q),(r,s) in product(G,repeat=2))
                assert (a,o) in roots(DG) and (b,o) in roots(DG)
                verify_pair(G,DG,(a,o),(b,o)); cases+=1
    print(f'converse PASS cases={cases}')


def false_lift():
    # The canonical quotient can have every vertex medico although none
    # of its nonbase medicos lifts.  The 10-vertex partial cube example.
    base={0,1,2,3}; F={0:base,1:{0,2,3},2:{0,1,3}}
    P=nx.Graph([(0,1),(0,2),(1,3),(2,3)])
    Q=nx.Graph([(0,1),(0,2)])
    G=build(P,Q,F); D=distances(G)
    assert set(roots(D))=={(0,0),(3,0)}
    assert set(roots(distances(Q)))==set(Q)
    assert verify_pair(G,D,(0,0),(3,0))==(4,3,0)
    print('nonlift PASS order=10 roots=2 quotient_roots=3')


if __name__=='__main__':
    atlas(); constructed(); false_lift()
