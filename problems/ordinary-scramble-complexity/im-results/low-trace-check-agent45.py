#!/usr/bin/env python3
"""Exact low-cut trace decider regression, using the existing orientation CSP."""
import argparse, itertools as it, random, importlib.util
from collections import Counter
from pathlib import Path
import networkx as nx
spec=importlib.util.spec_from_file_location('adhesion',Path(__file__).with_name('adhesion-check-agent45.py'))
m=importlib.util.module_from_spec(spec); spec.loader.exec_module(m)

def check(n,edges,k,stats):
    full=(1<<n)-1; adj=[0]*n
    for u,v,w in edges: adj[u]|=1<<v;adj[v]|=1<<u
    if len(m.components(full,adj))!=1:return
    caps={s:sum(w for u,v,w in edges if bool(s>>u&1)!=bool(s>>v&1)) for s in range(full+1)}
    cheap=[(s,full^s,caps[s]) for s in range(1,full,2) if caps[s]<k]
    z=m.csp(n,k,cheap,adj)
    stats['thresholds']+=1
    if z is None:return
    stats['yes']+=1
    chosen={full}|{s if z[0]>>i&1 else t for i,(s,t,c) in enumerate(cheap)}
    t=(2*k-1)//3
    fam=[s for s,c in caps.items() if c<=t]
    markers=0; maxdepth=0
    def split(family,depth):
        nonlocal markers,maxdepth
        maxdepth=max(maxdepth,depth)
        yes=[s for s in family if s in chosen]; no=[s for s in family if s not in chosen]
        if not yes or not no:return
        a=min(caps[s] for s in yes); b=min(caps[s] for s in no)
        iy=full; un=0
        for s in yes:
            if caps[s]==a:iy&=s
        for s in no:
            if caps[s]==b:un|=s
        assert caps[iy]==a and iy in chosen
        assert caps[un]==b and un not in chosen
        assert iy&~un
        v=(iy&~un)&-(iy&~un);markers|=v
        for f in ([s for s in family if s&v],[s for s in family if not s&v]):
            yy=[caps[s] for s in f if s in chosen]; nn=[caps[s] for s in f if s not in chosen]
            assert not yy or not nn or min(yy)+min(nn)>a+b
            split(f,depth+1)
    split(fam,0)
    d={}
    for s in fam:
        q=s&markers; val=s in chosen
        assert q not in d or d[q]==val
        d[q]=val
    assert maxdepth<=2*t+1
    assert markers.bit_count()<=2**(2*t+1)-1
    stats['low_shores']+=len(fam)
    stats['max_markers']=max(stats['max_markers'],markers.bit_count())
    stats['max_depth']=max(stats['max_depth'],maxdepth)

def main():
    p=argparse.ArgumentParser();p.add_argument('--atlas-max',type=int,default=7);p.add_argument('--random',type=int,default=500);p.add_argument('--seed',type=int,default=4512026);a=p.parse_args();r=random.Random(a.seed);stats=Counter()
    for G in nx.graph_atlas_g():
        n=G.number_of_nodes()
        if 2<=n<=a.atlas_max and nx.is_connected(G):
            for k in range(2,n+1):check(n,[(u,v,1) for u,v in G.edges()],k,stats)
    for _ in range(a.random):
        n=r.randrange(3,10);edges=[(u,v,r.randrange(1,5)) for u,v in it.combinations(range(n),2) if r.random()<.4]
        for k in range(2,n+1):check(n,edges,k,stats)
    print('PASS',dict(stats),'seed',a.seed)
if __name__=='__main__':main()
