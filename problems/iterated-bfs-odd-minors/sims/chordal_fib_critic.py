"""Finite diagnostics for the Critic's two-step chordal rank obstruction.
Requires networkx. No experiment is a premise of the analytic proof.
"""
from functools import lru_cache
from random import Random
import networkx as nx

@lru_cache(None)
def rank(adj):
    n = len(adj)
    if n <= 1:
        return 0
    full = (1 << n) - 1
    def expand(s):
        out = 0
        while s:
            bit = s & -s
            s ^= bit
            out |= adj[bit.bit_length()-1]
        return out
    def sub(s):
        vs = [i for i in range(n) if (s >> i) & 1]
        return tuple(sum(((adj[i] >> j) & 1) << q for q,j in enumerate(vs)) for i in vs)
    seen = 0
    comps = []
    while seen != full:
        c = (full ^ seen) & -(full ^ seen)
        while True:
            nxt = c | expand(c)
            if nxt == c:
                break
            c = nxt
        comps.append(c)
        seen |= c
    if len(comps) > 1:
        return max(rank(sub(c)) for c in comps)
    if all(a.bit_count() == n-1 for a in adj):
        return 0
    best = n
    for v in range(n):
        bit = 1 << v
        best = min(best, rank(sub(full ^ bit)))
        seen = frontier = bit
        height = 0
        while seen != full:
            frontier = expand(frontier) & (full ^ seen)
            seen |= frontier
            height = max(height, rank(sub(frontier)))
        best = min(best, height)
        if best == 0:
            break
    return 1 + best

def value(g):
    vs = list(g)
    idx = {v:i for i,v in enumerate(vs)}
    return rank(tuple(sum(1 << idx[u] for u in g[v]) for v in vs))

def fib(n):
    a,b=0,1
    for _ in range(n): a,b=b,a+b
    return a

def test(g):
    assert nx.is_chordal(g)
    k=value(g)
    if k==0:return None
    h=max((g.subgraph(c).copy() for c in nx.connected_components(g)),key=value)
    cl=list(nx.find_cliques(h))
    omega=max(map(len,cl)); gap=omega-k
    assert gap >= 1
    if gap==1:
        m=sum(len(c)==omega for c in cl)
        assert m>=2*fib(k+1),(k,m)
        assert len(h)>=m+k,(k,m,len(h))
        return k,m
    return None

def amp(h):
    g=nx.complete_graph(3)
    for i in range(3):
        mp={v:3+i*len(h)+j for j,v in enumerate(h)}
        g.add_nodes_from(mp.values())
        g.add_edges_from((mp[u],mp[v]) for u,v in h.edges)
        g.add_edges_from((u,j) for u in mp.values() for j in range(3) if j!=i)
    return g

def main():
    cnt=0; sharp=0; minima={}
    for g in nx.graph_atlas_g():
        if not len(g) or not nx.is_chordal(g):continue
        cnt+=1;res=test(g)
        if res:
            sharp+=1;k,m=res;minima[k]=min(minima.get(k,m),m)
    print('atlas chordal:',cnt,'sharp:',sharp,'min maximum-clique counts:',minima)
    rng=Random(20261205);cnt=sharp=0
    for n in range(8,12):
        for _ in range(20):
            g=nx.Graph();g.add_node(0)
            for i in range(1,n):
                c=rng.choice(list(nx.find_cliques(g)))
                s=rng.sample(c,rng.randint(1,len(c)))
                g.add_edges_from((i,v) for v in s)
            cnt+=1;res=test(g);sharp+=res is not None
    print('seeded chordal:',cnt,'sharp:',sharp)
    for k,g in [(0,nx.complete_graph(1)),(1,nx.path_graph(3)),(2,amp(nx.complete_graph(1))),(3,amp(nx.path_graph(3)))]:
        actual=value(g);assert actual==k
        test(g)
        print('amplifier k=',k,'n=',len(g),'cliques=',len(list(nx.find_cliques(g))))
    print('PASS; finite diagnostics only')
if __name__=='__main__':main()
