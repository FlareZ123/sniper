"""Exact graph-atlas diagnostics for Agent29 WOWII 324--326 theorems.
Requires networkx. Run from any directory: python wowii324_326.py
"""
import itertools
from collections import Counter
import networkx as nx
import random

def tds_sizes(g):
    vs=list(g)
    pos={v:i for i,v in enumerate(vs)}
    masks=[sum(1<<pos[w] for w in g[v]) for v in vs]
    full=(1<<len(vs))-1
    dom=[0]*(full+1)
    sizes=set()
    for x in range(1,full+1):
        bit=x&-x
        dom[x]=dom[x^bit]|masks[bit.bit_length()-1]
        if dom[x]==full and all(dom[x^(1<<i)]!=full for i in range(len(vs)) if x>>i&1):
            sizes.add(x.bit_count())
    return sizes

def residue(g):
    ds=sorted((d for _,d in g.degree()),reverse=True)
    while ds and ds[0]:
        d=ds.pop(0)
        assert 0<d<=len(ds)
        for i in range(d):
            ds[i]-=1
            assert ds[i]>=0
        ds.sort(reverse=True)
    return len(ds)

def union_sizes(h):
    return [len(set(h[u])|set(h[v])) for u,v in h.edges]

def kind(h):
    comps=[h.subgraph(c) for c in nx.connected_components(h) if len(c)>1]
    if all(len(c)<=3 for c in comps):
        return "small" if comps else "empty"
    def clique(c):
        return c.number_of_edges()==len(c)*(len(c)-1)//2
    if len(comps)==1:
        c=comps[0]
        if clique(c):
            return "clique"
        for v in c:
            if 1<=c.degree(v)<len(c)-1 and clique(c.subgraph(set(c)-{v})):
                return "attached"
    if len(comps)==2:
        a,b=sorted(comps,key=len)
        if len(a)==2 and len(b)>=4 and clique(b):
            return "clique-edge"
    return None

def f325(g):
    h=nx.complement(g)
    unions=union_sizes(h)
    if not unions:
        return True
    s={v for v in g if g.degree(v)==2}
    ns=s|set().union(*(set(g[v]) for v in s))
    k=nx.number_connected_components(g.subgraph(ns))
    return min(unions)<=k+1

def class325(g):
    n=len(g)
    return any(g.degree(u)==g.degree(v)==n-2 and any(set(g[x])=={u,v} for x in g if x not in (u,v)) for u,v in nx.non_edges(g))

def f326(g):
    e=g.subgraph([v for v in g if g.degree(v)==2]).number_of_edges()
    mu=len(nx.max_weight_matching(g,maxcardinality=True))
    return e>=3*mu,4*e>9*mu

def main():
    atlas=[g for g in nx.graph_atlas_g() if len(g)>=2 and nx.is_connected(g)]
    counts=Counter()
    for g in atlas:
        h=nx.complement(g)
        q=max(union_sizes(h),default=0)
        a=q<=residue(g)+1
        b=f325(g)
        c,d=f326(g)
        assert a==bool(kind(h))
        if len(g)>=5 and h.number_of_edges():
            assert b==class325(g)
        if a or b or c or d:
            assert len(tds_sizes(g))==1
        for key,value in zip(("324","325","326","326sharp"),(a,b,c,d)):
            counts[key]+=value
    assert len(atlas)==995 and counts=={"324":64,"325":26,"326":1,"326sharp":3},counts
    g=nx.complement(nx.disjoint_union(nx.cycle_graph(4),nx.empty_graph(1)))
    assert max(union_sizes(nx.complement(g)))==residue(g)+2 and tds_sizes(g)=={2,4}
    g=nx.Graph([(0,1),(0,3),(0,4),(0,5),(1,2),(1,5),(2,3),(2,5),(3,4)])
    assert not f325(g) and tds_sizes(g)=={2,4}
    assert tds_sizes(nx.cycle_graph(9))=={5,6}
    rng=random.Random(323324)
    trials=Counter()
    for _ in range(12000):
        h=nx.disjoint_union_all([nx.gnp_random_graph(rng.randint(1,10),rng.random(),seed=rng.randrange(2**32)) for _ in range(rng.randint(1,6))])
        g=nx.complement(h)
        if len(g)<2 or not nx.is_connected(g):
            continue
        a=max(union_sizes(h),default=0)<=residue(g)+1
        assert a==bool(kind(h))
        if a:
            trials[kind(h)]+=1
    print("Atlas:",len(atlas),dict(counts))
    print("Random qualifying:",sum(trials.values()),dict(trials))
    print("PASS")
if __name__=="__main__":
    main()
