#!/usr/bin/env python3
"""Finite cap construction, explicit graph retractions, and path decompositions.
Uses binary_complex and incidence conventions from deformed_cubic63.py.
"""
from collections import defaultdict, deque, Counter
from itertools import combinations
import math, random
import networkx as nx
from deformed_cubic63 import binary_complex, incidence, split_subcubic, odd_subdivide


def matmul(A,B,M):
    a,b,c,d=A;e,f,g,h=B
    return ((a*e+b*g)%M,(a*f+b*h)%M,(c*e+d*g)%M,(c*f+d*h)%M)


def cayley_cap_graph(M):
    """Bipartite Cayley graph for {1,A,B} mod M, on generated subgroup."""
    I=(1,0,0,1);A=(1,2%M,0,1);B=(1,0,2%M,1)
    assert len({I,A,B})==3
    gens=[A,B];seen={I};q=deque([I])
    while q:
        x=q.popleft()
        for g in gens:
            y=matmul(x,g,M)
            if y not in seen:seen.add(y);q.append(y)
    K=nx.Graph()
    for x in seen:
        for g in [I,A,B]:K.add_edge((0,x),(1,matmul(x,g,M)))
    K=nx.convert_node_labels_to_integers(K)
    assert nx.is_connected(K) and nx.is_bipartite(K) and set(dict(K.degree()).values())=={3}
    return K


def regularize(H,K):
    """Three-copy regularization with one K-v cap for each deficient slot."""
    assert nx.is_connected(H) and len(H)>1 and nx.is_bipartite(H)
    assert max(dict(H.degree()).values())<=3
    assert nx.is_connected(K) and nx.is_bipartite(K) and set(dict(K.degree()).values())=={3}
    root=next(iter(K));ports=list(K[root]);color=nx.bipartite.color(K)
    G=nx.Graph();ret={}
    for i in range(3):
        for v in H:G.add_node((i,v));ret[i,v]=v
        for u,v in H.edges():G.add_edge((i,u),(i,v))
    deficit=sum(3-d for v,d in H.degree())
    if not deficit:
        return H.copy(),{v:v for v in H}
    for v in H:
        w=next(iter(H[v]))
        for j in range(3-H.degree(v)):
            for x in K:
                if x==root:continue
                a=('cap',v,j,x);G.add_node(a);ret[a]=v if color[x]==color[root] else w
            for x,y in K.edges():
                if x!=root and y!=root:G.add_edge(('cap',v,j,x),('cap',v,j,y))
            for i,x in enumerate(ports):G.add_edge((i,v),('cap',v,j,x))
    assert len(G)==3*len(H)+deficit*(len(K)-1)
    assert nx.is_connected(G) and nx.is_bipartite(G) and set(dict(G.degree()).values())=={3}
    assert all(H.has_edge(ret[u],ret[v]) for u,v in G.edges())
    assert all(ret[0,v]==v for v in H)
    assert all(G.has_edge((0,u),(0,v)) for u,v in H.edges())
    return G,ret


def ordered_binary_facets(numbers):
    """Same complex as binary_complex, but interleave the relator strips
    by generator index. Return facets in bounded-frontier order.
    """
    nxt=1;faces=[]
    for N in numbers:
        k=N.bit_length()-1;bits=[i for i in range(k+1) if N>>i&1]
        loops=[]
        for _ in range(k+1):
            loops.append([0,nxt,nxt+1]);nxt+=2
        words=[[(i,1),(i-1,-1),(i-1,-1)] for i in range(1,k+1)]
        words.append([(i,1) for i in bits])
        rels=[]
        for word in words:
            path=[]
            for i,sgn in word:
                a,b,c=loops[i];path.extend((a,b,c) if sgn==1 else (a,c,b))
            dom=list(range(nxt,nxt+len(path)));nxt+=len(path);apex=nxt;nxt+=1
            row=[]
            for i,u in enumerate(dom):
                j=(i+1)%len(dom);v=dom[j];a,b=path[i],path[j]
                row.extend(((u,v,b),(u,a,b),(apex,u,v)))
            rels.append(row)
        z=0
        for i in range(k+1):
            if i>0:faces.extend(rels[i-1])
            if i in bits:
                faces.extend(rels[-1][9*z:9*z+9]);z+=1
        assert z==len(bits)
    return nxt,faces


def incidence_decomposition(n,faces):
    """Facet-sweep path decomposition: keep each original vertex from
    its first to its last facet; include one facet vertex in its own bag.
    """
    first={};last={}
    for i,f in enumerate(faces):
        for v in f:first.setdefault(v,i);last[v]=i
    assert len(first)==n
    starts=defaultdict(list);ends=defaultdict(list)
    for v in range(n):starts[first[v]].append(v);ends[last[v]].append(v)
    live=set();bags=[]
    for i in range(len(faces)):
        live.update(starts[i]);bags.append(live|{n+i});live.difference_update(ends[i])
    return bags


