#!/usr/bin/env python3
"""Check the finite exceptional-core criterion against direct maximal ZIr tests."""
from collections import Counter, deque
from random import Random
import networkx as nx

def closure(adj, S):
    blue=set(S)
    cnt=[sum(v not in blue for v in ns) for ns in adj]
    q=deque(u for u in blue if cnt[u]==1)
    while q:
        u=q.popleft()
        if cnt[u]!=1: continue
        v=next(v for v in adj[u] if v not in blue)
        blue.add(v)
        for w in adj[v]:
            cnt[w]-=1
            if w in blue and cnt[w]==1: q.append(w)
        if cnt[v]==1: q.append(v)
    return blue

def is_maximal(adj,S,C=None,Cs=None):
    S=set(S)
    C=closure(adj,S) if C is None else C
    Cs={s:closure(adj,S-{s}) for s in S} if Cs is None else Cs
    if any(s in Cs[s] for s in S): return False
    return all(any(s in closure(adj,Cs[s]|{v}) for s in S)
               for v in set(range(len(adj)))-C)

def compact(adj,S):
    S=set(S); k=len(S)
    C=closure(adj,S); Cs={s:closure(adj,S-{s}) for s in S}
    if any(s in Cs[s] for s in S): return False,Counter({'nonir':1})
    V=set(range(len(adj))); B=V-C
    P={v for v in C if adj[v]&B}
    assert len(P)<=k
    X=set().union(*(adj[u]&B for u in P if len(adj[u]&B)==2))
    if any(len(adj[v]&B)>1 for v in B-X):
        return False,Counter({'residual_reject':1})
    threshold=4*k+3
    low={u for u in P|X if len(adj[u]&B)<=threshold}
    R=X|set().union(*(adj[u]&B for u in low))
    R|=set().union(*(adj[v]&(B-X) for v in R-X))
    assert len(R)<=24*k*k+22*k
    M={(s,u):s in closure(adj,Cs[s]|{u}) for s in S for u in P|X}
    counts=Counter({'ir':1,'core_vertices':len(R),'outer_vertices':len(B-R)})
    ok=True
    for v in R:
        if not any(s in closure(adj,Cs[s]|{v}) for s in S): ok=False
    def missing(s,v): return adj[v]&(C-Cs[s])
    for v in B-R:
        ns=adj[v]&B
        if not ns:
            counts['outer_isolate']+=1
            good=any(len(missing(s,v))==1 and M[s,next(iter(missing(s,v)))] for s in S)
        else:
            assert len(ns)==1
            u=next(iter(ns))
            if u in X:
                counts['outer_X_leaf']+=1
                good=any(not missing(s,v) and M[s,u] for s in S)
            else:
                assert u not in R
                counts['outer_pair']+=1
                good=any(not missing(s,v) and len(missing(s,u))==1 and M[s,next(iter(missing(s,u)))] for s in S)
        true=any(s in closure(adj,Cs[s]|{v}) for s in S)
        assert good==true,(v,S,P,X,R,good,true)
        ok &= good
        counts['outer_spoils' if good else 'outer_fails']+=1
    return ok,counts

def check(G,S):
    adj=[set(G[v]) for v in range(len(G))]
    ans,counts=compact(adj,S)
    assert ans==is_maximal(adj,S),(list(G.edges()),S,ans)
    return counts

def targeted(rng):
    for k in range(1,9):
        for rep in range(10):
            m=12*k+20
            G=nx.Graph(); G.add_nodes_from(range(k+m)); S=set(range(k))
            for v in range(k,k+m):
                ns={i for i in S if rng.random()<.5}
                if rep%2 and not ns: ns={rng.randrange(k)}
                G.add_edges_from((v,i) for i in ns)
            if rep%3==0:
                for i in range(k,k+m-1,2): G.add_edge(i,i+1)
            yield G,S
    for rep in range(100):
        m=20+rep%30
        G=nx.Graph(); G.add_nodes_from(range(4+2*m))
        G.add_edges_from([(0,2),(0,3),(1,3)])
        for v in range(4,4+m):
            G.add_edge(2,v)
            if rep%4==0 and rng.random()<.15: G.add_edge(1,v)
        for v in range(4+m,4+2*m):
            G.add_edge(1,v)
            if rep%5==0 and rng.random()<.1: G.remove_edge(1,v)
        if rep%7==0: G.add_edge(2,3)
        if rep%11==0: G.add_edge(0,1)
        yield G,{0,1}
    for rep in range(80):
        k=2+rep%5; m=20+rep%20
        G=nx.Graph(); G.add_nodes_from(range(k+2*m))
        for j in range(m):
            v=k+2*j; u=v+1; G.add_edge(v,u)
            a=j%k; b=(j+1)%k; G.add_edge(v,a); G.add_edge(u,b)
            if rep%2 and j==0: G.add_edge(v,b)
        yield G,set(range(k))

def main():
    c=Counter(); n=0
    for G in nx.graph_atlas_g():
        for mask in range(1<<len(G)):
            c.update(check(G,{v for v in G if mask>>v&1})); n+=1
    print('atlas candidate sets',n,dict(c),flush=True)
    rng=Random(20261202); d=Counter(); m=0
    for G,S in targeted(rng):
        d.update(check(G,S)); m+=1
    print('targeted large',m,dict(d),flush=True)
    print('PASS')
if __name__=='__main__': main()
