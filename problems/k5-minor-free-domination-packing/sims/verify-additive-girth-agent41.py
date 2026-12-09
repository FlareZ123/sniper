#!/usr/bin/env python3
"""Exact finite diagnostics; no finite census is used as a proof."""
from functools import lru_cache
from itertools import combinations
import random
import networkx as nx

def oracle(g):
    n = len(g)
    assert set(g) == set(range(n))
    N = [(1 << v) | sum(1 << u for u in g[v]) for v in range(n)]
    N2 = [0]*n
    for v in range(n):
        for u in range(n):
            if N[v] >> u & 1:
                N2[v] |= N[u]
    options = [[N[u] for u in range(n) if N[u] >> v & 1] for v in range(n)]
    @lru_cache(None)
    def gamma(S):
        if not S: return 0
        v = (S & -S).bit_length()-1
        return 1 + min(gamma(S & ~c) for c in options[v])
    @lru_cache(None)
    def rho(S):
        if not S: return 0
        v = (S & -S).bit_length()-1
        return max(rho(S & ~(1 << v)), 1 + rho(S & ~N2[v]))
    return gamma, rho

def subdiv(g, leaves=()):
    n = len(g)
    h = nx.empty_graph(n)
    for i, (a,b) in enumerate(g.edges(), n):
        h.add_edges_from([(a,i),(i,b)])
    for a in leaves:
        h.add_edge(a,len(h))
    return h

def check_subdivisions():
    rng = random.Random(411209)
    total = additive = 0
    graphs = [g for g in nx.graph_atlas_g() if 1 <= len(g) <= 5 and not (len(g)==5 and g.number_of_edges()==10)]
    for g in graphs:
        h = subdiv(g)
        n = len(h)
        gamma,rho = oracle(h)
        samples = range(1,1<<n) if n<=11 else {1,(1<<n)-1,*[rng.randrange(1,1<<n) for _ in range(350)]}
        strict = not any(nx.triangles(g).values())
        for S in samples:
            assert gamma(S)<=2*rho(S)-int(strict), (g.edges(),S,gamma(S),rho(S))
            total += 1
            additive += int(strict)
    for _ in range(200):
        a = rng.randrange(1,9)
        g = nx.gnp_random_graph(a,0.28,seed=rng.randrange(2**32))
        if not nx.check_planarity(g)[0]: continue
        h = subdiv(g, [rng.randrange(a) for _ in range(rng.randrange(4))])
        if rng.randrange(2): h.add_node(len(h))
        n=len(h); gamma,rho=oracle(h)
        strict = not any(nx.triangles(g).values())
        for S in {1,(1<<n)-1,*[rng.randrange(1,1<<n) for _ in range(100)]}:
            assert gamma(S)<=2*rho(S)-int(strict), (g.edges(),S,gamma(S),rho(S))
            total += 1; additive += int(strict)
    print('subdivision target cases',total,'additive cases',additive)

def check_pentagons():
    total=0
    for o in [-1,0,1,2,3,4]:
        g=nx.empty_graph(5)
        for i in range(5):
            if i==o: g.add_edge(i,(i+1)%5)
            else:
                z=len(g); g.add_edges_from([(i,z),(z,(i+1)%5)])
        for x,y in combinations(range(5),2):
            if nx.shortest_path_length(g,x,y)<3: continue
            inc=lambda v:{(v-1)%5,v}
            case_a=o not in inc(x)|inc(y)
            case_b=o>=0 and ((x==o and y==(o+2)%5) or (y==o and x==(o+2)%5) or (x==(o+1)%5 and y==(o-1)%5) or (y==(o+1)%5 and x==(o-1)%5))
            if not (case_a or case_b): continue
            for branch_x in range(3):
                for branch_y in range(3):
                    h=g.copy(); extra=[]
                    for v,k in [(x,branch_x),(y,branch_y)]:
                        p=len(h);h.add_edge(v,p)
                        if k==1: extra.append(p)
                        if k==2:
                            z=len(h);h.add_edge(p,z);extra.append(z)
                    if case_b:
                        other=next(v for v in [o,(o+1)%5] if v not in (x,y))
                        z=len(h); h.add_edge(other,z); extra.append(z)
                    S=31 | sum(1<<p for p in extra)
                    gamma,rho=oracle(h)
                    assert gamma(S)<=4
                    assert gamma(S)<=2*rho(S)-1
                    if branch_x or branch_y: assert rho(S)>=3
                    else: assert gamma(S)<=3
                    total+=1
    print('pentagon boundary cases',total)

if __name__=='__main__':
    check_subdivisions()
    check_pentagons()
