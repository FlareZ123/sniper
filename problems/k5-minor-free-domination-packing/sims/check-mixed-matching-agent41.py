#!/usr/bin/env python3
"""Finite diagnostics for the matching-decomposition bounds; proof is analytic."""
from functools import lru_cache
import random
import networkx as nx
# Import the oracle from the preceding proof's replay.
from importlib.util import spec_from_file_location,module_from_spec
from pathlib import Path
spec=spec_from_file_location("oracle",Path(__file__).with_name("verify-additive-girth-agent41.py"))
mod=module_from_spec(spec);spec.loader.exec_module(mod)
oracle,subdiv=mod.oracle,mod.subdiv

def alpha(g):
    n=len(g); v=list(g); ids={u:i for i,u in enumerate(v)}
    N=[(1<<i)|sum(1<<ids[w] for w in g[u]) for i,u in enumerate(v)]
    @lru_cache(None)
    def go(S):
        if not S:return 0
        i=(S&-S).bit_length()-1
        return max(go(S&~(1<<i)),1+go(S&~N[i]))
    return go((1<<n)-1)

def induced_matching(g):
    es=list(g.edges()); h=nx.empty_graph(len(es))
    for i,(a,b) in enumerate(es):
        for j,(c,d) in enumerate(es[:i]):
            if len({a,b,c,d})<4 or any(g.has_edge(x,y) for x in (a,b) for y in (c,d)):
                h.add_edge(i,j)
    return alpha(h)

def bases():
    for g in nx.graph_atlas_g():
        if len(g) and not any(nx.triangles(g).values()) and nx.check_planarity(g)[0]:
            yield g
    rng=random.Random(4112026)
    for k in range(150):
        n=rng.randrange(4,11); g=nx.complete_graph(4)
        triangles=[tuple(t) for t in ((0,1,2),(0,1,3),(0,2,3),(1,2,3))]
        for v in range(4,n):
            a,b,c=rng.choice(triangles);g.add_edges_from(((v,a),(v,b),(v,c)))
            triangles.extend(((v,a,b),(v,a,c),(v,b,c)))
        while any(nx.triangles(g).values()):
            t=next(t for t in nx.enumerate_all_cliques(g) if len(t)==3)
            g.remove_edge(*rng.choice([(t[0],t[1]),(t[0],t[2]),(t[1],t[2])]))
        yield g
    yield nx.complete_bipartite_graph(3,3)

def main():
    rng=random.Random(4112026);count=side=full=0;worst=(0,1); witness=None
    for g in bases():
        n=len(g);assert 3*alpha(g)>=n+1
        h=subdiv(g);N=len(h);gam,rho=oracle(h)
        S=(1<<N)-1
        assert gam(S)==n-induced_matching(g)
        assert 4*gam(S)<=7*rho(S);full+=1
        for T in range(1,1<<n):
            assert 2*gam(T)<=3*rho(T);side+=1
        samples=range(1,1<<N) if N<=13 else {1,S,*[rng.randrange(1,1<<N) for _ in range(1000)]}
        for T in samples:
            a,b=gam(T),rho(T);count+=1
            assert 8*a<=15*b,(list(g.edges()),T,a,b)
            if a*worst[1]>b*worst[0]:worst=(a,b);witness=(list(g.edges()),T)
    print("bases/full formula",full,"original-side target cases",side,"mixed target cases",count)
    print("largest observed mixed ratio",worst,"witness",witness)
if __name__=="__main__":main()
