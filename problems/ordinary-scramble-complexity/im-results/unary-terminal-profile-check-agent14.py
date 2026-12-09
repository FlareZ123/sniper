#!/usr/bin/env python3
"""Finite regression for unary high-terminal-connectivity profiles.
Uses exact cut/deletion enumeration, not an MSO model checker.
Run alongside two-terminal-budget-check-agent14.py or two_terminal_check.py (NetworkX 3.6.1).
"""
from collections import defaultdict, Counter
from itertools import combinations
from random import Random
import json, networkx as nx
from importlib.util import spec_from_file_location, module_from_spec
from pathlib import Path
source = Path(__file__).with_name('two-terminal-budget-check-agent14.py')
if not source.exists():
    source = Path(__file__).with_name('two_terminal_check.py')
spec = spec_from_file_location('terminal_oracle', source)
terminal_oracle = module_from_spec(spec)
spec.loader.exec_module(terminal_oracle)
graph, oracle, random_connected = (terminal_oracle.graph, terminal_oracle.oracle,
                                   terminal_oracle.random_connected)

def subsets(xs):
    xs=list(xs)
    for z in range(1<<len(xs)):
        yield frozenset(x for i,x in enumerate(xs) if z>>i&1)

def profile(W,p,r):
    T=frozenset(range(p));I=frozenset(W)-T
    # Every partition Q of terminals, with arbitrary interior placement.
    cuts={}
    for Q in subsets(T):
        rows=[]
        for U in subsets(I):
            X=Q|U
            c=sum(d['w'] for u,v,d in W.edges(data=True) if (u in X)!=(v in X))
            rows.append((X,c))
        cuts[Q]=rows
    qs=list(cuts)
    mu=tuple(min(r,min(c for X,c in cuts[Q])) for Q in qs)
    if any(v<min(p,r) for Q,v in zip(qs,mu) if Q and Q!=T): return None
    profiles=[]
    for h in range(p):
        vectors=set()
        for H in combinations(sorted(I),h):
            H=frozenset(H);row=[]
            for S in qs:
                if not S:continue
                comps=list(nx.connected_components(W.subgraph(set(W)-(T-S)-H)))
                rooted=[frozenset(C) for C in comps if C&S]
                part=tuple(sorted(tuple(sorted(C&S)) for C in rooted))
                trace=frozenset().union(*rooted)
                assert S<=trace and trace&T==S
                vals=tuple(min([r]+[c for X,c in cuts[Q] if trace<=X]) for Q in qs if S<=Q)
                row.append((part,vals))
            vectors.add(tuple(row))
        profiles.append(frozenset(vectors))
    return mu,tuple(profiles)

def glue(A,W,p):
    n,edges=A; mp={v:v if v<p else n+v-p for v in W}
    return n+len(W)-p,edges+[(mp[u],mp[v],d['w']) for u,v,d in W.edges(data=True)]

def context(rng,p,h,r):
    n=max(p,h)+rng.randrange(2);prob=rng.choice([.08,.22,.5,.75]);edges=[]
    for u,v in combinations(range(n),2):
        if rng.random()<prob:edges.append((u,v,rng.choice([1,1,1,2,3])))
    for _ in range(rng.randrange(h-r+1)):
        u,v=rng.sample(range(n),2);edges.append((u,v,0))
    R=list(range(n)) if rng.random()<.7 else rng.sample(range(n),h)
    return (n,edges),R

def extend_twins(W,p,rng,count):
    # Add interior twins of some existing nonterminal, or common neighbors.
    G=W.copy()
    for _ in range(count):
        if len(G)>p and rng.random()<.5:
            x=rng.choice(sorted(set(G)-set(range(p))));neigh=[(v,G[x][v]['w']) for v in G[x]]
        else:
            neigh=[(v,rng.choice([1,2,3])) for v in rng.sample(list(G),rng.randrange(1,len(G)+1))]
        v=len(G);G.add_node(v);G.add_weighted_edges_from(((v,u,w) for u,w in neigh),weight='w')
    return G

def run():
    rng=Random(141550);stats=Counter();groups=defaultdict(list);table={}
    def add(W,p,r):
        P=profile(W,p,r)
        stats['candidate_regions']+=1
        if P is None:return
        stats['high_connectivity_regions']+=1;key=(p,r,P)
        if key not in table or len(W)<len(table[key]):table[key]=W
        if len(groups[key])<8:groups[key].append(W)
    # Exhaustive unweighted small graphs, including low-cut rejections.
    for n in range(3,6):
        es=list(combinations(range(n),2))
        for z in range(1<<len(es)):
            W=graph(n,[(u,v,1) for i,(u,v) in enumerate(es) if z>>i&1])
            if not nx.is_connected(W):continue
            for p in range(2,min(4,n)+1):
                for r in (3,4):add(W,p,r)
    # Capacitated examples with fragile terminal vertex connectivity,
    # common-neighbor stars and repeated profiles at different orders.
    for i in range(350):
        p=rng.choice([2,3,4]);r=rng.choice([p,p+1,p+2]);n=rng.randrange(p,min(p+4,8))
        W=random_connected(n,rng,(1,1,2,3,p,p+1))
        add(W,p,r)
        if i%2==0:add(extend_twins(W,p,rng,1),p,r)
    for p in (2,3,4,5):
        for r in (p,p+1):
            for n in range(p+1,p+4):
                # Stars with central bottleneck in vertex connectivity but
                # all terminal pair edge connectivity at least p.
                W=graph(n,[(v,p,p) for v in range(p)]+[(p,v,r) for v in range(p+1,n)])
                add(W,p,r)
    keys=[key for key,gs in groups.items() if len(gs)>1]
    strict=[key for key in keys if any(len(W)>len(table[key]) for W in groups[key])]
    for i in range(420):
        key=rng.choice(strict if strict and i%2==0 else keys);p,r,_=key
        W=rng.choice(groups[key]);R=table[key]
        h=max(p,r)+rng.randrange(2);A,protected=context(rng,p,h,r)
        n,e=glue(A,W,p);nn,ee=glue(A,R,p)
        a=oracle(n,e,h,r,protected);b=oracle(nn,ee,h,r,protected)
        assert a==b,(p,r,h,A,list(W.edges(data=True)),list(R.edges(data=True)),a,b)
        stats['comparisons']+=1;stats['YES' if a else 'NO']+=1;stats['strict_reductions']+=len(R)<len(W)
        stats['zero_contexts']+=any(w==0 for _,_,w in A[1]);stats[f'p={p}']+=1
    print(json.dumps({'profiles':len(table),'matching_buckets':len(keys),'strict_buckets':len(strict),'stats':dict(stats)},sort_keys=True,indent=2))
if __name__=='__main__':run()