def check_decomposition(H,bags):
    first={};last={};count=Counter();edges=set()
    for i,B in enumerate(bags):
        for v in B:
            assert v in H;first.setdefault(v,i);last[v]=i;count[v]+=1
        for v,w in combinations(B,2):
            if H.has_edge(v,w):edges.add(frozenset((v,w)))
    assert set(first)==set(H)
    assert all(count[v]==last[v]-first[v]+1 for v in H)
    assert edges=={frozenset(e) for e in H.edges()}
    return max(map(len,bags),default=0)-1


def port_decomposition(H,bags):
    """Assign edge events in bag order and choose each vertex's port order
    by those events. At an event, connect the active clone to its successor
    via a new middle vertex, then drop both old clone and middle.
    """
    assert all(d>0 for _,d in H.degree())
    remaining={frozenset(e) for e in H.edges()};events=[]
    for B in bags:
        here=[]
        for u,v in combinations(B,2):
            e=frozenset((u,v))
            if e in remaining:
                remaining.remove(e);here.append(tuple(sorted((u,v))))
        events.extend(sorted(here))
    assert not remaining
    pending=Counter(v for e in events for v in e)
    G=nx.Graph();live={};out=[];idx=0
    for u,v in events:
        for w in (u,v):
            if w not in live:live[w]=idx;G.add_node(idx);idx+=1
        G.add_edge(live[u],live[v]);out.append(set(live.values()))
        for w in (u,v):
            pending[w]-=1
            if not pending[w]:del live[w]
            else:
                old=live[w];z=idx;new=idx+1;idx+=2
                G.add_edges_from(((old,z),(z,new)))
                out.append(set(live.values())|{z,new});live[w]=new
                out.append(set(live.values()))
    assert not live
    return G,out


def subdivide_decomposition(H,bags,h):
    """Insert the two-current-vertices path sweep at a containing bag."""
    G=nx.Graph();G.add_nodes_from(H);idx=max(H)+1
    remaining={frozenset(e) for e in H.edges()};out=[]
    for B in bags:
        out.append(B.copy())
        for u in sorted(B):
            for v in sorted(H[u]):
                e=frozenset((u,v))
                if v not in B or e not in remaining:continue
                remaining.remove(e);p=[u]+list(range(idx,idx+2*h))+[v];idx+=2*h
                G.add_edges_from(zip(p,p[1:]))
                for a,b in zip(p,p[1:]):out.append(B|{a,b})
                out.append(B.copy())
    assert not remaining
    return G,out


def main():
    counts=Counter();maxpw=0
    for orders in [(2,),(3,),(4,),(5,),(7,),(11,),(25,),(64,),(127,),(257,),
                   (2**16-1,),(2**32-5,),(2**64-59,),(2,4,8),(3,9,27),(2,3,5),(12,18)]:
        n,faces=ordered_binary_facets(orders);n0,faces0=binary_complex(orders)
        assert n==n0 and {tuple(sorted(f)) for f in faces}=={tuple(sorted(f)) for f in faces0}
        H=incidence(n,faces);bags=incidence_decomposition(n,faces);w=check_decomposition(H,bags)
        assert w<=12;maxpw=max(maxpw,w);counts['binary_pathwidth']+=1
        for q in ((0,1,3) if len(H)<=800 else ()):
            A=H.copy();N=len(A);anchors=set(range(N,N+q));A.add_nodes_from(anchors)
            for a in anchors:A.add_edges_from((a,v) for v in range(n))
            B=[b|anchors for b in bags];assert check_decomposition(A,B)<=w+q
            S,C=port_decomposition(A,B);sw=check_decomposition(S,C)
            assert sw<=w+q+2;assert max(dict(S.degree()).values())<=3 and nx.is_bipartite(S)
            assert len(S)==4*A.number_of_edges()-len(A) and S.number_of_edges()==5*A.number_of_edges()-2*len(A)
            counts['port_pathwidth']+=1
            G,D=subdivide_decomposition(S,C,2);gw=check_decomposition(G,D)
            assert gw<=sw+2 and nx.is_bipartite(G) and max(dict(G.degree()).values())<=3
            counts['subdivision_pathwidth']+=1
        print('binary',orders,'incidence width',w,'PASS',flush=True)
    for M in (3,4,5,7):
        K=cayley_cap_graph(M);g=nx.girth(K)
        print('cap',M,'n',len(K),'girth',g,flush=True)
        for H in (nx.path_graph(2),nx.path_graph(4),nx.cycle_graph(4),nx.cycle_graph(6),nx.complete_bipartite_graph(2,3),nx.cubical_graph()):
            S=odd_subdivide(H,max(0,(g-1)//4))
            G,r=regularize(S,K)
            assert nx.girth(G)>=min(nx.girth(S),g)
            counts['regular_retract']+=1
    K=cayley_cap_graph(4)
    assert nx.node_connectivity(K)==3
    for H in (nx.path_graph(2),nx.path_graph(4),nx.cycle_graph(4),nx.cycle_graph(6),nx.complete_bipartite_graph(2,3),nx.cubical_graph()):
        G,r=regularize(odd_subdivide(H,1),K)
        assert nx.node_connectivity(G)==3
        counts['three_connected']+=1
    print('PASS',dict(counts),'max incidence width',maxpw,flush=True)
if __name__=='__main__':main()
