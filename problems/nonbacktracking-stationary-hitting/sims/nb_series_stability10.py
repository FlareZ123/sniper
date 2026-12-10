"""Exact series-class / two-cut stability diagnostics (NetworkX, SymPy)."""
from collections import defaultdict
from fractions import Fraction as F
from itertools import combinations
import networkx as nx
import sympy as sp


def resistance(G):
    V=list(G); idx={v:i for i,v in enumerate(V)}
    K=sp.zeros(len(V))
    if len(V)>1:
        L=sp.Matrix(nx.laplacian_matrix(G,nodelist=V).toarray())
        K[1:,1:]=L[1:,1:].inv()
    return lambda u,v:F(K[idx[u],idx[u]]+K[idx[v],idx[v]]-2*K[idx[u],idx[v]])


def classes(G):
    E=list(G.edges()); p=list(range(len(E)))
    def root(i):
        while p[i]!=i:
            p[i]=p[p[i]]; i=p[i]
        return i
    cuts=set()
    H=G.copy()
    for i,j in combinations(range(len(E)),2):
        H.remove_edges_from([E[i],E[j]])
        if not nx.is_connected(H):
            cuts.add((i,j)); p[root(i)]=root(j)
        H.add_edges_from([E[i],E[j]])
    groups=defaultdict(list)
    for i,e in enumerate(E): groups[root(i)].append(i)
    assert cuts=={tuple(sorted(pair)) for C in groups.values() for pair in combinations(C,2)}
    return [[E[i] for i in C] for C in groups.values() if len(C)>1]


def quotient(G,C):
    H=G.copy(); H.remove_edges_from(C)
    parts=list(nx.connected_components(H)); idx={v:i for i,S in enumerate(parts) for v in S}
    Q=nx.MultiGraph(); Q.add_nodes_from(range(len(parts)))
    for u,v in C:
        assert idx[u]!=idx[v]
        Q.add_edge(idx[u],idx[v],label=frozenset((u,v)))
    return H,parts,idx,Q


def check(G,enumerate_all=False):
    assert nx.is_connected(G) and not list(nx.bridges(G))
    Cs=classes(G); E2=[e for C in Cs for e in C]; m2=len(E2); q=len(Cs)
    if not Cs: return 0
    R=resistance(G); A=O=D=F(0)
    for C in Cs:
        r=len(C); H,parts,idx,Q=quotient(G,C)
        assert len(parts)==r and all(deg==2 for _,deg in Q.degree())
        alt=F(0)
        for i,S in enumerate(parts):
            ports=[v for e in C for v in e if idx[v]==i]
            assert len(ports)==2
            alt+=resistance(H.subgraph(S))(*ports)
        w=1-F(1,r+alt); assert w>=F(r-1,r)
        assert all(R(*e)==w for e in C)
        o=r*(1-w); A+=(r-1)*o; O+=o; D+=r*(1-o)
        assert r*(1-o)==r*alt/(r+alt)
    assert A+O+D==m2 and q<=O+D/2
    H,parts,idx,Q=quotient(G,E2); c=len(parts)
    assert m2-q+1<=c<=m2
    assert sum(deg!=2 for _,deg in Q.degree())<=2*(m2-c)
    Es=[set(map(frozenset,C)) for C in Cs]
    def check_tree(T):
        TE=set(map(frozenset,T.edges())); good=[]; bad=[]
        for C in Es:
            om=C-TE; assert len(om)<=1
            (good if om else bad).append(C)
        expected=sum(len(C)-1 for C in good)
        N2=0
        for u,v in list(T.edges()):
            T.remove_edge(u,v); S=nx.node_connected_component(T,u)
            if nx.cut_size(G,S)==2: N2+=1
            T.add_edge(u,v)
        assert expected==N2
        # Choose quotient spanning tree from image of T.
        avail=nx.MultiGraph(); avail.add_nodes_from(Q)
        for u,v,k,data in Q.edges(keys=True,data=True):
            if data['label'] in TE: avail.add_edge(u,v,key=k,**data)
        Tq=nx.minimum_spanning_tree(avail)
        assert nx.is_connected(Tq) and Tq.number_of_edges()==c-1
        qE=set(data['label'] for _,_,data in Tq.edges(data=True))
        badq=[C for C in Es if C<=qE]; goodq=[C for C in Es if C not in badq]
        assert sum(map(len,badq))<=sum(map(len,bad))
        # Contract the bad classes; remaining fundamental cycles exactly good classes.
        be=set().union(*badq) if badq else set()
        B=nx.Graph(); B.add_nodes_from(Q)
        B.add_edges_from((u,v) for u,v,data in Q.edges(data=True) if data['label'] in be)
        assert nx.is_forest(B)
        bidx={v:i for i,S in enumerate(nx.connected_components(B)) for v in S}
        T2=nx.Graph(); T2.add_nodes_from(set(bidx.values()))
        edge_label={}; non_tree={}
        for u,v,data in Q.edges(data=True):
            e=data['label']
            if e in be: continue
            a,b=bidx[u],bidx[v]; assert a!=b
            if e in qE:
                T2.add_edge(a,b); edge_label[frozenset((a,b))]=e
            else: non_tree[e]=(a,b)
        assert nx.is_tree(T2)
        for C in goodq:
            f=next(iter(C-qE)); path=nx.shortest_path(T2,*non_tree[f])
            assert {edge_label[frozenset((a,b))] for a,b in zip(path,path[1:])}==C-{f}
        return N2,sum(map(len,bad))
    check_tree(nx.minimum_spanning_tree(G))
    if enumerate_all:
        vals=[check_tree(T) for T in nx.SpanningTreeIterator(G)]
        assert F(sum(a for a,d in vals),len(vals))==A
        assert F(sum(d for a,d in vals),len(vals))==D
    return q


def theta(r,k=1):
    # k Eulerian petals, each four internally disjoint r-edge paths.
    G=nx.Graph(); G.add_node(0); node=1
    for _ in range(k):
        v=node; node+=1
        for _ in range(4):
            P=[0]+list(range(node,node+r-1))+[v]; node+=r-1
            G.add_edges_from(zip(P,P[1:]))
    return G

if __name__=='__main__':
    ncases=nontrivial=enumerated=0
    for G in nx.graph_atlas_g():
        if len(G)<3 or not nx.is_connected(G) or list(nx.bridges(G)): continue
        en=G.number_of_edges()<=9
        nontrivial+=check(G,en)>0; ncases+=1; enumerated+=en
    print('bridgeless atlas:',ncases,'nontrivial series:',nontrivial,'all-tree enumeration candidates:',enumerated)
    for r,k in [(2,1),(3,1),(3,2),(5,2)]:
        G=theta(r,k); assert check(G,r==2 and k==1)==4*k
        R=resistance(G); assert all(R(*e)==1-F(3,4*r) for e in G.edges())
        print('four-path petals',r,k,'class omission probability',F(3,4))
    print('All exact diagnostics passed.')
