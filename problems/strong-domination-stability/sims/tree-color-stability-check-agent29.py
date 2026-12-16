#!/usr/bin/env python3
"""Three-state local characterization of strong-domination-stable trees."""
from collections import Counter
from functools import lru_cache
from itertools import combinations, combinations_with_replacement
import argparse, random

N, S, D = range(3)  # needy, selectable without need, excluded


def local_profile(adj):
    n=len(adj)
    deg=list(map(len,adj))
    @lru_cache(None)
    def message(u,v):
        children=[(deg[w],message(w,u)) for w in adj[u] if w!=v]
        if any(t==N and a<=deg[u] for a,t in children): return S
        if any(t!=D and a>=deg[u] for a,t in children): return D
        return N
    def charge(v):
        k=sum(message(u,v)==N and deg[u]<=deg[v] for u in adj[v])
        p=any(message(u,v)!=D and deg[u]>=deg[v] for u in adj[v])
        return 1-k-int(k==0 and p)
    def loss(u,v):
        t=[(deg[w],message(w,u)) for w in adj[u] if w!=v]
        r=sum(a==deg[u] and x==N for a,x in t)
        lower=any(a<deg[u] and x==N for a,x in t)
        near=any(a==deg[u]-1 and x!=D for a,x in t)
        return r-int(r>0 and not lower)-int(message(u,v)==N and near)
    return [sum(loss(u,v) for u in adj[v])-charge(v) for v in range(n)]


def exact_dp(adj, deleted=-1):
    """Independent exact labelled domination DP, explicit root states."""
    n=len(adj)
    deg=[sum(w!=deleted for w in adj[v]) for v in range(n)]
    seen={deleted}
    inf=n+1
    def visit(u,p):
        seen.add(u)
        ch=[(v,visit(v,u)) for v in adj[u] if v!=p and v!=deleted]
        selected=1
        no_root=0
        root_dominated=inf
        for v,(a,b,c) in ch:
            selected+=min(a,b,c) if deg[u]>=deg[v] else min(a,b)
            b0=min(a,b)
            new_dom=root_dominated+b0
            if deg[v]>=deg[u]: new_dom=min(new_dom,no_root+a)
            no_root+=b0
            root_dominated=new_dom
        return selected,root_dominated,no_root
    result=0
    for u in range(n):
        if u not in seen:
            a,b,_=visit(u,-1)
            result+=min(a,b)
    return result


def brute(adj,deleted=-1):
    n=len(adj)
    active=[v for v in range(n) if v!=deleted]
    deg=[sum(w!=deleted for w in adj[v]) for v in range(n)]
    universe=sum(1<<v for v in active)
    covers={v:(1<<v)|sum(1<<w for w in adj[v] if w!=deleted and deg[v]>=deg[w]) for v in active}
    for k in range(len(active)+1):
        for s in combinations(active,k):
            c=0
            for u in s:c|=covers[u]
            if c==universe:return k
    raise AssertionError('no cover')


def check(adj, brute_check=False):
    g=exact_dp(adj)
    vals=local_profile(adj)
    true=[exact_dp(adj,v)-g for v in range(len(adj))]
    assert vals==true,(adj,vals,true)
    if brute_check:
        assert g==brute(adj)
        assert vals==[brute(adj,v)-g for v in range(len(adj))]
    return all(x==0 for x in vals)


def main():
    p=argparse.ArgumentParser();p.add_argument('--max-n',type=int,default=15);p.add_argument('--random',type=int,default=500);args=p.parse_args()
    import networkx as nx
    counts=[];profiles=0;brutes=0;maxdeg=0;maxdeg_example=None
    for n in range(1,args.max_n+1):
        total=stable=0;dist=Counter()
        it=[nx.empty_graph(1)] if n==1 else nx.nonisomorphic_trees(n)
        for T in it:
            adj=[list(T.neighbors(i)) for i in range(n)]
            total+=1; profiles+=n
            stable_now=check(adj,n<=9)
            if n<=9:brutes+=n+1
            if stable_now:
                stable+=1;d=max(map(len,adj));dist[d]+=1
                if d>maxdeg: maxdeg=d;maxdeg_example=adj
        counts.append([n,total,stable,dict(sorted(dist.items()))]); print(counts[-1],flush=True)
    rng=random.Random(29122026)
    rand_stable=0;rand_profiles=0
    for _ in range(args.random):
        n=rng.randrange(2,61)
        T=nx.from_prufer_sequence([rng.randrange(n) for _ in range(n-2)])
        adj=[list(T.neighbors(i)) for i in range(n)]
        rand_stable+=check(adj,n<=9);rand_profiles+=n
    print('census profiles',profiles,'direct brute optima',brutes,'random profiles',rand_profiles,'random stable',rand_stable,flush=True)
    print('maximum stable degree',maxdeg,'example',maxdeg_example,flush=True)
    # Complete spider classification, all sorted arm lengths in the stated box.
    spider_cases=spider_stable=0
    for d in range(3,9):
        for arms in combinations_with_replacement(range(1,9),d):
            T=nx.Graph();T.add_node(0);j=1
            for ell in arms:
                prev=0
                for _ in range(ell):T.add_edge(prev,j);prev=j;j+=1
            adj=[list(T.neighbors(i)) for i in range(j)]
            pred=arms.count(1)==1 and all(ell==1 or ell%3==0 for ell in arms)
            actual=all(x==0 for x in local_profile(adj))
            assert actual==pred,(arms,actual,pred)
            spider_cases+=1;spider_stable+=actual
    print('spider cases',spider_cases,'stable',spider_stable,flush=True)
    # Compare stability under three-subdivision of every eligible chain in
    # the complete small-tree census, plus random longer subdivided trees.
    period_cases=period_stable=0
    def compare_chains(T):
        nonlocal period_cases,period_stable
        n=len(T);orig=all(x==0 for x in local_profile([list(T.neighbors(i)) for i in range(n)]))
        for u in T:
            if T.degree(u)==2:continue
            for v in T.neighbors(u):
                chain=[u,v]
                while T.degree(chain[-1])==2:
                    a,b=T.neighbors(chain[-1]);chain.append(b if a==chain[-2] else a)
                if chain[-1]<u or len(chain)-2<5:continue
                H=T.copy();a,b=chain[1:3];H.remove_edge(a,b);H.add_edges_from([(a,n),(n,n+1),(n+1,n+2),(n+2,b)])
                new=all(x==0 for x in local_profile([list(H.neighbors(i)) for i in range(n+3)]))
                assert orig==new,(chain,list(T.edges()))
                period_cases+=1;period_stable+=orig
    for n in range(7,min(args.max_n,14)+1):
        for T in nx.nonisomorphic_trees(n):compare_chains(T)
    for _ in range(300):
        n=rng.randrange(2,15);T=nx.from_prufer_sequence([rng.randrange(n) for _ in range(n-2)])
        edges=list(T.edges());j=n
        for a,b in edges:
            k=rng.randrange(0,12)
            if not k:continue
            T.remove_edge(a,b);p=a
            for _ in range(k):T.add_edge(p,j);p=j;j+=1
            T.add_edge(p,b)
        compare_chains(T)
    print('period-three comparisons',period_cases,'stable pairs',period_stable,flush=True)

if __name__=='__main__':main()
