#!/usr/bin/env python3
"""Exact finite diagnostics for mixed-degree and private-row overlap theorems.
Requires Python 3 and NetworkX. Proof does not rely on these finite tests.
"""
from itertools import combinations
from functools import lru_cache
from random import Random
import networkx as nx


def alpha(G):
    G=nx.convert_node_labels_to_integers(nx.Graph(G)); n=len(G)
    adj=[sum(1<<j for j in G[i]) for i in range(n)]
    @lru_cache(None)
    def f(mask):
        if not mask:return 0
        v=max((i for i in range(n) if mask>>i&1),key=lambda i:(adj[i]&mask).bit_count())
        return max(f(mask^(1<<v)),1+f(mask&~((1<<v)|adj[v])))
    return f((1<<n)-1)


def check_enhanced(G,sets):
    a=alpha(G); n=len(G)
    for S in sets:
        H=G.subgraph(set(G)-S)
        rhs=2*(len(H)+nx.number_connected_components(H))+sum(3-G.degree(v) for v in S)
        assert 6*a>=rhs,(list(G.edges()),S,a,rhs)
    return len(sets)


def check_mixed(K):
    assert nx.is_connected(K) and min(dict(K.degree()).values())>=2 and max(dict(K.degree()).values())<=3
    B={v for v in K if K.degree(v)==3}; P=set(K)-B;n=len(K)
    assert B
    nu=len(nx.max_weight_matching(nx.Graph(K),maxcardinality=True)); d=n-2*nu
    h=alpha(K.subgraph(B)); N=K.number_of_edges()+len(P); L=N-n+nu
    assert 3*h>=len(B)+d,(list(K.edges()),d,h)
    assert 3*(n-h)<=2*L
    if N<=20:
        # Independent binary column enumeration to check hitting-set dual and cover.
        rows=[0]*n
        for i,(u,v) in enumerate(K.edges()):rows[u]|=1<<i;rows[v]|=1<<i
        for i,v in enumerate(sorted(P),K.number_of_edges()):rows[v]|=1<<i
        full=(1<<N)-1; found=0
        for m in range(1<<N):
            if m.bit_count()>found and all((m&r).bit_count()<=2 for r in rows):found=m.bit_count()
        assert found==L
    return d


def subsets(V):
    return [set(S) for k in range(len(V)+1) for S in combinations(V,k)]


def barrier(K):
    best=-len(K); A=None
    for S in subsets(list(K)):
        d=sum(len(C)%2 for C in nx.connected_components(K.subgraph(set(K)-S)))-len(S)
        if d>best:best=d;A=S
    return best,A


def diss_set(K):
    # Local maximum cut, counting parallel edges separately.
    side={v:0 for v in K}
    while True:
        v=next((v for v in K if sum(K.number_of_edges(v,w) for w in K[v] if side[w]==side[v])*2>K.degree(v)),None)
        if v is None:break
        side[v]^=1
    T={v for v in K if side[v]==0}; U=set(K)-T
    assert max(dict(K.subgraph(T).degree()).values(),default=0)<=1
    assert max(dict(K.subgraph(U).degree()).values(),default=0)<=1
    return T if len(T)>=len(U) else U


def check_private(K):
    n=len(K); nu=len(nx.max_weight_matching(nx.Graph(K),maxcardinality=True))
    d,A=barrier(K); assert d==n-2*nu
    T=set()
    for C in nx.connected_components(K.subgraph(set(K)-A)):T|=diss_set(K.subgraph(C))
    assert len(T)>=n-nu and max(dict(K.subgraph(T).degree()).values(),default=0)<=1
    g=K.subgraph(T).number_of_edges();L=n+nu;W=2*(n-len(T))+len(T)+g
    assert g>=W-L


def main():
    r=Random(20261203); ec=mc=pc=defc=0
    for G in nx.graph_atlas_g():
        if not len(G) or max(dict(G.degree()).values())>3 or any(nx.triangles(G).values()) or not nx.check_planarity(G)[0]:continue
        ec+=check_enhanced(G,subsets(list(G)))
        if nx.is_connected(G) and min(dict(G.degree()).values())>=2 and max(dict(G.degree()).values())==3:
            defc+=bool(check_mixed(G));mc+=1
        check_private(nx.MultiGraph(G));pc+=1
    for _ in range(400):
        n=r.randrange(1,24);G=nx.Graph();G.add_nodes_from(range(n));es=list(combinations(G,2));r.shuffle(es)
        for u,v in es:
            if G.degree(u)>=3 or G.degree(v)>=3 or set(G[u])&set(G[v]):continue
            G.add_edge(u,v)
            if not nx.check_planarity(G)[0]:G.remove_edge(u,v)
            if r.random()<0.05:break
        ec+=check_enhanced(G,[{v for v in G if r.random()<r.random()} for i in range(30)])
    for _ in range(300):
        n=r.randrange(6,19,2);G=nx.random_regular_graph(3,n,seed=r.randrange(1<<32))
        if not nx.is_connected(G) or not nx.check_planarity(G)[0]:continue
        # Destroy any triangle by subdividing all its edges, then further random edges.
        tri=[(u,v) for u,v in G.edges() if set(G[u])&set(G[v])]
        more=[(u,v) for u,v in G.edges() if (u,v) not in tri and r.random()<.35]
        for u,v in tri+more:
            G.remove_edge(u,v);w=len(G);G.add_edge(u,w);G.add_edge(w,v)
        assert not any(nx.triangles(G).values())
        defc+=bool(check_mixed(G));mc+=1
    for _ in range(100):
        n=r.randrange(2,11);K=nx.MultiGraph();K.add_nodes_from(range(n))
        for i in range(2*n):
            u,v=r.sample(list(K),2)
            if K.degree(u)<3 and K.degree(v)<3:K.add_edge(u,v)
        check_private(K);pc+=1
    # Explicit deficiency-positive planar multigraph: three odd triangle-free
    # 5-cycles joined to a central vertex via subdivided bridges.
    G=nx.Graph();G.add_node(0)
    for i in range(3):
        a=1+5*i;G.add_edges_from((a+j,a+(j+1)%5) for j in range(5));G.add_edge(0,a)
    assert check_mixed(G)>0;mc+=1;defc+=1
    print(f'PASS: {ec} strengthened independence checks, {mc} mixed overlap graphs ({defc} positive deficiency), {pc} private-row certificates')

if __name__=='__main__':main()
