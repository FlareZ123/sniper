#!/usr/bin/env python3
"""Exact finite checks of the rooted invariant; requires NetworkX.
The analytic composition proof is in rooted-composition-agent37.md.
This script does not claim exhaustive verification for unbounded order.
"""
import itertools as it
import networkx as nx

def exact(G, root):
    V=list(G)
    ix={v:i for i,v in enumerate(V)}
    n=len(V); allmask=(1<<n)-1
    N=[sum(1<<ix[w] for w in ({v}|set(G[v]))) for v in V]
    B=[sum(1<<ix[w] for w in nx.single_source_shortest_path_length(G,v,cutoff=2)) for v in V]
    edges=[(1<<ix[u])|(1<<ix[v]) for u,v in G.edges()]
    r=ix[root]
    p=f=g=0
    a=d=n+1
    union=[0]*(1<<n)
    valid=[False]*(1<<n);valid[0]=True
    for m in range(1<<n):
        if m:
            x=m&-m; i=x.bit_length()-1; rest=m^x
            union[m]=union[rest]|N[i]
            valid[m]=valid[rest] and not (rest&B[i])
        size=m.bit_count()
        if valid[m]:
            p=max(p,size)
            if not (m&N[r]):f=max(f,size)
            if not (m&(1<<r)):g=max(g,size)
        if all(union[m]&e for e in edges):
            a=min(a,size)
            if union[m]&(1<<r):d=min(d,size)
    assert p-1<=f<=g<=p
    assert a<=2*p-(p-f)-(p-g), (list(G.edges()),root,p,f,g,a,d)
    assert a!=2*p or d==a, (list(G.edges()),root,p,f,g,a,d)
    return p,f,g,a,d

def main():
    count=0
    tight=0
    for G in nx.graph_atlas_g():
        if not len(G) or not nx.is_connected(G) or max(dict(G.degree()).values())>3:
            continue
        for r in G:
            if G.degree(r)<=2:
                p,f,g,a,d=exact(G,r)
                count+=1
                tight+=int(a==2*p)
    print("All connected subcubic atlas rooted cases:",count,"tight:",tight)
    P=nx.petersen_graph()
    P.remove_edge(0,1)
    print("Petersen minus edge:",exact(P,0))
    P.add_edges_from([(0,10),(10,1)])
    print("Petersen subdivided edge:",exact(P,10))
if __name__=="__main__":
    main()
