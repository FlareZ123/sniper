"""Run python test_Qpair108.py (networkx, sympy). Exact positive-completion tests."""
from Qpair108 import *
import networkx as nx
import random
rng=random.Random(108)
for graph in (nx.petersen_graph(),nx.dodecahedral_graph(),nx.cubical_graph(),nx.complete_graph(4)):
    n=len(graph); G=[set(graph[v]) for v in range(n)]
    L=[[3*int(i==j)-int(j in G[i]) for j in range(1,n)] for i in range(1,n)]
    M,d=inverse_num(L);M=[[0]*n]+[[0]+row for row in M]
    r=lambda a,b:F(M[a][a]+M[b][b]-2*M[a][b],d)
    for _ in range(20):
        selected=[rng.randrange(n)]
        while len(selected)<rng.randint(2,n-1):
            v=rng.choice(sorted({v for u in selected for v in G[u]}-set(selected)))
            selected.append(v)
        idx={v:i for i,v in enumerate(selected)}
        P=[{idx[w] for w in G[v] if w in idx} for v in selected]
        front=[i for i in range(len(P)) if len(P[i])<3];s=[3-len(P[i]) for i in front]
        fidx={selected[i]:j for j,i in enumerate(front)}
        true=[tuple(sorted(fidx[v] for v in G[w] if v in fidx)) for w in set(range(n))-set(selected)]
        true=[ns for ns in true if ns]
        masks=tuple(ns for k in (1,2,3) for ns in combinations(range(len(front)),k))
        geo=Geometry(P,front,s,masks)
        for a,b in combinations(range(len(P)),2):
            lo,hi,r0,costs,high=geo.pair(a,b);T=r(selected[a],selected[b])
            assert lo<=T<=hi
            cap,cs,_=geo.budget(a,b,T)
            assert sum(cs[masks.index(ns)] for ns in true)<=cap
        for l in (1,2):
            exact={edge(a,b):r(selected[a],selected[b]) for a,b in combinations(range(len(P)),2)}
            reason,info=prepare(P,l*graph.number_of_edges(),front,s,masks,{},exact)
            assert reason is None,(graph,selected,l,reason)
            assert all(l in dom for dom in info['domains'].values())
            assert all(sum(info['costs'][ns][k] for ns in true)<=c for k,c in enumerate(info['caps']))
print('PASS: 80 induced partial graphs, 160 uniform label cases')
