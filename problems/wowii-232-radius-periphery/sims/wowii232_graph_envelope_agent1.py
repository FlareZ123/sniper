#!/usr/bin/env python3
"""Independent diagnostic of the exact unrestricted WOWII 232 envelope."""
import itertools
import random
import networkx as nx

def params(g):
    ds=dict(nx.all_pairs_shortest_path_length(g))
    ecc={u:max(ds[u].values()) for u in g}
    B={u for u in g if ecc[u]==max(ecc.values())}
    return min(ecc.values()),max(min(ds[u][v] for v in B) for u in g),max(ecc.values()),B

def total_domination(g):
    vs=list(g); n=len(vs); pos={v:i for i,v in enumerate(vs)}
    N=[sum(1<<pos[v] for v in g[u]) for u in vs]; allmask=(1<<n)-1
    for k in range(2,n+1):
        for S in itertools.combinations(range(n),k):
            mask=0
            for u in S: mask|=N[u]
            if mask==allmask: return k
    raise AssertionError('no TDS')

def check(g,k=None):
    if k is None: k=total_domination(g)
    r,e,D,B=params(g); M=k+2*(k//2)
    assert r+e<=M-int(k in (4,5)),(k,r,e,list(g.edges()))
    assert r+e<=len(g)-1
    return r+e==M

def modified_spider(a):
    lengths=(4*a+2,4*a+1,4*a+1)
    g=nx.Graph(); g.add_node(0); arms=[]; u=1
    for L in lengths:
        v=0; arm=[]
        for _ in range(L):
            g.add_edge(v,u); v=u; arm.append(u);u+=1
        arms.append(arm)
    # The long arm partner and the first vertex of the third arm.
    g.add_edge(arms[0][0],arms[2][0])
    S={0}
    for i,arm in enumerate(arms):
        for d,u in enumerate(arm,1):
            if (i==0 and d%4 in (0,1)) or (i!=0 and d%4 in (3,0)): S.add(u)
    assert len(S)==6*a+2 and all(any(v in S for v in g[u]) for u in g)
    return g,S,arms

def main():
    count=equal=0
    for g in nx.graph_atlas_g():
        if len(g)>=2 and nx.is_connected(g):
            equal+=check(g); count+=1
    rng=random.Random(23201); rnd=0
    for n in range(8,15):
        for _ in range(300):
            p=rng.choice((0.1,0.2,0.3,0.5,0.8))
            g=nx.gnp_random_graph(n,p,seed=rng.randrange(1<<32))
            if nx.is_connected(g): check(g); rnd+=1
    for a in range(25):
        g,S,arms=modified_spider(a); k=len(S); M=2*k
        r,e,D,B=params(g)
        assert (r,e,D)==(4*a+2,8*a+2,8*a+3)
        assert B=={arms[0][-1],arms[1][-1]}
        assert len(g)==M+1 and r+e==M
        if a<2: assert total_domination(g)==k
    for k in (4,5):
        M=k+2*(k//2);g=nx.path_graph(M)
        assert total_domination(g)==k and sum(params(g)[:2])==M-1
    print('PASS atlas',count,'full-M equality',equal,'random connected',rnd,'modified witnesses',25,'exception paths',2)
if __name__=='__main__': main()
