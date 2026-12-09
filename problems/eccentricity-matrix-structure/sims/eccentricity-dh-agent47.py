#!/usr/bin/env python3
"""Independent exact regression checks for the central criterion; requires networkx."""
import argparse
import collections
import random
import networkx as nx


def components(G):
    return {frozenset(c) for c in nx.connected_components(G)}


def check(G, chordal=False):
    d = dict(nx.all_pairs_shortest_path_length(G))
    e = {u: max(d[u].values()) for u in G}
    r, D = min(e.values()), max(e.values())
    C = [u for u in G if e[u] == r]
    E = nx.Graph()
    E.add_nodes_from(G)
    E.add_edges_from((u,v) for u in G for v in G if d[u][v] == min(e[u],e[v]))
    true = components(E)
    if chordal:
        assert len(true) == 1, (list(G.edges()), true)
        return (D, r, len(true))
    assert D >= 2*r-2
    if D >= 2*r-1:
        assert len(true) == 1, (list(G.edges()), true)
        return (D, r, len(true))
    t = {u: min(d[u][c] for c in C) for u in G}
    P = {u: [c for c in C if d[u][c] == t[u]] for u in G}
    assert all(e[u] == r+t[u] for u in G)
    Q = nx.Graph()
    Q.add_nodes_from(C)
    Q.add_edges_from((a,b) for a in C for b in C if d[a][b] == 2)
    if r >= 3:
        for y in G:
            if t[y] == r-3:
                Q.add_edges_from((b,a) for b in P[y] for a in C if d[y][a] == r)
    pred = {frozenset(u for u in G if P[u][0] in S) for S in components(Q)}
    assert all(len({i for i,S in enumerate(components(Q)) for a in P[u] if a in S}) == 1 for u in G)
    assert pred == true, (list(G.edges()), true, pred)
    return (D,r,len(true))


def is_dh(G):
    H = G.copy()
    while len(H)>1:
        removed = False
        for u in list(H):
            if H.degree(u)==1:
                H.remove_node(u);removed=True;break
            A=set(H[u])
            for v in H:
                if v!=u and A-{v}==set(H[v])-{u}:
                    H.remove_node(u);removed=True;break
            if removed: break
        if not removed: return False
    return True


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--random',type=int,default=10000)
    args=parser.parse_args()
    R=random.Random(471201)
    count=collections.Counter();dh_atlas=chordal_atlas=0
    for G in nx.graph_atlas_g():
        if len(G)<2 or not nx.is_connected(G): continue
        if is_dh(G): check(G);dh_atlas+=1
        if nx.is_chordal(G): check(G,True);chordal_atlas+=1
    print('atlas DH',dh_atlas,'chordal',chordal_atlas)
    for i in range(args.random):
        n=R.randint(5,30); G=nx.Graph([(0,1)])
        for u in range(2,n):
            v=R.randrange(u);kind=R.randrange(3)
            N={v} if kind==0 else set(G[v]) | ({v} if kind==1 else set())
            G.add_edges_from((u,w) for w in N)
        count[check(G)]+=1
    print('DH random',sum(count.values()),'exceptional reducible',sum(v for (D,r,c),v in count.items() if c>1),'histogram',sorted(count.items()))
    for i in range(args.random//2):
        G=nx.Graph();G.add_node(0);bags=[{0}]
        for u in range(1,R.randint(5,30)):
            bag=R.choice(bags); S=set(R.sample(sorted(bag),R.randint(1,len(bag))))
            G.add_edges_from((u,v) for v in S);bags.append(S|{u})
        check(G,True)
    print('chordal random',args.random//2)
    for t in range(1,9):
        G=nx.complete_bipartite_graph(3,3);G.remove_edge(0,3)
        for i in [1,2,4,5]:nx.add_path(G,[i]+[(i,j) for j in range(t)])
        before=check(G)
        if t>=2:nx.add_path(G,[0]+[(0,j) for j in range(t-1)])
        after=check(G)
        assert before[2]==(1 if t==1 else 2) and after[2]==1
        print('arm length',t,'components',before[2],'with bridge witness',after[2])
    print('all checks passed')

if __name__=='__main__':main()
