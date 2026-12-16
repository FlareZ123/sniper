#!/usr/bin/env python3
"""One-missing-star cographic decision via spider, leg pairing, and 2-SAT."""
import importlib.util
from pathlib import Path
_spec=importlib.util.spec_from_file_location('cographic',Path(__file__).with_name('cographic-hamiltonian-agent34.py'))
c=importlib.util.module_from_spec(_spec);_spec.loader.exec_module(c)
from itertools import combinations
from collections import Counter
import networkx as nx

def bad_stars(n,E):
    G=nx.Graph();G.add_nodes_from(range(n));G.add_edges_from(E)
    out=[]
    for v in G:
        H=G.copy();H.remove_node(v)
        if not nx.is_connected(H) or next(nx.bridges(H),None) is not None:out.append(v)
    return out

def spider_legs(n,E,S,root):
    N=[[] for _ in range(n)]
    for i in S:
        u,v=E[i];N[u].append((v,i));N[v].append((u,i))
    if any(len(N[v])>2 for v in range(n) if v!=root):return None
    if len(set(c.components(n,E,S)))!=1:return None
    legs=[]
    for v,i in N[root]:
        P=[v];Q=[i];prev=root
        while len(N[v])==2:
            w,j=next((w,j) for w,j in N[v] if w!=prev)
            P.append(w);Q.append(j);prev,v=v,w
        legs.append((P,Q))
    assert sum(len(P) for P,Q in legs)==n-1
    return legs

def pairings(legs):
    def go(I,r):
        if not I:yield dict(r);return
        i=I[0];P,Q=legs[i]
        for j in I:
            U,V=legs[j]
            if len(U)!=len(P):continue
            M=dict(r);M.update(zip(P,reversed(V)));M.update(zip(U,reversed(Q)))
            yield from go([k for k in I if k!=i and k!=j],M)
    yield from go(list(range(len(legs))),{})

def completion(n,E,S,r,root,C):
    m=len(E);D=[];ix={frozenset(e):i for i,e in enumerate(E)};inv={i:v for v,i in r.items()}
    for u,v in E:
        J={r[w] for w in (u,v) if w!=root};cc=c.components(n,E,S-J)
        assert len(set(cc))==len(J)+1
        R=frozenset(i for i,(a,b) in enumerate(E) if cc[a]!=cc[b]);Q=R
        if len(J)==2:
            x,y=J;A={cc[a] for a in E[x]};B={cc[b] for b in E[y]};M=A&B;assert len(M)==1
            z=next(iter(M));Q=frozenset(i for i,(a,b) in enumerate(E) if (cc[a]==z)!=(cc[b]==z))
        D.append((R,Q))
    I=nx.DiGraph();I.add_nodes_from((i,a) for i in range(m) for a in (0,1))
    def forbid(i,a):I.add_edge((i,a),(i,1-a))
    def require(i,R):
        for a in (0,1):
            if D[i][a]!=R:forbid(i,a)
    for v,i in r.items():require(i,frozenset(j for j,e in enumerate(E) if v in e))
    for B in C:
        J=B&S
        if len(J)==1:
            u=inv[next(iter(J))];key=frozenset((u,root))
        elif len(J)==2:key=frozenset(inv[j] for j in J)
        else:return None
        if key not in ix:return None
        require(ix[key],B)
    for i in range(m):
        for j in range(i+1,m):
            for a in (0,1):
                for b in (0,1):
                    if (j in D[i][a])!=(i in D[j][b]):
                        I.add_edge((i,a),(j,1-b));I.add_edge((j,b),(i,1-a))
    scc=list(nx.strongly_connected_components(I));which={u:i for i,SCC in enumerate(scc) for u in SCC}
    if any(which[i,0]==which[i,1] for i in range(m)):return None
    dag=nx.condensation(I,scc);order={x:i for i,x in enumerate(nx.topological_sort(dag))}
    R=[D[i][int(order[which[i,1]]>order[which[i,0]])] for i in range(m)]
    assert all((j in R[i])==(i in R[j]) for i in range(m) for j in range(m))
    assert C<=set(R)
    assert all(R[i]==frozenset(j for j,e in enumerate(E) if v in e) for v,i in r.items())
    for row in R:
        cc=c.components(n,E,set(range(m))-row)
        assert all(cc[u]!=cc[v] for i,(u,v) in enumerate(E) if i in row)
    return R

def classify(n,E):
    bad=bad_stars(n,E);assert len(bad)==1
    root=bad[0];C=c.flat_bonds(n,E);m=len(E)
    if len(C)>m:return None
    for Q in combinations(range(m),n-1):
        S=set(Q);legs=spider_legs(n,E,S,root)
        if legs is None:continue
        for r in pairings(legs):
            R=completion(n,E,S,r,root,C)
            if R is not None:return S,r,R
    return None

def test():
    stat=Counter();examples={}
    for i,G in enumerate(nx.graph_atlas_g()):
        n=len(G)
        if n<4 or not nx.is_connected(G) or nx.edge_connectivity(G)<3:continue
        E=list(G.edges())
        if len(bad_stars(n,E))!=1:continue
        a=bool(classify(n,E));b=c.exact(n,E);assert a==b,(E,a,b)
        stat['atlas']+=1;stat['positive']+=a
    blocks=[G for G in nx.graph_atlas_g() if 4<=len(G)<=5 and nx.node_connectivity(G)>=3]
    for A,B in combinations(blocks+[blocks[0]],2):
        p=len(A);n=p+len(B)-1;E=list(A.edges())+[(0 if u==0 else p+u-1,0 if v==0 else p+v-1) for u,v in B.edges()]
        assert bad_stars(n,E)==[0]
        a=bool(classify(n,E));b=c.exact(n,E);assert a==b,(E,a,b)
        stat['wedges']+=1;stat['positive']+=a
        examples.setdefault(a,(n,E))
    base=[(1,2),(2,3),(1,3),(4,5),(5,6),(4,6),(3,4)]
    for a in combinations((1,2,3),2):
        for b in combinations((4,5,6),2):
            for extra in ((),(tuple(set((1,2,3))-set(a))[0],),(tuple(set((4,5,6))-set(b))[0],)):
                E=base+[(0,u) for u in a+b+extra];G=nx.Graph(E)
                if nx.edge_connectivity(G)<3 or bad_stars(7,E)!=[0]:continue
                x=bool(classify(7,E));y=c.exact(7,E);assert x==y,(E,x,y)
                stat['joined_triangles']+=1;stat['positive']+=x
                examples.setdefault(x,(7,E))
    E=list(combinations(range(7),2))+list(combinations([0,7,8,9],2))+[(1,7)]
    assert len(E)==28 and len(c.flat_bonds(10,E))==47
    assert classify(10,E) is None and not c.exact(10,E)
    E=list(combinations(range(6),2))+list(combinations([0,6,7,8],2))
    assert len(E)==21 and len(c.flat_bonds(9,E))==20
    assert classify(9,E) is None and not c.exact(9,E)
    stat['negative_examples']=2
    print('PASS',dict(stat),'examples',examples,flush=True)
if __name__=='__main__':test()
