#!/usr/bin/env python3
"""Exact diagnostic for the additive-one ZIr width and boundary lemma."""
import random
import networkx as nx

def data(G):
    n=len(G); N=1<<n
    adj=[sum(1<<j for j in G[i]) for i in range(n)]
    cl=list(range(N))
    for s in range(N-1,-1,-1):
        a=s
        while a:
            x=a&-a; a-=x
            w=adj[x.bit_length()-1]&~s
            if w and not w&(w-1):
                cl[s]=cl[s|w]
                break
    ir=[all(not cl[s^(1<<v)]&(1<<v) for v in range(n) if s>>v&1)
        for s in range(N)]
    maximal=[s for s in range(N) if ir[s] and
             all(not ir[s|1<<v] for v in range(n) if not s>>v&1)]
    b=[sum(bool(adj[v]&~s) for v in range(n) if s>>v&1) for s in range(N)]
    d=[0]*N
    for s in range(1,N):
        d[s]=max(b[s],min(d[s^(1<<v)] for v in range(n) if s>>v&1))
    return adj,cl,maximal,b,d[-1]

def verify(G):
    adj,cl,maximal,b,pw=data(G); n=len(G); N=1<<n
    zir=min(s.bit_count() for s in maximal)
    restarts=0
    for s in maximal:
        C=cl[s]
        assert pw<=max(s.bit_count(),b[C]+1)
        for D in range(N):
            if D&C!=C or cl[D]!=D:
                continue
            for v in range(n):
                if D>>v&1:
                    continue
                E=cl[D|1<<v]
                assert b[E]<=b[D], (list(G.edges()),s,D,v,b[D],b[E])
                restarts+=1
    return pw,zir,restarts,len(maximal)

def main():
    graphs=list(nx.graph_atlas_g())
    rng=random.Random(741128)
    graphs.extend(nx.gnp_random_graph(8+i%4,rng.uniform(.1,.9),
                  seed=rng.randrange(2**32)) for i in range(180))
    nr=ns=0
    for G in graphs:
        p,z,c,m=verify(G)
        nr+=c; ns+=m
    print("graphs",len(graphs),"maximal sets",ns,"restarts",nr,"PASS")
    H=nx.complete_bipartite_graph(4,4)
    H.add_edges_from([(0,1),(4,5)])
    H.remove_edge(3,7)
    p,z,c,m=verify(H)
    assert (p,z)==(5,4)
    print("sharp H",p,z,c,m,"PASS")
if __name__=="__main__":
    main()
