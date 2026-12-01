#!/usr/bin/env python3
"""Check increasing edge/vertex criticality classifications."""
from random import Random
import networkx as nx

def rel(g):
    return nx.convert_node_labels_to_integers(g, ordering='sorted')

def brute(g):
    g=rel(g)
    a=[sum(1<<j for j in g[i]) for i in range(len(g))]
    full=(1<<len(g))-1
    best=len(g)
    for X in range(full+1):
        if X.bit_count()>=best: continue
        reached=X
        Y=X
        while Y:
            bit=Y&-Y;Y^=bit;v=bit.bit_length()-1
            if (a[v]&~X).bit_count()==1:break
            reached|=a[v]
        else:
            if reached==full:best=X.bit_count()
    return best

def c(g):
    return sum(brute(g.subgraph(C)) for C in nx.connected_components(g))

def edge_side(g,A):
    B=set(g)-A
    if any(g.degree(v)<2 for v in A):return False
    if any(g.degree(u)>2 and g.degree(v)>1 for u in A for v in g[u]):return False
    if any(g.degree(u)>2 for u in A):return len(A)==1
    H=nx.MultiGraph();H.add_nodes_from(B)
    for u in A:
        v,w=g[u]
        H.add_edge(v,w)
    if len(B)==2 and len(A) in (1,2):return True # P3 or C4
    core={v for v in B if H.degree(v)>=2}
    for v in core:
        t=sum(H.degree(w)==1 for w in H[v])
        if t < H.degree(v)-t+1:return False
    return bool(core)

def edge_critical(g):
    for C in nx.connected_components(g):
        h=g.subgraph(C)
        if len(h)==1:continue
        if not nx.is_bipartite(h):return False
        A,B=map(set,nx.bipartite.sets(h))
        if not (edge_side(h,A) or edge_side(h,B)):return False
    return True

def vertex_critical(g):
    for C in nx.connected_components(g):
        h=g.subgraph(C)
        n=len(h)
        if n==3 and h.number_of_edges() in (2,3):continue
        if n==5 and all(h.degree(v)==2 for v in h):continue
        core={v for v in h if h.degree(v)>=2}
        if not core:return False
        if any(sum(h.degree(w)==1 for w in h[v])!=2 for v in core):return False
        if len(h)!=3*len(core):return False
    return True

def actual(g):
    base=c(g)
    e=True
    for u,v in g.edges():
        h=g.copy();h.remove_edge(u,v)
        if c(h)<=base:e=False;break
    v=all(c(g.subgraph(set(g)-{u}))>base for u in g)
    return e,v

def corona_subdivision(H,counts):
    h=nx.MultiGraph(H)
    for v,t in enumerate(counts):
        for i in range(t):h.add_edge(v,len(h))
    g=nx.empty_graph(len(h))
    for v,w in h.edges():
        z=len(g);g.add_edges_from([(v,z),(w,z)])
    return g

def double_leaf(H,triangle=None):
    g=nx.Graph(H)
    n=len(g)
    for v in range(n):
        p,q=len(g),len(g)+1
        g.add_edges_from([(v,p),(v,q)])
        if triangle==v:g.add_edge(p,q)
    return g

def check(g):
    e,v=actual(g)
    assert (e,v)==(edge_critical(g),vertex_critical(g)),(list(g.edges()),e,v,edge_critical(g),vertex_critical(g))

def main():
    count=0
    for g in nx.graph_atlas_g():check(g);count+=1
    print('Atlas exact classifications:',count,flush=True)
    rng=Random(170923)
    count=0
    for n in range(8,12):
        for g in nx.nonisomorphic_trees(n):check(g);count+=1
        for _ in range(50):
            g=nx.gnp_random_graph(n,rng.random(),seed=rng.randrange(1<<32));check(g);count+=1
    print('Trees and seeded random graphs:',count,flush=True)
    count=0
    for H in [nx.path_graph(1),nx.path_graph(2),nx.path_graph(3),nx.cycle_graph(3),nx.MultiGraph([(0,1),(0,1)]),nx.MultiGraph([(0,1),(0,1),(1,2)])]:
        for d in (-1,0,1):
            counts=[max(1,H.degree(v)+1+d) for v in H]
            g=corona_subdivision(H,counts)
            if len(g)<=20:check(g);count+=1
        if isinstance(H,nx.Graph) and not H.is_multigraph():
            for k in [None,0]:check(double_leaf(H,k));count+=1
    print('Constructed near-boundary and exact families:',count,flush=True)
if __name__=='__main__':main()
