#!/usr/bin/env python3
"""Finite diagnostics for Hamiltonian cyclic-4 high-girth lifts and hosts.
The analytic count transfer is proved in the accompanying manuscript, not by these tests.
Requires networkx >=3.4 and the adjacent check_paired_universal99.py.
"""
from itertools import combinations
from random import Random
import networkx as nx
from check_paired_universal99 import cube, cut_signature_check, verify_paths, copy_into, add_path_edges, make_core, chain


def edges_of_cycle(c):
    return list(zip(c,c[1:]+c[:1]))


def lift(G,cycles,g,p,seed):
    rng=Random(seed)
    constraints=list(cycles)+[c for c in nx.simple_cycles(G,length_bound=g-1) if len(c)>=3]
    es=[tuple(sorted(e)) for e in G.edges()]
    for _ in range(100000):
        vv={e:rng.randrange(p) for e in es}
        def v(a,b):return vv[(a,b)] if a<b else -vv[(b,a)]
        if all(sum(v(a,b) for a,b in edges_of_cycle(c))%p for c in constraints):break
    else:raise AssertionError('no voltage choice')
    J=nx.Graph();J.add_nodes_from(range(len(G)*p))
    for a,b in es:
        for i in range(p):J.add_edge(a*p+i,b*p+(i+v(a,b))%p)
    lifts=[]
    for c in cycles:
        i=0;walk=[]
        for _ in range(p):
            for a,b in edges_of_cycle(c):
                walk.append(a*p+i);i=(i+v(a,b))%p
        assert i==0 and len(set(walk))==len(c)*p
        assert all(J.has_edge(a,b) for a,b in edges_of_cycle(walk));lifts.append(walk)
    assert nx.girth(J)>=g and nx.is_bipartite(J) and nx.is_connected(J)
    assert all(d==3 for _,d in J.degree())
    assert cut_signature_check(J)==len(J)
    return J,lifts,v


def remove_edges_paths(c,marks):
    F=nx.Graph(edges_of_cycle(c));F.remove_edges_from(marks)
    out=[]
    for comp in nx.connected_components(F):
        K=F.subgraph(comp);ends=[a for a,d in K.degree() if d==1]
        assert len(ends)==2
        out.append(nx.shortest_path(K,*ends))
    return out


def cap_from_cube(g,p,pattern=0,seed=99):
    G=cube();H=[0,1,3,2,6,7,5,4];m1=(0,1)
    # The second edge direction is its orientation on H.  Either parity
    # gives the required rail turnback pairing p1-p4,p2-p3.
    candidates=[e for j,e in enumerate(edges_of_cycle(H)) if j in range(2,7) and j%2==pattern]
    for m2 in candidates:
        K=G.copy();K.remove_edges_from([m1,m2])
        paths=[q for q in nx.all_simple_paths(K,*m1) if len(q)==8]
        if paths:break
    else:raise AssertionError('missing e1-only cycle')
    Honly=paths[0]
    A=[0,4,5,1];B=[2,6,7,3]
    # For D's turnback use this exact opposite-edge pair.
    if pattern==0:assert m2==(3,2)
    J,(JH,Jonly,JA,JB),v=lift(G,[H,Honly,A,B],g+2,p,seed)
    a,b=m1[0]*p,m1[1]*p+v(*m1)%p
    best=None
    for s in range(p):
        c,d=m2[0]*p+s,m2[1]*p+(s+v(*m2))%p
        C=J.copy();C.remove_edges_from([(a,b),(c,d)])
        ports=(a,b,c,d)
        dist=min(nx.shortest_path_length(C,x,y) for x,y in combinations(ports,2))
        if best is None or dist>best[0]:best=(dist,C,ports)
    dist,C,(a,b,c,d)=best
    assert dist>=g,(g,p,pattern,dist)
    assert nx.is_connected(C) and not list(nx.bridges(C))
    assert nx.girth(C)>=g
    straight=remove_edges_paths(JH,[(a,b),(c,d)])
    verify_paths(C,straight,(a,b),(d,c),'straight')
    top=remove_edges_paths(Jonly,[(a,b)])
    assert len(top)==1 and set(top[0])==set(C) and {top[0][0],top[0][-1]}=={a,b}
    assert all(C.has_edge(x,y) for x,y in zip(top[0],top[0][1:]))
    turn=None
    if pattern==0:
        turn=remove_edges_paths(JA,[(a,b)])+remove_edges_paths(JB,[(c,d)])
        verify_paths(C,turn,(a,b),(d,c),'turn')
    return J,JH,(C,(a,b),(d,c),straight,turn,top),dist


