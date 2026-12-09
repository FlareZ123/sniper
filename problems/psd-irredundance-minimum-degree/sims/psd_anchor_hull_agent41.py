"""Exhaustive NetworkX graph-atlas checks of anchor-hull and full-bridge bounds."""
from itertools import combinations, product
from collections import Counter
import networkx as nx

def components(a,W):
    while W:
        C=W&-W; Q=C
        while Q:
            v=(Q&-Q).bit_length()-1; Q&=Q-1
            x=a[v]&W&~C; C|=x; Q|=x
        yield C; W^=C

def closure(a,B):
    allm=(1<<len(a))-1
    while True:
        add=0
        for C in components(a,allm^B):
            for i in range(len(a)):
                if B>>i&1:
                    x=a[i]&C
                    if x and x&(x-1)==0:add|=x
        if not add:return B
        B|=add

def irr(a,S):
    return all(not closure(a,S^(1<<i))>>i&1 for i in range(len(a)) if S>>i&1)

def maximal(a,S):
    return irr(a,S) and all(not irr(a,S|(1<<i)) for i in range(len(a)) if not closure(a,S)>>i&1)

def full(G,D,U):return all(any(G.has_edge(t,u) for u in U) for t in D)

def test(g,S,stats):
    n=len(g); a=[sum(1<<j for j in g[i]) for i in range(n)]; allm=(1<<n)-1
    B=closure(a,S)
    W=[next(c for c in components(a,allm^closure(a,S^(1<<s))) if c>>s&1) for s in range(n) if S>>s&1]
    for C in components(a,allm^B):
        stats['components']+=1
        V={i for i in range(n) if C>>i&1}; H=g.subgraph(V);D=set().union(*(set(g[v])-V for v in V))
        r=len(D);assert r
        bad={t for t in D if any(w&C and not w>>t&1 and not a[t]&(w&~C) for w in W)}
        blocks=list(nx.biconnected_components(H)); cyclic=[X for X in blocks if len(X)>=3]
        excess=sum(len(X)-2 for X in cyclic)
        stats['cyclic_blocks']+=len(cyclic)
        assert excess<=max(0,r+len(bad)-2)
        assert H.number_of_edges()-len(V)+1<=excess*(excess+1)//2
        for x in V:
            assert sum(full(g,D,U) for U in nx.connected_components(H.subgraph(V-{x})))<=1
        br=[]
        for u,v in nx.bridges(H):
            Q=H.copy();Q.remove_edge(u,v);U=nx.node_connected_component(Q,u)
            if full(g,D,U) and full(g,D,V-U):br.append((u,v))
        assert len(br)<=max(1,sum(len(X) for X in cyclic))
        if nx.is_tree(H):assert len(br)<=1
        stats['bifull_edges']+=len(br)
        T=nx.Graph();T.add_nodes_from((0,v) for v in V)
        for i,X in enumerate(blocks):T.add_edges_from(((1,i),(0,v)) for v in X)
        for rowchoices in product(*(list(combinations(sorted(set(g[t])&V),2 if t in bad else 1)) for t in sorted(D))):
            A=set().union(*map(set,rowchoices));stats['anchor_choices']+=1
            assert excess<=max(0,len(A)-2)
            U=T.copy();Q=[v for v in U if U.degree(v)<=1 and (v[0]!=0 or v[1] not in A)]
            while Q:
                v=Q.pop()
                if v not in U or U.degree(v)>1:continue
                neigh=list(U[v]);U.remove_node(v)
                for w in neigh:
                    if U.degree(w)<=1 and (w[0]!=0 or w[1] not in A):Q.append(w)
            for i,X in enumerate(blocks):
                if len(X)>=3:assert U.degree((1,i))==len(X)
                else:
                    u,v=tuple(X)
                    if (1,i) not in U:
                        H2=H.copy();H2.remove_edge(u,v);shore=nx.node_connected_component(H2,u)
                        away=shore if not shore&A else V-shore
                        assert not away&A
                        assert not full(g,D,away)
            for u,v in br:
                i=next(i for i,X in enumerate(blocks) if X=={u,v})
                assert (1,i) in U
            stats['hulls']+=1
    stats['maximal_sets']+=1

def main():
    stats=Counter()
    for g in nx.graph_atlas_g():
        n=len(g)
        if not n:continue
        a=[sum(1<<j for j in g[i]) for i in range(n)]
        for S in range(1,1<<n):
            if maximal(a,S):test(g,S,stats)
    print(dict(stats))
if __name__=='__main__':main()
