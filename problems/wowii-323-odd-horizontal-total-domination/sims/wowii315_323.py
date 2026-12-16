#!/usr/bin/env python3
"""Exact finite diagnostics; all-order proofs are independent of these tests.
Requires NetworkX 3.6.1 (graph_atlas_g). Run from any directory.
"""
import networkx as nx

def minimal_tds_sizes(G):
    vertices=list(G)
    n=len(vertices)
    ix={v:i for i,v in enumerate(vertices)}
    adj=[sum(1<<ix[w] for w in G[v]) for v in vertices]
    full=(1<<n)-1
    union=[0]*(1<<n)
    for s in range(1,1<<n):
        l=s&-s
        union[s]=union[s-l]|adj[l.bit_length()-1]
    return {s.bit_count() for s in range(1,1<<n)
            if union[s]==full and
            all(union[s^(1<<i)]!=full for i in range(n) if (s>>i)&1)}

def alpha(G):
    return max(map(len,nx.find_cliques(nx.complement(G))))

def root_data(G,v):
    d=nx.single_source_shortest_path_length(G,v)
    A={x for x in d if d[x]%2==0}
    B=set(G)-A
    h=sum(d[x]==d[y] and d[x]%2==1 for x,y in G.edges)
    assert h==G.subgraph(B).number_of_edges()
    return A,B,h

def structure(G,v):
    A,B,h=root_data(G,v)
    a,b=len(A),len(B)
    if not all(G.has_edge(x,y) for x in A for y in B):
        return False
    if G.subgraph(A).degree(v)!=0:
        return False
    if h==0:
        return b>=a-1
    if h==1:
        return b>=a
    if h==2:
        return b==3 and sorted(d for _,d in G.subgraph(B).degree())==[1,1,2] and a<=2
    return False

def wow323(G,constant=1):
    H=nx.complement(G)
    if not H.number_of_edges():
        return True
    lhs=max(len(set(H[x])|set(H[y])) for x,y in H.edges)
    rhs=max(len(B)-h for A,B,h in (root_data(G,v) for v in G))
    return lhs<=constant+rhs

def main():
    gs=[G for G in nx.graph_atlas_g() if len(G)>1 and nx.is_connected(G)]
    count315=count323=roots=0
    for G in gs:
        leaves={v for v,d in G.degree if d==1}
        f315=alpha(G)==len(leaves)
        if len(G)>=3:
            assert f315==all(any(w in leaves for w in G[v]) for v in set(G)-leaves)
        f323=wow323(G)
        if G.number_of_edges()<len(G)*(len(G)-1)//2:
            c=min(len(set(G[u])&set(G[v])) for u,v in nx.non_edges(G))
            for v in G:
                A,B,h=root_data(G,v)
                assert (c>=len(A)+h-1)==structure(G,v)
                roots+=1
        if f315 or f323:
            sizes=minimal_tds_sizes(G)
            assert len(sizes)==1
            if f323:
                assert sizes=={2}
        count315+=f315
        count323+=f323
    for m in range(2,7):
        G=nx.Graph()
        G.add_edges_from((0,i) for i in range(1,m+1))
        G.add_edges_from((i,m+i) for i in range(1,m+1))
        assert alpha(G)==m+1 and minimal_tds_sizes(G)=={m+1,2*m}
    G=nx.Graph([(0,i) for i in range(1,5)]+[(1,2),(3,4)])
    assert not wow323(G) and wow323(G,2) and minimal_tds_sizes(G)=={2,4}
    assert (len(gs),count315,count323,roots)==(995,16,30,6753)
    print("PASS",nx.__version__,len(gs),count315,count323,roots,"plus six sharpness checks")

if __name__=="__main__":
    main()
