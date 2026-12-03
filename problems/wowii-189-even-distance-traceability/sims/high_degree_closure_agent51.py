"""Replay the high-degree closure schedule for WOWII 189 (Agent51).

Finite diagnostics only; the mathematical proof covers arbitrary order.
Requires Python 3 and NetworkX. Run: python high_degree_closure_agent51.py
"""
import itertools
import random
from collections import Counter
import networkx as nx


def ore(h,u,v):
    if h.has_edge(u,v):
        return
    assert h.degree(u)+h.degree(v)>=len(h)-1,("Ore",len(h),u,v)
    h.add_edge(u,v)


def dual(h,u,v):
    if h.has_edge(u,v):
        return
    assert nx.is_connected(h)
    nu,nv=set(h[u]),set(h[v])
    t=set(h)-{u,v}-nu-nv
    lam=len(nu&nv)+1
    good=sum(h.degree(w)+1>=len(t)+2 for w in t)
    assert good>=min(len(t),len(t)+2-lam),("dual",len(h),u,v,len(t),lam,good)
    h.add_edge(u,v)


def replay(g,c,d,dist):
    n=len(g); a=set(g[c]); b=set(g)-a-{c}
    assert len(b)<=d and n>=2*d+3
    e=next((v for v in g if g.degree(v)<d),None)
    assert sum(g.degree(v)<d for v in g)<=1 and e!=c
    h=g.copy()
    for v in b-{e}:ore(h,c,v)
    if e is not None and not h.has_edge(c,e):ore(h,c,e)
    assert h.degree(c)==n-1
    if e is not None and not (set(g[e])&a):
        assert e in b
        h0=g.subgraph(set(g)-{c,e}).copy()
        if not nx.is_connected(h0):
            assert n<=3*d+1
            return "small-disconnected"
        assert all(h0.degree(u)>=len(a)-d for u in a)
        for u in a:
            for v in b-{e}:
                if dist[u][v]%2==1 and dist[u][v]>=3:dual(h0,u,v)
        for u,v in itertools.combinations(a,2):ore(h0,u,v)
        for u in a:
            for v in b-{e}:ore(h0,u,v)
        assert all(h0.degree(u)==len(h0)-1 for u in a)
        assert len(a)>=len(b)-1
        return "far-exception"
    normal_a=a-{e};normal_b=b-{e}
    if e is not None:
        u0=next(iter(normal_a&set(g[e])))
        for v in normal_b:
            if dist[u0][v]%2==1 and dist[u0][v]>=3:dual(h,u0,v)
        for v in set(g)-{u0,e}:ore(h,u0,v)
        assert h.degree(u0)==n-1
    for u in normal_a:
        for v in normal_b:
            if dist[u][v]%2==1 and dist[u][v]>=3:dual(h,u,v)
    for u,v in itertools.combinations(normal_a,2):ore(h,u,v)
    for u in normal_a:
        for v in normal_b:ore(h,u,v)
    normal=h.subgraph(set(h)-{e})
    assert min(dict(normal.degree()).values())*2>=len(normal)
    return "no-exception" if e is None else "near-exception"


def test(g,counts):
    if len(g)<3 or not nx.is_connected(g):return
    d=sorted(dict(g.degree()).values())[1];n=len(g)
    if n<2*d+3:return
    dist=dict(nx.all_pairs_shortest_path_length(g))
    if max(sum(t%2==0 for t in a.values()) for a in dist.values())>d+1:return
    for c in g:
        if g.degree(c)>=n-d-1:
            counts[("new-range" if n>3*d+1 else "overlap",replay(g,c,d,dist))]+=1


def blowup(g,w):
    groups=[];h=nx.Graph();p=0
    for k in w:
        a=list(range(p,p+k));p+=k;groups.append(a);h.add_nodes_from(a);h.add_edges_from(itertools.combinations(a,2))
    for u,v in g.edges():h.add_edges_from(itertools.product(groups[u],groups[v]))
    return h


def main():
    rng=random.Random(510189);counts=Counter();atlas=[g for g in nx.graph_atlas_g() if len(g)>=3 and nx.is_connected(g)]
    for g in atlas:test(g,counts)
    print("atlas",len(atlas),dict(counts),flush=True)
    for k in range(5000):
        g=rng.choice(atlas);w=[rng.randint(1,5) for _ in g];test(blowup(g,w),counts)
    print("plus 5000 clique blowups",dict(counts),flush=True)
    for k in range(8000):
        n=rng.randint(6,23);g=nx.gnp_random_graph(n,rng.uniform(.22,.85),seed=rng.randrange(2**32));test(g,counts)
    print("plus 8000 random graphs",dict(counts),flush=True)

if __name__=="__main__":main()
