#!/usr/bin/env python3
"""Finite diagnostics for the analytic equality classification; networkx >=2.8."""
from collections import Counter
from functools import lru_cache
import random
import networkx as nx

def first_zero(G):
    ds=sorted(dict(G.degree()).values(),reverse=True)
    k=0
    while ds and ds[-1]>0:
        d=ds.pop(0)
        for i in range(d): ds[i]-=1
        ds.sort(reverse=True)
        k+=1
    return k

def gamma_t(G):
    # Exact transversal of open neighborhoods. Pick an uncovered minimum-size
    # neighborhood, branch over all its vertices; memoize remaining constraints.
    G=nx.convert_node_labels_to_integers(G)
    n=len(G)
    edges={sum(1<<w for w in G.neighbors(v)) for v in G}
    # Supersets of other neighborhood constraints can be removed.
    es=sorted(edges,key=lambda m:(m.bit_count(),m))
    red=[]
    for e in es:
        if not any((d&e)==d for d in red): red.append(e)
    @lru_cache(None)
    def go(E):
        if not E:return 0
        e=E[0]
        return 1+min(go(tuple(d for d in E if not (d&b))) for b in (1<<j for j in range(n) if e>>j&1))
    return go(tuple(red))

def classification(G,k):
    if len(G)==3 and G.number_of_edges()==3:return k==2
    if not nx.is_tree(G):return False
    hubs=[v for v in G if G.degree(v)>=3]
    if len(hubs)!=1:return False
    u=hubs[0];arms=[]
    for v in G.neighbors(u):
        prev=u;length=1
        while G.degree(v)>1:
            nxt=next(w for w in G.neighbors(v) if w!=prev)
            prev,v=v,nxt;length+=1
        arms.append(length)
    a,b,c=(arms.count(i) for i in (1,2,3))
    return max(arms)<=3 and a+b>=1 and (c-a==3*k-4 or (k%2==1 and c-a==3*k-5))

def check(G, exact_nu=True):
    if len(G)<=2 or not nx.is_connected(G):return None
    k=first_zero(G)
    if k==1:return None
    g=gamma_t(G)
    if exact_nu:
        nu=len(nx.max_weight_matching(nx.complement(G),maxcardinality=True))
    else:
        assert nx.is_tree(G) and max(dict(G.degree()).values())<len(G)-1
        nu=len(G)//2 # standard nonstar-tree complement matching formula
    bound=max(1,(3*(k-1)+1)//2)
    assert g-nu<=bound,(G.edges(),k,g,nu)
    pred=classification(G,k)
    assert pred==(g-nu==bound),(G.edges(),k,g,nu,pred)
    return bool(pred)

def main():
    groups={}
    stats=Counter()
    for G in nx.graph_atlas_g():
        r=check(G)
        if r is not None:stats['checked']+=1;stats['equality']+=r
    groups['atlas']=dict(stats)
    stats=Counter()
    for n in range(3,17):
        local=Counter()
        for G in nx.nonisomorphic_trees(n):
            r=check(G,False)
            if r is not None:local['checked']+=1;local['equality']+=r
        print('trees',n,dict(local),flush=True);stats.update(local)
    groups['trees']=dict(stats)
    stats=Counter();rng=random.Random(28741)
    for n in range(8,23):
        for _ in range(100):
            # Begin with a random labeled tree; add random edges, preserving connectivity.
            if hasattr(nx,'random_labeled_tree'):G=nx.random_labeled_tree(n,seed=rng.randrange(2**32))
            else:G=nx.random_tree(n,seed=rng.randrange(2**32))
            for i in range(rng.randrange(n)):
                u,v=rng.sample(range(n),2);G.add_edge(u,v)
            r=check(G)
            if r is not None:stats['checked']+=1;stats['equality']+=r
    groups['random-connected']=dict(stats)
    stats=Counter()
    for a in range(0,8):
        for b in range(0,8):
            for c in range(0,12):
                if a+b+c<3:continue
                G=nx.Graph();G.add_node(0);v=0
                for length in [1]*a+[2]*b+[3]*c:
                    p=0
                    for _ in range(length):
                        v+=1;G.add_edge(p,v);p=v
                r=check(G,False)
                if r is not None:stats['checked']+=1;stats['equality']+=r
    groups['spiders']=dict(stats)
    print(groups);print('ALL PASS')
if __name__=='__main__':main()
