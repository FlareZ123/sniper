#!/usr/bin/env python3
"""Generate C++ compressed tests and check their criterion against actual closure.
Run: g++ -O3 -std=c++17 zir_blowup_hall_agent6.cpp -o check
     python zir_blowup_hall_replay_agent6.py --inputs | ./check
     python zir_blowup_hall_replay_agent6.py
"""
import argparse
import itertools
import random
import networkx as nx

def mask(xs):return sum(1<<v for v in xs)

def bits(x):
    while x:
        b=x&-x;yield b.bit_length()-1;x^=b


def adjacency(g):return tuple(mask(g[v]) for v in range(len(g)))


def matched_cliques(m):
    g=nx.Graph();g.add_nodes_from(range(2*m+2))
    for vs in (range(m),range(m,2*m+2)):
        g.add_edges_from(itertools.combinations(vs,2))
    g.add_edges_from((i,m+i) for i in range(m))
    return g


def input_cases():
    rng=random.Random(926043)
    yield from nx.graph_atlas_g()
    for n in range(8,12):
        for i in range(100 if n<11 else 20):
            yield nx.gnp_random_graph(n,rng.uniform(.15,.85),seed=rng)
    for m in range(2,6):yield matched_cliques(m)


def blowup(g,ts):
    groups=[];n=0
    for t in ts:groups.append(tuple(range(n,n+t)));n+=t
    adj=[0]*n
    for i,grp in enumerate(groups):
        for v in grp:adj[v]=mask(w for j in g[i] for w in groups[j])
    return tuple(adj),groups


def closure(adj,blue):
    allv=(1<<len(adj))-1
    while True:
        new=0
        for v in bits(blue):
            w=adj[v]&(allv^blue)
            if w and not w&(w-1):new|=w
        if not new:return blue
        blue|=new


def actual_zir(adj,S):return all(not closure(adj,S^(1<<v))&(1<<v) for v in bits(S))


def maximal(adj,S):return actual_zir(adj,S) and all(not actual_zir(adj,S|(1<<v)) for v in range(len(adj)) if not S&(1<<v))


def compressed_zir(g,ts,counts):
    E={i for i,s in enumerate(counts) if not s}
    A={i for i,s in enumerate(counts) if 0<s<=ts[i]-2}
    B={i for i,s in enumerate(counts) if s==ts[i]-1}
    C={i for i,s in enumerate(counts) if s==ts[i]}
    R={i for i in g if i not in E and not set(g[i])&(E|A)}
    for c in C:
        allowed=B|{c}
        while True:
            singles=set().union(*(set(g[i])&allowed for i in R if len(set(g[i])&allowed)==1))
            if not singles:break
            allowed-=singles
        if c not in allowed:return False
    return True


def check(g,ts,counts):
    adj,groups=blowup(g,ts)
    S=mask(v for grp,s in zip(groups,counts) for v in grp[:s])
    z=actual_zir(adj,S)
    assert z==compressed_zir(g,ts,counts),(list(g.edges),ts,counts)
    m=z and not any(compressed_zir(g,ts,counts[:i]+(s+1,)+counts[i+1:]) for i,s in enumerate(counts) if s<ts[i])
    assert m==maximal(adj,S)
    if m:
        E={i for i,s in enumerate(counts) if not s}
        U={i for i in g if i not in E and not set(g[i])&E}
        assert sum(t-s for t,s in zip(ts,counts) if s)<=len(U)
    return m


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--inputs',action='store_true');args=ap.parse_args()
    if args.inputs:
        for g in input_cases():
            if len(g)>=2 and min(dict(g.degree()).values())>=1:print(len(g),*adjacency(g))
        return
    rng=random.Random(926044);cases=0;maxima=0
    for g in nx.graph_atlas_g():
        if not 2<=len(g)<=4 or min(dict(g.degree()).values())<1:continue
        ts=tuple(rng.randrange(3,6) for _ in g)
        for counts in itertools.product(*(range(t+1) for t in ts)):
            maxima+=check(g,ts,counts);cases+=1
    for _ in range(500):
        n=rng.randrange(2,10);g=nx.gnp_random_graph(n,rng.uniform(.2,.8),seed=rng)
        ts=tuple(rng.randrange(3,8) for _ in g);counts=tuple(rng.randrange(t+1) for t in ts)
        maxima+=check(g,ts,counts);cases+=1
    print('actual heterogeneous blowup comparisons',cases,'maximal',maxima,'PASS')
    for t in range(3,9):
        m=t+1;g=matched_cliques(m);ts=(t,)*len(g)
        counts=(t,)*m+(t-1,)*m+(0,t)
        adj,groups=blowup(g,ts)
        S=mask(v for grp,s in zip(groups,counts) for v in grp[:s])
        assert maximal(adj,S)
        assert S.bit_count()==2*m*t+t-m<2*m*t
        print('counterexample t',t,'m',m,'order',len(adj),'size',S.bit_count(),'full-complement',2*m*t,'PASS')

if __name__=='__main__':main()
