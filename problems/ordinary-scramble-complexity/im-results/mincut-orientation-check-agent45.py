#!/usr/bin/env python3
"""Exact replay of low terminal-mincut orientation and boundary search."""
import argparse, itertools as it, random, importlib.util
from collections import Counter, defaultdict
import networkx as nx
from pathlib import Path
spec=importlib.util.spec_from_file_location('adhesion',Path(__file__).with_name('adhesion-check-agent45.py'))
m=importlib.util.module_from_spec(spec); spec.loader.exec_module(m)

def allcuts(n,edges):
    full=(1<<n)-1
    return [(S,full^S,sum(w for u,v,w in edges if bool(S>>u&1)!=bool(S>>v&1)))
            for S in range(1,full,2)]

def check(n,edges,k,stats,search_boundary=False):
    full=(1<<n)-1; adj=[0]*n
    for u,v,w in edges: adj[u]|=1<<v;adj[v]|=1<<u
    if len(m.components(full,adj))!=1:return None
    cuts=allcuts(n,edges); cheap=[C for C in cuts if C[2]<k]
    if m.csp(n,k,cheap,adj) is None:return None
    stats['yes_graph_thresholds']+=1
    for H in it.combinations(range(n),k):
        R=m.bitmask(H)
        z=m.csp(n,k,cheap,adj,hitter=R)
        if z is None:continue
        stats['feasible_hitters']+=1
        cap=defaultdict(list)
        for i,(S,T,c) in enumerate(cuts):
            for A in (S,T):
                trace=A&R
                if trace and trace!=R:cap[trace].append((c,A))
        for trace,v in cap.items():
            if not (trace & (R&-R)):continue
            lam=min(c for c,A in v)
            if lam>=k:continue
            fam=[A for c,A in v if c==lam]; fs=set(fam)
            if 3*lam>2*k:continue
            chosen=set(S if z[0]>>i&1 else T for i,(S,T,c) in enumerate(cheap))
            yes=[A for A in fam if A in chosen]; no=[A for A in fam if A not in chosen]
            union_no=0; inter_yes=full
            for A in no:union_no|=A
            for A in yes:inter_yes&=A
            if 3*lam<2*k:
                assert not no or union_no in fs and union_no not in chosen
                assert not yes or inter_yes in fs and inter_yes in chosen
                assert inter_yes & ~union_no
                vtx=(inter_yes&~union_no)&-(inter_yes&~union_no)
                assert all(bool(A&vtx)==(A in chosen) for A in fam)
                stats['principal_low_lattices']+=1
                stats['minimum_shores']+=len(fam)
            elif search_boundary:
                stats['boundary_lattices']+=1
                for S,T in it.combinations(fam,2):
                    U=S|T
                    if U==S or U==T:continue
                    assert U in fs
                    stats['boundary_triples']+=1
                    w=m.csp(n,k,cheap,adj,hitter=R,forced=(full^S,full^T,U))
                    if w is not None:
                        return dict(n=n,edges=edges,k=k,R=R,trace=trace,S=S,T=T,U=U,lam=lam,orientation=w)
                for S,T in it.combinations(fam,2):
                    I=S&T
                    if I==S or I==T:continue
                    assert I in fs
                    stats['boundary_triples']+=1
                    w=m.csp(n,k,cheap,adj,hitter=R,forced=(S,T,full^I))
                    if w is not None:
                        return dict(n=n,edges=edges,k=k,R=R,trace=R^trace,S=full^S,T=full^T,U=full^I,lam=lam,orientation=w)
    return None

def main():
    p=argparse.ArgumentParser(); p.add_argument('--atlas-max',type=int,default=6);p.add_argument('--random',type=int,default=500);p.add_argument('--seed',type=int,default=45012027);p.add_argument('--boundary',action='store_true'); a=p.parse_args();r=random.Random(a.seed); stats=Counter()
    for G in nx.graph_atlas_g():
        n=G.number_of_nodes()
        if 2<=n<=a.atlas_max and nx.is_connected(G):
            for k in range(2,n+1):
                ex=check(n,[(u,v,1) for u,v in G.edges()],k,stats,a.boundary)
                if ex:print('BOUNDARY_EXAMPLE',ex);print(dict(stats));return
    for j in range(a.random):
        n=r.randrange(3,10);edges=[(u,v,r.randrange(1,5)) for u,v in it.combinations(range(n),2) if r.random()<.4]
        for k in range(2,n+1):
            ex=check(n,edges,k,stats,a.boundary)
            if ex:print('BOUNDARY_EXAMPLE',ex);print(dict(stats));return
    print('PASS',dict(stats));print('seed',a.seed,'atlas',a.atlas_max,'random',a.random,'boundary',a.boundary)
if __name__=='__main__':main()
