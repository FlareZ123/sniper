#!/usr/bin/env python3
"""Exact split-mask diagnostics for the leafless odd-barbell cap."""
from itertools import product
import networkx as nx

def barbell(a,b,t):
    n=2*a+1; m=2*b+1
    H=nx.cycle_graph(n)
    H.add_edges_from((n+i,n+(i+1)%m) for i in range(m))
    path=[0]+list(range(n+m,n+m+2*t-1))+[n]
    H.add_edges_from(zip(path,path[1:]))
    return H,path[1:-1:2]

def graph_from_base(H):
    G=nx.Graph(); B=list(H); C=[];G.add_nodes_from(B)
    for i,(u,v) in enumerate(H.edges()):
        c=len(B)+i; C.append(c);G.add_edges_from([(u,c),(v,c)])
    return G,C,B

def split(G,C,B,port=None):
    a,b=len(C),len(B);ac,bc=(1<<a)-1,(1<<b)-1
    ci={v:i for i,v in enumerate(C)};bi={v:i for i,v in enumerate(B)}
    assert all(not (set(G[v])&set(C)) for v in C)
    cn=[sum(1<<bi[w] for w in G[v]) for v in C]
    bn=[sum(1<<ci[w] for w in G[v] if w in ci) for v in B]
    bb=[sum(1<<bi[w] for w in G[v] if w in bi) for v in B]
    def unions(masks):
        z=[0]*(1<<len(masks))
        for s in range(1,len(z)):
            l=s&-s; z[s]=z[s^l]|masks[l.bit_length()-1]
        return z
    Cn,Bn,BB=map(unions,(cn,bn,bb))
    for y in range(1,1<<b):
        if not (y&BB[y]): assert Bn[y].bit_count()>y.bit_count()
    M=nx.algorithms.bipartite.maximum_matching(G.edge_subgraph([(v,w) for v in C for w in G[v]]).copy(),top_nodes=C)
    delta=b-sum(v in M for v in B)
    best=[a+1]*(1<<b)
    for x,m in enumerate(Cn):best[m]=min(best[m],x.bit_count())
    for i in range(b):
        for m in range(1<<b):
            if not m>>i&1:best[m]=min(best[m],best[m|1<<i])
    table={(sel,ext):a+b+1 for sel,ext in product(range(2),repeat=2)}
    p=1<<bi[port] if port is not None else 0
    for y,m in enumerate(Bn):
        if m!=ac:continue
        t=y.bit_count();r=bc&~BB[y];s=int(bool(y&p))
        table[s,0]=min(table[s,0],t+best[r]);table[s,1]=min(table[s,1],t+best[r&~p])
    return delta,table

def base(k=3,p=2):
    G=nx.Graph();C=list(range(2*k));B=list(range(2*k,4*k+1))
    for off in (0,k):
        for i in range(k):
            j=2*k+off+i;G.add_edges_from([(off+i,j),(off+(i+1)%k,j)])
        G.add_edge(2*k+off,2*k+off+p)
    G.add_edges_from([(4*k,0),(4*k,k)])
    return G,C,B

def attach(G,C,B,r,F,FC,FB,u):
    z=max(G)+1;F=nx.relabel_nodes(F,{v:v+z for v in F});Q=nx.compose(G,F);Q.add_edge(r,u+z)
    return Q,C+[v+z for v in FC],B+[v+z for v in FB]

if __name__=='__main__':
    checks=0
    for a,b,t in product(range(1,4),range(1,4),range(1,3)):
        H,ports=barbell(a,b,t);F,C,B=graph_from_base(H)
        for u in ports:
            d,T=split(F,C,B,u)
            assert d==0 and T=={(s,e):len(C)+s for s,e in product(range(2),repeat=2)},(a,b,t,u,d,T)
            checks+=1
    H,U=barbell(1,1,1);F,FC,FB=graph_from_base(H)
    G,C,B=base()
    for r in C:
        Q,QC,QB=attach(G,C,B,r,F,FC,FB,U[0]);d,T=split(Q,QC,QB)
        assert d==1 and min(T.values())==len(QC)+1
    # Replace the leaf of the old robust P4 port by a cap.
    G.add_edges_from([(1,13),(13,14),(14,15),(15,16)]);C+= [14,16];B+=[13,15]
    Q,QC,QB=attach(G,C,B,16,F,FC,FB,U[0]);d,T=split(Q,QC,QB)
    assert d==1 and min(T.values())==len(QC)+1 and min(dict(Q.degree()).values())==2 and max(dict(Q.degree()).values())==3
    print(f'PASS {checks} exact cap-port tables, six capped triangular bases, one leaf-replacement lift')
