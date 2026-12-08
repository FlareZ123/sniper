from fractions import Fraction as F
from itertools import combinations
from collections import Counter
import networkx as nx
import random


def verify(g,t):
    n=len(g); d=dict(g.degree()); x={v:F(1,d[v]+1) for v in g}
    s={v:sum((x[u] for u in g[v]),F(0)) for v in g}
    z={v:s[v]+t*x[v]-1 for v in g}
    D={v:sum((x[u]**2 for u in g[v]),F(0))+2*sum((x[u]*x[w] for u,w in combinations(g[v],2) if g.has_edge(u,w)),F(0))-s[v]**2/t for v in g}
    c={frozenset([u,v]):len(set(g[u])&set(g[v])) for u,v in g.edges()}
    W={frozenset([u,v]):F(1,max(d[u],d[v]))-(c[frozenset([u,v])]+2)*x[u]*x[v] for u,v in g.edges()}
    C={v:(F(1,2)-F(1,t))*x[v]-F(t-1,2)*x[v]**2 for v in g}
    L={v:z[v]**2/(2*t)+D[v]/2+sum(W[frozenset([u,v])] for u in g[v])/2 for v in g}
    S=sum((F(1,max(d[u],d[v])) for u,v in g.edges()),F(0))-F(n,2*t)
    assert sum(L[v]+C[v] for v in g)==S and S>0
    assert all(w>=0 for w in W.values()) and all(a>=0 for a in D.values())
    for v in g:
        assert L[v]+C[v]>=0
        if t==2:
            assert L[v]>=F(51,100)*x[v]**2,(g.edges(),v,L[v],x[v])
        elif t==3 and d[v]==4:
            assert L[v]>=F(2,175)
        elif t==4 and d[v]==5:
            assert L[v]>=F(1,162)
        rv=sum(min(x[v],x[u]) for u in g[v]);out=d[v]*x[v]-rv;inn=s[v]-rv
        assert inn-out==z[v]-(t-1)*x[v]
        assert sum(W[frozenset([u,v])] for u in g[v])>=rv**2/d[v]
    return S


def main():
    graphs=[g for g in nx.graph_atlas_g() if len(g)>=2 and nx.is_connected(g)]
    rng=random.Random(931208)
    for j in range(250):
        n=rng.randrange(7,22)
        if j%2:
            h=nx.gnp_random_graph(n,rng.uniform(.25,.85),seed=rng.randrange(10**9)); g=nx.line_graph(h)
            if len(g)>110: continue
        else:g=nx.gnp_random_graph(n,rng.uniform(.25,.9),seed=rng.randrange(10**9))
        if len(g)>=2 and nx.is_connected(g):graphs.append(g)
    C=Counter()
    for g in graphs:
        delta=min(dict(g.degree()).values())
        if delta<3:continue
        amax=max(max(map(len,nx.find_cliques(nx.complement(g.subgraph(g[v])))),default=0) for v in g)
        for t in range(max(2,amax),delta):
            verify(g,t);C[t]+=1
    print('critical graph-parameter cases',sum(C.values()),'by t',dict(sorted(C.items())),'PASS exact fractions')

if __name__=='__main__':main()
