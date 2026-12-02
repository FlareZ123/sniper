"""Exact graph-atlas diagnostics for Agent29 WOWII 258--261.
Requires networkx. Analytic proof is independent of enumeration.
"""
import itertools
from fractions import Fraction
import networkx as nx

def gamma_t(g):
    vs=list(g)
    pos={v:i for i,v in enumerate(vs)}
    masks=[sum(1<<pos[w] for w in g[v]) for v in vs]
    full=(1<<len(vs))-1
    for k in range(2,len(vs)+1):
        for D in itertools.combinations(range(len(vs)),k):
            cover=0
            for i in D:cover|=masks[i]
            if cover==full:return k
    raise AssertionError("no TDS")

def leafnum(g):
    n=len(g)
    if n==2:return 2
    vs=list(g)
    for k in range(1,n):
        for D in itertools.combinations(vs,k):
            if len(set(D)|set().union(*(set(g[v]) for v in D)))==n and nx.is_connected(g.subgraph(D)):
                return n-k
    raise AssertionError("no connected dominating set")

def boundary(g,A):
    return len(set().union(*(set(g[v]) for v in A))-set(A))

def metrics(g):
    ds=dict(nx.all_pairs_shortest_path_length(g))
    ecc={v:max(row.values()) for v,row in ds.items()}
    M={v for v in g if g.degree(v)==max(dict(g.degree()).values())}
    B={v for v in g if ecc[v]==max(ecc.values())}
    S={v for v in g if g.degree(v)==2}
    return [max(sum(d%2==0 for d in row.values()) for row in ds.values()),boundary(g,M),boundary(g,B),boundary(g,S)]

def main():
    gs=[g for g in nx.graph_atlas_g() if len(g)>=2 and nx.is_connected(g)]
    count=0
    best=[Fraction(0)]*4
    for g in gs:
        k,L,n=gamma_t(g),leafnum(g),len(g)
        assert L>=n-k-2*(k//2-1)
        for i,x in enumerate(metrics(g)):
            assert 2*x<=k*L
            best[i]=max(best[i],Fraction(x,k*L))
        if L>=3:
            for m in range(1<<n):
                A={v for i,v in enumerate(g) if m>>i&1}
                assert 2*boundary(g,A)<=k*L
                count+=1
    assert len(gs)==995 and count==116640
    assert best==[Fraction(1,2)]*4
    g=nx.path_graph(12)
    A={1,4,7,10}
    assert boundary(g,A)==8 and gamma_t(g)<=6 and leafnum(g)==2
    print(len(gs),"atlas graphs;",count,"arbitrary-boundary checks; sharp ratios",best,"PASS")
if __name__=="__main__":
    main()
