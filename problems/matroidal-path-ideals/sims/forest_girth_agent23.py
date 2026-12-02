#!/usr/bin/env python3
"""Independent exact tests for forest spectrum and high-girth path matroids."""
from collections import defaultdict
import networkx as nx
from path_matroid_agent23 import path_bases, matroid


def forest_bases(G):
    out=defaultdict(set)
    for u in G:
        for v,p in nx.single_source_shortest_path(G,u).items():
            if u<v and len(p)>=3:
                out[len(p)].add(sum(1<<int(w) for w in p))
    return out


def forest_threshold(G):
    # Directed-edge height and diameter of the component beyond the edge.
    # h(v,w) includes vw; d(v,w) excludes vw.
    h,d={},{}
    components=[]
    def message(v,w):
        hs=sorted((h[w,u] for u in G[w] if u!=v),reverse=True)+[0,0]
        ds=[d[w,u] for u in G[w] if u!=v]
        return 1+hs[0],max([hs[0]+hs[1]]+ds)
    for C in nx.connected_components(G):
        root=min(C); parent={root:None}; order=[root]
        for v in order:
            for w in G[v]:
                if w!=parent[v]:parent[w]=v;order.append(w)
        for w in reversed(order[1:]):
            v=parent[w];h[v,w],d[v,w]=message(v,w)
        for w in order:
            for v in G[w]:
                if v!=parent[w]:h[v,w],d[v,w]=message(v,w)
        D=max([0]+[d[root,w] for w in G[root]]+[sum(sorted((h[root,w] for w in G[root]),reverse=True)[:2])])
        components.append((C,D))
    bad=0; D=max([0]+[z for C,z in components])
    for C,z in components:
        other=max([0]+[zz for CC,zz in components if CC is not C])
        for v in C:
            if G.degree(v)<2:continue
            A=sum(sorted((h[v,w] for w in G[v]),reverse=True)[:2])
            B=max([other]+[d[v,w] for w in G[v]])
            bad=max(bad,min(A,B))
    return D+1,bad+1


def test_forest(G):
    L,threshold=forest_threshold(G)
    B=forest_bases(G)
    assert L==max([1]+list(B)) if L>=3 else not B
    count=0
    for t,b in B.items():
        assert matroid(b)==(t>threshold),(G.edges(),t,L,threshold)
        # Direct interior-essential criterion independent of branch lengths.
        inter=(1<<len(G))-1; intr=0
        for m in b:
            inter&=m
            for v in G:
                if m>>v&1 and sum((m>>w)&1 for w in G[v])==2:intr|=1<<v
        assert (intr&~inter==0)==(t>threshold)
        count+=1
    return count


def girth(G):
    g=float('inf')
    for a,b in list(G.edges()):
        H=G.copy();H.remove_edge(a,b)
        if nx.has_path(H,a,b):g=min(g,nx.shortest_path_length(H,a,b)+1)
    return g


def predict_high_girth(G,t):
    active=[]
    for C in nx.connected_components(G):
        H=G.subgraph(C).copy()
        if nx.is_tree(H):
            L,threshold=forest_threshold(H)
            if L>=t:active.append(t>threshold)
        else:
            active.append(len(H)==t+1 and all(d==2 for v,d in H.degree()))
    return None if not active else len(active)==1 and active[0]


def main():
    fgraphs=fchecks=hgchecks=0
    for G in nx.graph_atlas_g():
        if not G:continue
        if nx.is_forest(G):fgraphs+=1;fchecks+=test_forest(G)
        g=girth(G)
        for t in range(4,len(G)+1):
            if g>=t+1:
                a=matroid(path_bases(G,t));b=predict_high_girth(G,t)
                assert a==b,(G.edges(),t,g,a,b)
                hgchecks+=1
    print('atlas forest graphs',fgraphs,'nonzero lengths',fchecks,'high-girth lengths',hgchecks,flush=True)
    trees=checks=0
    for n in range(2,15):
        for T in nx.nonisomorphic_trees(n):
            trees+=1;checks+=test_forest(T)
        print('trees through',n,trees,'nonzero lengths',checks,flush=True)
    more=0
    for n in range(5,14):
        G=nx.cycle_graph(n)
        for q in range(4):
            H=G.copy()
            for j in range(q):H.add_edge(j,n+j)
            for t in range(4,n):
                assert matroid(path_bases(H,t))==predict_high_girth(H,t),(n,q,t)
                more+=1
    print('cycle-with-leaf tests',more)
    print('PASS')

if __name__=='__main__':main()
