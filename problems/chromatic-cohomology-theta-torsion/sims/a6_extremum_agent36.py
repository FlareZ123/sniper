#!/usr/bin/env python3
"""Exact GF(2) checks for cycle-rank symmetrization and A6 cap theorem."""
from itertools import combinations
from math import comb
from random import Random
from a4_square_rank_agent36 import rank, pairs, graph_from_mask, multipartite


def data(n, E):
    cl = [[()] , [(v,) for v in range(n)]]
    for k in range(2, 7):
        cl.append([c + (v,) for c in cl[-1] for v in range(c[-1]+1,n)
                   if all((u,v) in E for u in c)])
    z = [0]*6
    for k in range(1,6):
        idx = {c:i for i,c in enumerate(cl[k])}
        cols = [sum(1<<idx[c[:i]+c[i+1:]] for i in range(k+1)) for c in cl[k+1]]
        z[k] = len(cols)-rank(cols)
    k4, k5 = len(cl[4]), len(cl[5])
    return (n-3)*k4-k5+z[3], z[3]-k5, z, max(i for i,c in enumerate(cl) if c)


def turan(n, r):
    r=min(n,r)
    return multipartite([n//r + (i<n%r) for i in range(r)])


def clone(n,E,u,v):
    assert tuple(sorted((u,v))) not in E
    return {e for e in E if v not in e} | {tuple(sorted((v,w))) for w in range(n)
            if w!=v and tuple(sorted((u,w))) in E}


def main():
    import networkx as nx
    atlascnt=0; symcnt=0; edgecnt=0
    for g in nx.graph_atlas_g():
        n=len(g)
        if n<1: continue
        E={tuple(sorted(e)) for e in g.edges()}
        b,c,z,_=data(n,E)
        r=nx.graph_clique_number(g) if hasattr(nx,'graph_clique_number') else max(map(len,nx.find_cliques(g)))
        cap=data(n,turan(n,r))[0]
        assert b<=cap,(n,E,b,cap)
        if r>=4 and b==cap:
            h=nx.Graph();h.add_nodes_from(range(n));h.add_edges_from(turan(n,r))
            assert nx.is_isomorphic(g,h),(n,E,r,b)
        if n>=4:
            assert c<=data(n,turan(n,4))[1]
        assert c>=-comb(n-1,5)
        for u,v in set(pairs(n))-E:
            bu,_,zu,_=data(n,clone(n,E,u,v))
            bv,_,zv,_=data(n,clone(n,E,v,u))
            assert 2*b<=bu+bv,(n,E,u,v)
            assert all(2*z[k]<=zu[k]+zv[k] for k in range(1,6))
            be,_,_,_=data(n,E|{(u,v)})
            assert b<=be
            symcnt+=1;edgecnt+=1
        atlascnt+=1
    rng=Random(360613);rcnt=0
    for _ in range(600):
        n=rng.randrange(4,17);p=rng.random()
        E={e for e in pairs(n) if rng.random()<p}
        b,c,z,_=data(n,E)
        g=nx.Graph();g.add_nodes_from(range(n));g.add_edges_from(E)
        r=max(map(len,nx.find_cliques(g)))
        assert b<=data(n,turan(n,r))[0]
        assert -comb(n-1,5)<=c<=data(n,turan(n,4))[1]
        nonedges=list(set(pairs(n))-E)
        if nonedges:
            u,v=rng.choice(nonedges)
            bu,_,zu,_=data(n,clone(n,E,u,v))
            bv,_,zv,_=data(n,clone(n,E,v,u))
            assert 2*b<=bu+bv
            assert all(2*z[k]<=zu[k]+zv[k] for k in range(1,6))
            rcnt+=1
    print(f'PASS atlas={atlascnt} exact_symmetrizations={symcnt} edge_additions={edgecnt} seeded=600 seeded_symmetrizations={rcnt}')

if __name__=='__main__':main()
