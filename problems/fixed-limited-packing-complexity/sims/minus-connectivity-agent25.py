"""Checks high-connectivity diameter-three fixed-threshold reduction."""
import itertools,random
import networkx as nx
import importlib.util
from pathlib import Path
spec=importlib.util.spec_from_file_location('affine',Path(__file__).with_name('minus-affine-agent25.py'))
affine=importlib.util.module_from_spec(spec);spec.loader.exec_module(affine)
optimum,tau=affine.optimum,affine.tau

def thick_cover(sets,m,q):
    n=len(sets);h=n;H=nx.complete_graph(n+1);j=n+1+m
    for e in range(m):
        H.add_edge(h,n+1+e)
        H.add_edges_from((i,n+1+e) for i,s in enumerate(sets) if e in s)
    R=list(range(j,j+q));j+=q
    H.add_edges_from(itertools.combinations(R+[h],2))
    P=0
    for v,p in [(i,max(1,len(s))) for i,s in enumerate(sets)]+[(h,m)]:
        for _ in range(p):
            A=list(range(j,j+q));B=list(range(j+q,j+2*q));j+=2*q
            H.add_edges_from(itertools.combinations(A+B,2));H.add_edges_from((v,a) for a in A);P+=1
    return H,P+1-m

def connected_gadget(G,K,t):
    n=len(G);G=nx.convert_node_labels_to_integers(G);P=n-K
    assert P>=1 and min(dict(G.degree()).values())>=t-2
    c=n+t*(P+1);h=n
    H=nx.complete_graph(c);T=nx.Graph();T.add_nodes_from(range(c))
    T.add_edges_from((h,v) for v in range(n))
    for i in range(P+1):
        root=n+i*t
        if i:T.add_edge(h,root)
        T.add_edges_from((root,root+j) for j in range(1,t))
    for v in range(n):
        e=c+v;H.add_edges_from((e,x) for x in (h,v,*G[v]));T.add_edge(h,e)
    for i in range(P+1):
        r=c+n+i;root=n+i*t
        H.add_edges_from((r,x) for x in range(root,root+t));T.add_edge(root,r)
    assert nx.is_tree(T) and nx.is_chordal(H)
    for v in H:assert nx.is_connected(T.subgraph([v,*H[v]]))
    assert nx.diameter(H)==3 and nx.node_connectivity(H)==t
    return H

if __name__=='__main__':
    rng=random.Random(25599)
    checks=cover=0
    for G in nx.graph_atlas_g():
        n=len(G)
        if not 1<=n<=4:continue
        g=optimum(G)
        for t in range(1,min(4,min(dict(G.degree()).values())+2)+1):
            for K in {g-1,min(g,n-1),min(g+1,n-1)}:
                if K>=n:continue
                H=connected_gadget(G,K,t);a=optimum(H)
                assert (a<=1)==(g<=K),(n,g,t,K,a)
                checks+=1
    for t in (2,3,4,5):
        for _ in range(12):
            m=rng.randrange(1,4);n=rng.randrange(1,4)
            sets=[{e for e in range(m) if rng.random()<0.5} for i in range(n)]
            for e in range(m):
                if not any(e in s for s in sets):sets[rng.randrange(n)].add(e)
            q=t
            H,B=thick_cover(sets*q,m,q)
            assert min(dict(H.degree()).values())>=q
            assert optimum(H)==B+tau(sets,m)
            cover+=1
    print('high connectivity fixed-threshold checks',checks,'thick cover checks',cover)
