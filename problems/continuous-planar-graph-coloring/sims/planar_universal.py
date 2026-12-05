#!/usr/bin/env python3
"""Construct three-colour continuous half-radius covers of simple planar graphs.
The algorithm follows the four-matroid proof. Exact validation is independent
of the partition and uses shortest paths and interval unions (cover_smt.py).
Requires Python 3 and networkx; no SMT solver is called.
"""
from collections import deque
from itertools import product
import random,time
import networkx as nx
from partition_check import rank
from cover_smt import validate,stacked,flip


def forest_marks(G):
    n=len(G); H=G.copy(); order=[]
    while H:
        v=min(H,key=lambda v:(H.degree(v),v))
        assert H.degree(v)<=5
        order.append(v);H.remove_node(v)
    mark={}
    for v in reversed(order):
        p=min(range(3),key=lambda p:sum(mark.get(w)==p for w in G[v]))
        assert sum(mark.get(w)==p for w in G[v])<=1
        mark[v]=p
    # A cyclic global palette shift of one cross component turns every
    # inter-component edge into a cross edge, without creating any mono edge.
    while True:
        X=nx.Graph();X.add_nodes_from(G);X.add_edges_from((u,v) for u,v in G.edges() if mark[u]!=mark[v])
        cc=list(nx.connected_components(X))
        if len(cc)==1:break
        for v in cc[0]:mark[v]=(mark[v]+1)%3
    assert all(not G.subgraph([v for v in G if mark[v]==i]) or nx.is_forest(G.subgraph([v for v in G if mark[v]==i])) for i in range(3))
    return mark


def split_matroids(G,mark):
    n=len(G);E={tuple(sorted(e)) for e in G.edges()};S=[set() for _ in range(4)]
    def allowed(j,e):
        a,b=(mark[v] for v in e)
        return a!=b if j==3 else j!=a and j!=b
    def independent(j,F):
        return all(allowed(j,e) for e in F) and rank(n,F,j==3)==len(F)
    for e in sorted(E):
        pred={e:None};Q=deque([e]);end=None
        # Shortest augmenting path in the matroid-partition exchange graph.
        while Q and end is None:
            x=Q.popleft()
            for j in range(4):
                if x in S[j] or not allowed(j,x):continue
                if independent(j,S[j]|{x}):end=(x,j);break
                for y in S[j]:
                    if y not in pred and independent(j,S[j]-{y}|{x}):
                        pred[y]=(x,j);Q.append(y)
        assert end is not None,('rank obstruction',G.edges(),mark,e,S)
        x,j=end;S[j].add(x)
        while pred[x] is not None:
            y,j=pred[x];S[j].remove(x);S[j].add(y);x=y
        assert sum(map(len,S))==len(set.union(*S)) and all(independent(j,F) for j,F in enumerate(S))
    # Saturate the bicircular rank by transferring eligible cross edges.
    for j in range(3):
        for e in sorted(S[j]):
            if independent(3,S[3]|{e}):S[3].add(e);S[j].remove(e)
    assert set.union(*S)==E and sum(map(len,S))==len(E)
    assert len(S[3])==rank(n,[e for e in E if allowed(3,e)],True)
    return S


def cover_from_partition(G,mark,S,R):
    n=len(G); H=nx.Graph();H.add_nodes_from(G);H.add_edges_from(S[3]); root_balls=[]
    F=[nx.Graph() for _ in range(3)]
    for j in range(3):F[j].add_nodes_from(G);F[j].add_edges_from(S[j])
    for C in nx.connected_components(H):
        K=H.subgraph(C);cycles=nx.cycle_basis(K)
        if not cycles:
            r=min(C);root_balls.append((mark[r],r,r,0));arcs=[(v,u) for u,v in nx.bfs_edges(K,r)]
        else:
            assert len(cycles)==1;cy=cycles[0];arcs=list(zip(cy,cy[1:]+cy[:1]));seen=set(cy);Q=deque(cy)
            while Q:
                u=Q.popleft()
                for v in K[u]:
                    if v not in seen:seen.add(v);Q.append(v);arcs.append((v,u))
        for u,v in arcs:F[mark[u]].add_edge(u,v)
    assert len(root_balls)<=1
    balls=root_balls[:]
    for j in range(3):
        assert nx.is_forest(F[j])
        for C in nx.connected_components(F[j]):
            if len(C)==1:continue
            K=F[j].subgraph(C);r=min(v for v in C if mark[v]!=j)
            D=dict(nx.single_source_shortest_path_length(K,r))
            for u,v in nx.bfs_edges(K,r):
                if mark[v]==j:assert F[j].degree(v)==1;t=1
                else:t=n+1-D[v]
                balls.append((j,v,u,t))
    assert len(balls)==len(G.edges())+len(root_balls)
    return balls


def construct(G):
    G=nx.convert_node_labels_to_integers(G,ordering='sorted');n=len(G);R=2*(n+1);out=[]
    for C in nx.connected_components(G):
        orig=sorted(C);H=nx.relabel_nodes(G.subgraph(C),{v:i for i,v in enumerate(orig)},copy=True)
        M=forest_marks(H);S=split_matroids(H,M);balls=cover_from_partition(H,M,S,R)
        out.extend((i,orig[u],orig[v],t) for i,u,v,t in balls)
    ok,why=validate(G,out,R);assert ok,why
    return out,R


def rank_check_all_atlas():
    checks=0
    for G in nx.graph_atlas_g():
        n=len(G); E=list(G.edges())
        if n<2 or not nx.is_connected(G) or not nx.check_planarity(G)[0]:continue
        for tail in product(range(3),repeat=n-1):
            M=(0,)+tail
            # Forest condition, without constructing graph objects.
            if any(rank(n,[(u,v) for u,v in E if M[u]==M[v]==i])!=sum(M[u]==M[v]==i for u,v in E) for i in range(3)):continue
            X=[(u,v) for u,v in E if M[u]!=M[v]]
            core=[[(u,v) for u,v in E if M[u]!=i and M[v]!=i] for i in range(3)]
            assert len(E)<=rank(n,X,True)+sum(rank(n,F) for F in core)
            checks+=1
    return checks

if __name__=='__main__':
    s=time.monotonic();n=0;ec=0;bc=0
    for G in nx.graph_atlas_g():
        if not nx.check_planarity(G)[0]:continue
        bs,R=construct(G);n+=1;ec+=len(G.edges());bc+=len(bs)
    print('all planar atlas graphs',n,'edges',ec,'balls',bc,'exact interval and separation validation PASS',flush=True)
    print('forest-mark rank cases',rank_check_all_atlas(),'PASS',flush=True)
    for G in [nx.octahedral_graph(),nx.icosahedral_graph(),flip(stacked(20),42),flip(stacked(30),41),flip(stacked(60),38,200)]:
        balls,R=construct(G);print('constructed',len(G),len(G.edges()),len(balls),'balls, radius',R,flush=True)
    print('seconds',round(time.monotonic()-s,2),flush=True)
