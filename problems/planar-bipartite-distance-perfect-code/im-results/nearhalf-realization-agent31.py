#!/usr/bin/env python3
"""Exact diagnostics for simultaneous near-half realization and homology covers.
Python 3 + NetworkX. The proof, not this finite test, establishes all parameters.
"""
from collections import Counter, defaultdict
from itertools import product
import networkx as nx


def mate(x,h):
    return h-x if x>=0 else -(h+1+x)


def tuples(h,k):
    Q=[(0,0,0)]+[tuple(r if j==i else -r for j in range(3))
                  for r in range(1,h+1) for i in range(3)]
    A=[tuple(zip(*rows)) for rows in product(Q,repeat=k)]
    B=[tuple(tuple(mate(x,h) for x in z) for z in t) for t in A]
    return A,B


def realize(A,B,counts,ports):
    """Use common-coordinate labels on both sides (B already mated).
    counts gives nonnegative row counts; ports gives lists of desired labels.
    Add equal copies of every type until distinct boundary vertices can be used.
    Returns multigraph edge pairs and the complete row list on each side.
    """
    t=max(map(len,ports),default=0)+1
    rows=[[row for row,c in zip(T,C) for _ in range(c+t)]
          for T,C in zip((A,B),counts)]
    stubs=[];boundary=[]
    for R,P in zip(rows,ports):
        pools=defaultdict(list)
        for i,row in enumerate(R):
            for j,z in enumerate(row):pools[z].append((i,j))
        used=set();bd=[]
        for z in P:
            i,j=next(p for p in pools[z] if p[0] not in used)
            pools[z].remove((i,j));used.add(i);bd.append((i,j,z))
        stubs.append(pools);boundary.append(bd)
    assert {z:len(v) for z,v in stubs[0].items()}=={z:len(v) for z,v in stubs[1].items()}
    edges=[(u,v,z) for z in stubs[0] for u,v in zip(stubs[0][z],stubs[1][z])]
    return rows,edges,boundary


def verify(rows,edges,boundary):
    used=[Counter(),Counter()]
    for a,b,z in edges:
        assert rows[0][a[0]][a[1]]==rows[1][b[0]][b[1]]==z
        used[0][a]+=1;used[1][b]+=1
    for s,bd in enumerate(boundary):
        assert len({i for i,j,z in bd})==len(bd)
        for i,j,z in bd:
            assert rows[s][i][j]==z;used[s][i,j]+=1
    for s in range(2):
        assert used[s]==Counter((i,j) for i in range(len(rows[s])) for j in range(3))


def graph_from_rows(rows,edges):
    G=nx.MultiGraph();G.add_nodes_from((s,i) for s in range(2) for i in range(len(rows[s])))
    G.add_edges_from(((0,a[0]),(1,b[0]),{'label':z}) for a,b,z in edges)
    return G


def connected_reservoir(A,B):
    R,E,P=realize(A,B,([0]*len(A),[0]*len(B)),([],[]));verify(R,E,P)
    G=graph_from_rows(R,E)
    while True:
        C=list(nx.connected_components(G))
        if len(C)==1:break
        first={};pair=None
        for i,U in enumerate(C):
            for u,v,key,d in G.subgraph(U).edges(keys=True,data=True):
                z=d['label']
                if z in first and first[z][0]!=i:
                    pair=(first[z][1],(u,v,key),z);break
                first[z]=(i,(u,v,key))
            if pair:break
        assert pair is not None
        (u,v,key),(x,y,key2),z=pair
        if u[0]:u,v=v,u
        if x[0]:x,y=y,x
        G.remove_edge(u,v,key);G.remove_edge(x,y,key2)
        G.add_edge(u,y,label=z);G.add_edge(x,v,label=z)
        assert nx.number_connected_components(G)==len(C)-1
    for u in G:
        s,i=u;assert Counter(d['label'] for _,_,d in G.edges(u,data=True))==Counter(R[s][i])
    return G


def homology_cover(G):
    """Each edge ID matters, including parallel edges."""
    assert nx.is_connected(G)
    edges=list(G.edges(keys=True));tree=nx.minimum_spanning_tree(G)
    T={frozenset((u,v)) for u,v,key in tree.edges(keys=True)}
    # Select the actual tree edge key, not all parallel copies.
    Tk={ (frozenset((u,v)),key) for u,v,key in tree.edges(keys=True)}
    assert len(T)==len(Tk)==len(G)-1
    rank=0;vol=[]
    for u,v,key in edges:
        if (frozenset((u,v)),key) in Tk:vol.append((u,v,0))
        else:vol.append((u,v,1<<rank));rank+=1
    H=nx.Graph();N=1<<rank
    H.add_nodes_from((v,a) for v in G for a in range(N))
    for u,v,b in vol:
        for a in range(N):
            x,y=(u,a),(v,a^b)
            assert not H.has_edge(x,y)
            H.add_edge(x,y)
    return H


def girth(G):
    if G.is_multigraph() and any(G.number_of_edges(u,v)>1 for u,v in G.edges()):return 2
    best=len(G)+1
    for root in G:
        ds={root:0};parent={root:None};Q=[root]
        for u in Q:
            for v in G[u]:
                if v not in ds:ds[v]=ds[u]+1;parent[v]=u;Q.append(v)
                elif parent[u]!=v and parent[v]!=u:best=min(best,ds[u]+ds[v]+1)
    return best


def matrices(n):
    rows=[r for r in product(range(4),repeat=n) if sum(r)==3]
    for M in product(rows,repeat=n):
        if all(sum(r[j] for r in M)==3 for j in range(n)):yield M


def run():
    nr=nb=nc=0
    for h,k in [(1,1),(1,2),(2,1),(2,2),(2,3),(3,2)]:
        A,B=tuples(h,k);G=connected_reservoir(A,B);nr+=1
        assert set(d['label'] for _,_,d in G.edges(data=True))==set(product(range(-h,h+1),repeat=k))
        for a,b in [(0,0),(len(A)-1,0),(0,len(B)-1),(len(A)//2,len(B)//2)]:
            ca=[0]*len(A);cb=[0]*len(B);ca[a]+=1;cb[b]+=1
            D=Counter(A[a]);D.subtract(B[b]);P=(list(D.elements()),list((-D).elements()))
            R,E,bd=realize(A,B,(ca,cb),P);verify(R,E,bd);nb+=1
    for n in range(1,4):
        for M in matrices(n):
            G=nx.MultiGraph();G.add_nodes_from((s,i) for s in range(2) for i in range(n))
            for i,j in product(range(n),repeat=2):
                for _ in range(M[i][j]):G.add_edge((0,i),(1,j))
            if not nx.is_connected(G):continue
            H=homology_cover(G);assert nx.is_connected(H) and nx.is_bipartite(H)
            assert all(d==3 for _,d in H.degree())
            assert nx.edge_connectivity(H)==3 and girth(H)>girth(G);nc+=1
    print('PASS reservoirs',nr,'signed boundaries',nb,'homology covers',nc)

if __name__=='__main__':run()
