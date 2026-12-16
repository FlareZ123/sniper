#!/usr/bin/env python3
"""Construct exact YES certificates for the planar 3-PARTITION reduction.
No claim of solving NO cases by finite testing; the soundness proof is analytic.
Requires networkx for an optional planarity and face-dual roundtrip check.
"""
from collections import Counter
from math import comb
import networkx as nx


def params(m, B):
    assert m >= 7 and m % 4 == 3 and B >= 3
    M=2*m; r=(m-1)//2; t=M*B-r; s=(t-1)//2; k=t+m
    assert t%2==1 and t>=3
    assert 2*(s+m)>k-1
    assert t*(s+m)==comb(t,2)+t*m
    assert k+t*s+m*M*B==comb(k+1,2)
    return M,r,t,s,k


def pad(triples, B):
    m=len(triples)
    padded=[tuple(9*a for a in tr) for tr in triples]
    while len(padded)<7 or len(padded)%4!=3:
        padded.append((3*B-2,3*B+1,3*B+1))
    return padded,9*B


def build_witness(triples, B):
    m=len(triples); M,r,t,s,k=params(m,B)
    assert all(len(tr)==3 and sum(tr)==B and all(B<4*a and 2*a<B for a in tr) for tr in triples)
    G=nx.Graph(); G.add_node(0); c={0:0}; types={0:'hub'}
    def add(color,typ,neighbors):
        x=len(c); c[x]=color; types[x]=typ
        G.add_node(x); G.add_edges_from((x,v) for v in neighbors)
        return x
    def out(a, start, n):
        return [start+(a-start+i)%n for i in range(1,(n+1)//2)]
    D=list(range(1,t+1)); F=list(range(t+1,k+1))
    for a in range(1,k+1): add(a,'leaf',[0])
    for a in D:
        v=add(a,'dummy',[0]); o=out(a,1,t)
        for b in o: add(b,'leaf',[v])
        for b in o+F: add(b,'witness',[0,v])
    for a,tr in zip(F,triples):
        o=out(a,t+1,m); pool=D+o; offset=0
        for i,ai in enumerate(tr):
            v=add(a,'item',[0]); add(o[i],'witness',[0,v])
            for b in pool[offset:offset+M*ai]: add(b,'leaf',[v])
            offset+=M*ai
        assert offset==len(pool)
    return G,c,types,k


def verify(G,c,types,k):
    assert set(c.values())==set(range(k+1))
    assert all(c[x]!=c[y] for x,y in G.edges)
    seen={}; counts=Counter()
    for v in G:
        N=frozenset([v,*G[v]]); sig=frozenset(c[x] for x in N)
        assert sig not in seen or seen[sig]==N, (v,types[v],sig)
        seen[sig]=N; counts[types[v]]+=1
    assert counts['leaf']==comb(k+1,2)
    assert len(seen)==len(G)
    return counts


def dual_roundtrip(G):
    """Produce explicit simple plane graph by subdividing each edge of plane dual.
    Verify face adjacency by networkx planar embedding face traces.
    """
    ok, emb=nx.check_planarity(G); assert ok
    # Build labels for each directed edge's right-side face.
    def trace(E):
        side={}; face=0; visited=set()
        for u,v in E.edges:
            if (u,v) in visited: continue
            seq=E.traverse_face(u,v,visited)
            for a,b in zip(seq,seq[1:]+seq[:1]): side[a,b]=face
            face+=1
        return side,face
    side, nf=trace(emb)
    # Subdivided dual as an abstract simple graph; its rotation below is inherited
    # from the face-tracing order on the original H.
    P=nx.Graph(); P.add_nodes_from(range(nf)); darts={}; nxt=nf
    for u,v in G.edges:
        a,b=side[u,v],side[v,u]
        if a!=b:
            P.add_edges_from([(a,nxt),(nxt,b)])
            darts[u,v]=nxt;darts[v,u]=nxt;nxt+=1
        else:
            P.add_edges_from([(a,nxt),(nxt,nxt+1),(nxt+1,a)])
            darts[u,v]=nxt;darts[v,u]=nxt+1;nxt+=2
    # Each original face has clockwise rotation around its dual vertex given by
    # its boundary traversal. Internal degree-two vertices have unique order.
    order={x:[] for x in P}; vis=set()
    for u,v in emb.edges:
        if (u,v) in vis: continue
        seq=emb.traverse_face(u,v,vis)
        a=side[u,v]; order[a]=[darts[x,y] for x,y in zip(seq,seq[1:]+seq[:1])]
    for x in range(nf,nxt): order[x]=list(P[x])
    Q=nx.PlanarEmbedding();Q.set_data(order);Q.check_structure()
    sides,nfaces=trace(Q); R=nx.Graph();R.add_nodes_from(range(nfaces))
    R.add_edges_from((sides[u,v],sides[v,u]) for u,v in P.edges if sides[u,v]!=sides[v,u])
    assert len(R)==len(G) and R.number_of_edges()==G.number_of_edges()
    # Recover and verify the exact dual-of-dual vertex correspondence.
    images=[]
    for reverse in (False,True):
        M={}
        for u in G:
            fs={sides[(darts[u,v],side[u,v]) if reverse else (side[u,v],darts[u,v])] for v in G[u]}
            if len(fs)!=1: break
            M[u]=next(iter(fs))
        if len(M)==len(G) and len(set(M.values()))==len(G):
            if {frozenset((M[u],M[v])) for u,v in G.edges}=={frozenset(e) for e in R.edges}: images.append(M)
    assert images
    return len(P),P.number_of_edges(),nfaces


if __name__=='__main__':
    tested=0
    for m in range(7,40,4):
        for B in range(3,60): params(m,B);tested+=1
    print('parameter identities:',tested)
    for triples,B in [([(1,1,1)]*7,3), ([(4,5,6)]*7,15), ([(3,3,4)]*11,10), ([(1,1,1)],3)]:
        if len(triples)<7 or len(triples)%4!=3: triples,B=pad(triples,B)
        G,c,types,k=build_witness(triples,B)
        print('YES certificate:',len(triples),B,k+1,len(G),G.number_of_edges(),dict(verify(G,c,types,k)))
        if k<50: print('plane-dual roundtrip:',dual_roundtrip(G))