def assert_host(G,H,g):
    assert nx.is_bipartite(G) and nx.is_connected(G)
    assert nx.girth(G)>=g and all(d==3 for _,d in G.degree())
    assert set(H)==set(G) and nx.is_connected(H) and all(d==2 for _,d in H.degree())
    assert all(G.has_edge(a,b) for a,b in H.edges())
    assert cut_signature_check(G)==len(G)


def ring_test(base,Hbase,cap,g,r,k):
    G=nx.Graph();H=nx.Graph();ports=[]
    # Both original oriented edges have even positions; reverse the
    # second rail, so the two marked horizontal edges are traversed
    # oppositely relative to their rail orientations.
    edges=[(Hbase[0],Hbase[1]),(Hbase[3],Hbase[2])]
    for _ in range(r):ports.append(make_core(G,base,edges,k,cap,Hbase,H))
    for i in range(r):chain(G,[cap]*3,ports[i][0],ports[(i+1)%r][1],'turn' if i==0 else 'straight',H)
    assert_host(G,H,g)
    return len(G)


def face_host(cap0,cap1,g,L):
    # Two-vertex triple-edge plane multigraph. Faces are the three digons.
    # Keep only edges 0,1 in its spanning 2-factor.  One switch per face.
    G=nx.Graph();H=nx.Graph();G.add_nodes_from([0,1]);used={0,1}
    faces=[(0,1),(1,2),(2,0)]
    face_records=[[] for _ in faces];switched=set()
    for e in range(3):
        fids=[i for i,f in enumerate(faces) if e in f];prev=0
        for f in fids*2:
            forward=faces[f][0]==e
            rec=[]
            for j in range(L):
                ml,mr,al,ar=range(len(G),len(G)+4);G.add_nodes_from((ml,mr,al,ar))
                G.add_edges_from([(prev,ml),(ml,mr),(al,ar)])
                if e in used:H.add_edge(prev,ml)
                prev=mr
                # p1 color 0, p2 color 1. p3 color equals auxiliary-left color.
                D,pair,Q,ss,tt,top=cap1 if forward else cap0
                ports=(pair[0],pair[1],Q[1],Q[0]);n=copy_into(G,D)
                at=[(ml,n[ports[0]]),(mr,n[ports[1]]),(ar,n[ports[2]]),(al,n[ports[3]])]
                G.add_edges_from(at)
                if e not in used:mode='aux'
                elif f not in switched:mode='turn';switched.add(f)
                else:mode='straight'
                if mode=='straight':
                    for p in top:add_path_edges(H,[n[x] for x in p])
                    H.add_edges_from(at[:2]);H.add_edge(al,ar)
                else:
                    for p in ss:add_path_edges(H,[n[x] for x in p])
                    H.add_edges_from(at)
                    if mode=='aux':H.add_edge(ml,mr)
                rec.append((al,ar))
            face_records[f].append((e,rec))
        G.add_edge(prev,1)
        if e in used:H.add_edge(prev,1)
    assert switched=={0,1,2}
    for f,records in enumerate(face_records):
        first=[x for e,rs in records if e==faces[f][0] for x in rs]
        second=[x for e,rs in records if e==faces[f][1] for x in rs]
        rr=first+[(r,l) for l,r in second[::-1]]
        for (_,r),(l,_) in zip(rr,rr[1:]+rr[:1]):
            G.add_edge(r,l);H.add_edge(r,l)
    assert_host(G,H,g)
    return len(G)


if __name__=='__main__':
    J,H,C0,d0=cap_from_cube(6,17,0,99)
    J1,H1,C1,d1=cap_from_cube(6,17,1,101)
    print('girth-6 lifted caps:',len(J),len(J1),'port distances',d0,d1,flush=True)
    # Restore the marked edges to the two turnback paths to recover the
    # vertex-disjoint cycles, then lift them and the Hamiltonian cycle again.
    J10,_,_=lift(J,[H]+C0[4],10,5,109)
    print('second-stage lift:',len(J10),'girth',nx.girth(J10),flush=True)
    sizes=[ring_test(J,H,C0,6,r,k) for r,k in [(1,0),(2,1),(3,1)]]
    print('girth-6 Hamiltonian cyclic4 rings:',sizes,flush=True)
    sizes=[face_host(C0,C1,6,L) for L in (1,2)]
    print('girth-6 Hamiltonian cyclic4 face hosts:',sizes,flush=True)
