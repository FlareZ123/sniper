#!/usr/bin/env python3
"""Independent exact regression for connected total domination equality.

Uses networkx. Classification uses block structure + a forest packing
algorithm; truth uses a separate exact open-neighborhood set-cover solver.
"""
from functools import lru_cache
from itertools import combinations
import random
import networkx as nx


def annihilation(G):
    m=G.number_of_edges()
    count=0
    for d in sorted(dict(G.degree()).values()):
        if m<d:
            break
        m-=d
        count+=1
    return count


def exact_gamma(G):
    H=nx.convert_node_labels_to_integers(G)
    n=len(H)
    ns=[tuple(H[v]) for v in range(n)]
    cov=[sum(1<<u for u in ns[v]) for v in range(n)]
    @lru_cache(None)
    def solve(rows):
        if not rows:
            return 0
        inds=[i for i in range(n) if (rows>>i)&1]
        v=min(inds,key=lambda i:(len(ns[i]),-sum((cov[j]&rows).bit_count() for j in ns[i])))
        cand={cov[j]&rows for j in ns[v]}
        return 1+min(solve(rows^c) for c in cand)
    if nx.is_bipartite(H):
        color=nx.bipartite.color(H)
        X=sum(1<<v for v in H if color[v])
        return solve(X)+solve(((1<<n)-1)^X)
    return solve((1<<n)-1)


def forest_pack(T, rows):
    rows=set(rows)
    H=nx.Graph()
    H.add_nodes_from(rows)
    H.add_edges_from((v,u) for v in rows for u in T[v])
    marked=set()
    result=0
    for comp in nx.connected_components(H):
        roots=comp-rows
        assert roots
        root=next(iter(roots))
        par={v:u for u,v in nx.dfs_edges(H.subgraph(comp),root)}
        for v in reversed(list(par)):
            if v in rows and v not in marked:
                result+=1
                marked.update(H[par[v]])
    return result


def tree_gamma(T):
    c=nx.bipartite.color(T)
    return sum(forest_pack(T,[v for v in T if c[v]==b]) for b in (0,1))


def theta_lengths(G):
    hi=[v for v in G if G.degree(v)!=2]
    if len(hi)!=2 or any(G.degree(v)!=3 for v in hi) or not nx.is_biconnected(G):
        return None
    u,v=hi
    ls=[]
    for w in G[u]:
        prev,cur,k=u,w,1
        while cur not in hi:
            nxt=next(z for z in G[cur] if z!=prev)
            prev,cur=cur,nxt
            k+=1
        if cur!=v:
            return None
        ls.append(k)
    return ls


def classification(G):
    n,m=len(G),G.number_of_edges()
    if nx.is_tree(G):
        return tree_gamma(G)==annihilation(G)+1
    if all(G.degree(v)==2 for v in G):
        return n%4!=0
    ls=theta_lengths(G)
    if ls is not None:
        return all(k%4==1 for k in ls)
    T=G.copy()
    for B in nx.biconnected_components(G):
        if len(B)==2:
            continue
        H=G.subgraph(B)
        if len(B)%4!=2 or any(H.degree(v)!=2 for v in B):
            return False
        attach=[(v,u) for v in B for u in G[v] if u not in B]
        if len(attach)!=1:
            return False
        v,_=attach[0]
        T.remove_edge(v,next(iter(H[v])))
    if not nx.is_tree(T):
        return False
    return tree_gamma(T)==annihilation(T)+1


def defect_criterion(G,x):
    T=G.copy();T.remove_node(x)
    assert nx.is_tree(T)
    if all(G.degree(v)==2 for v in G):
        return len(G)%4!=0
    if not nx.is_bipartite(G):
        return False
    S=set(G[x]);t=len(S)
    c=nx.bipartite.color(T);B={v for v in T if c[v]==c[next(iter(S))]};A=set(T)-B
    h=sum(T.degree(v)>1 for v in S)
    m=G.number_of_edges();l=sum(G.degree(v)==1 for v in G);b=sum(G.degree(v)==2 for v in G)
    if t not in (2,3) or h>1 or (m+l)%2!=1 or m>=l+2*b:
        return False
    r=forest_pack(T,A);s=forest_pack(T,B);N=len(T);L=sum(T.degree(v)==1 for v in T)
    d=N+L-2*(r+s)
    return d==2-h and all(forest_pack(T,A-set(T[y]))==r for y in S) and forest_pack(T,B-S)>=s-1


