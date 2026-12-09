#!/usr/bin/env python3
"""Finite diagnostics for the higher-minimum-degree high-girth construction.
The separator-switch counting and asymptotic detection theorems are analytic.
Uses graph utilities in hamiltonian_girth_agent72.py; no external packages.
"""
from random import Random
from hamiltonian_girth_agent72 import Graph, distance_ball, shortest_bad_edge


def repair(G, cutoff, bound, rng, bipartite):
    switches = 0
    last = 0
    while True:
        adj = G.adjacency()
        length, e = shortest_bad_edge(G, adj, cutoff, kinds='R')
        if e is None:
            break
        assert length >= last
        last = length
        a, b, _ = G.edges[e]
        near = distance_ball(adj, (a, b), cutoff-1)
        assert len(near) <= bound
        candidates = [i for i,(c,d,k) in enumerate(G.edges)
                      if k=='R' and c not in near and d not in near]
        assert candidates
        f = rng.choice(candidates)
        c, d, _ = G.edges[f]
        G.edges[e] = (a, d if bipartite else c, 'R')
        G.edges[f] = (c if bipartite else b, b if bipartite else d, 'R')
        switches += 1
    assert shortest_bad_edge(G, G.adjacency(), cutoff, kinds='PRB') == (None,None)
    return switches


def construct(D,s,j,g,seed):
    x = (s*j+D-s-1)//(D-s)
    y = x+j
    L = max(3,(g+1)//2)
    B = 2*sum((D-1)**i for i in range(L-1))
    ell = 2*((g-1)//2)
    Bg = 2*sum((D-1)**i for i in range(ell))
    assert x >= max(s,L) and j > (D-2)*B
    rng = Random(seed)
    es = [(u,(u+1)%x,'P') for u in range(x)]
    q,r = divmod(2*j,x)
    stubs = [u for u in range(x) for _ in range(q+(u<r))]
    assert len(stubs)==2*j and q+(r>0)<=min(D-2,j)
    es += [(stubs[i],stubs[i+j],'R') for i in range(j)]
    base = Graph(x,es)
    a = repair(base,L-1,B,rng,False)
    deg = [len(row) for row in base.adjacency()]
    assert all(2<=d<=D for d in deg) and len(base.edges)==y
    assert base.edges[:x]==[(u,(u+1)%x,'P') for u in range(x)]
    es = [(u,x+i,'B') for i,(u,v,k) in enumerate(base.edges)]
    es += [(v,x+i,'B') for i,(u,v,k) in enumerate(base.edges)]
    q,r = divmod(s*y,x)
    targets = [q+(u<r) for u in range(x)]
    if s>=3:
        assert min(targets)>=max(deg) and max(targets)<=D
        aa=[u for u in range(x) for _ in range(targets[u]-deg[u])]
        bb=[v for v in range(x,x+y) for _ in range(s-2)]
        assert len(aa)==len(bb)==(s-2)*y and len(aa)>(D-2)*Bg
        rng.shuffle(aa); rng.shuffle(bb)
        es += [(u,v,'R') for u,v in zip(aa,bb)]
    else:
        targets=deg
    G=Graph(x+y,es)
    b=repair(G,ell,Bg,rng,True)
    adj=G.adjacency()
    assert [len(row) for row in adj[:x]]==targets
    assert all(s<=d<=D for d in targets)
    assert all(len(row)==s for row in adj[x:])
    assert all(u<x<=v for u,v,k in G.edges)
    assert len(G.edges)==s*y and G.n==j+2*x
    assert len({(u,v) for u,v,k in G.edges})==len(G.edges)
    return a,b,G.n


def main():
    cases=0; base=0; final=0; largest=0
    for D,s,g in [(4,3,4),(4,3,6),(4,3,8),(5,3,6),(5,4,6),
                  (6,3,4),(6,4,4),(6,5,4),(7,3,4),(8,5,4)]:
        L=max(3,(g+1)//2)
        ell=2*((g-1)//2)
        j=max((D-2)*2*sum((D-1)**i for i in range(L-1)),
              (D-2)*2*sum((D-1)**i for i in range(ell)))+1
        for i in range(2):
            a,b,n=construct(D,s,j+i,g,2026+i)
            cases+=1; base+=a; final+=b; largest=max(largest,n)
            print('PASS',D,s,j+i,g,a,b,n,flush=True)
    print('total',cases,'base switches',base,'final switches',final,'largest order',largest)


if __name__=='__main__':
    main()