def theta(lengths):
    G=nx.Graph();G.add_nodes_from([0,1]);n=2
    for l in lengths:
        path=[0]+list(range(n,n+l-1))+[1]
        n+=l-1;nx.add_path(G,path)
    return G


def add_path(G,u,v,k):
    start=max(G.nodes)+1
    nx.add_path(G,[u]+list(range(start,start+k-1))+[v])


def gamma_tree(rng,steps):
    G=nx.path_graph(6);status=dict(enumerate('CABBAC'))
    for _ in range(steps):
        if rng.randrange(2):
            choices=[v for v in G if G.degree(v)==1 and status[v]=='C']
            labs='BBAC'
        else:
            choices=[v for v in G if status[v]=='B'];labs='BAC'
        v=rng.choice(choices);n=len(G)
        nx.add_path(G,[v]+list(range(n,n+len(labs))))
        status.update(zip(range(n,n+len(labs)),labs))
    return G


def close_paths(T,rng):
    G=T.copy();used=set();leaves=[v for v in T if T.degree(v)==1];rng.shuffle(leaves)
    for v in leaves:
        path=[v]
        for _ in range(5):
            cur=path[-1]
            cand=[z for z in T[cur] if z not in path]
            if len(cand)!=1:
                break
            path.append(cand[0])
        if len(path)==6 and T.degree(path[-1])==2 and not used.intersection(path):
            G.add_edge(path[0],path[-1]);used.update(path)
    return G


def main():
    rng=random.Random(51130)
    count=eq=0;apexcount=0
    def check(G):
        nonlocal count,eq
        truth=exact_gamma(G)==annihilation(G)+1
        pred=classification(G)
        assert truth==pred,(G.edges(),truth,pred)
        count+=1;eq+=truth
        return truth
    for G in nx.graph_atlas_g():
        if len(G)>=2 and nx.is_connected(G):
            check(G)
    print('atlas',count,eq,flush=True)
    for lengths in [(a,b,c) for a in range(1,10,2) for b in range(3,10,2) for c in range(b,10,2) if a+b+c<=23]:
        check(theta(lengths))
    for k in range(4,6):
        for l in (3,5):
            check(theta([l]*k))
    print('theta cumulative',count,eq,flush=True)
    for n in range(3,10):
        for T in nx.nonisomorphic_trees(n):
            c=nx.bipartite.color(T)
            for i in (0,1):
                side=[v for v in T if c[v]==i]
                for t in range(2,len(side)+1):
                    for S in combinations(side,t):
                        G=T.copy();G.add_edges_from((n,v) for v in S)
                        truth=check(G)
                        assert defect_criterion(G,n)==truth,(n,S,G.edges())
                        apexcount+=1
    print('apex cumulative',count,eq,'apex',apexcount,flush=True)
    for _ in range(400):
        T=gamma_tree(rng,rng.randrange(1,6));G=close_paths(T,rng)
        assert check(G)
    print('gamma closures cumulative',count,eq,flush=True)
    for _ in range(600):
        n=rng.randrange(5,20)
        G=nx.random_labeled_tree(n,seed=rng.randrange(1<<30)) if hasattr(nx,'random_labeled_tree') else nx.from_prufer_sequence([rng.randrange(n) for _ in range(n-2)])
        for _ in range(rng.randrange(1,5)):
            u,v=rng.sample(list(G),2)
            if not G.has_edge(u,v):
                G.add_edge(u,v)
        check(G)
    for _ in range(300):
        G=nx.cycle_graph(rng.choice((4,6,8,10)))
        for _ in range(rng.randrange(1,4)):
            u=rng.choice(list(G));v=rng.choice(list(G))
            if u==v:
                k=rng.choice((4,6));start=max(G.nodes)+1;nx.add_cycle(G,[u]+list(range(start,start+k-1)))
            elif rng.randrange(2):
                add_path(G,u,v,rng.choice((2,3,5)))
            else:
                start=max(G.nodes)+1;k=rng.choice((2,3,5));nx.add_path(G,[u]+list(range(start,start+k)))
        check(G)
    print('all cumulative',count,eq,flush=True)

if __name__=='__main__':
    main()
