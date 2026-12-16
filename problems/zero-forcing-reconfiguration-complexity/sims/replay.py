#!/usr/bin/env python3
"""Independent actual ordinary-closure / token-jump profile diagnostics.
Requires Python 3.10+ and networkx 3.x. Proof is all-order analytic.
"""
from itertools import combinations, product
from collections import defaultdict
from pathlib import Path
import sys
import networkx as nx
sys.path.insert(0,str(Path(__file__).resolve().parents[2]/"upper-zero-forcing-complexity"/"sims"))
from mixed_twin_cover_realization_agent14 import matrix, expand, bits, force, covers

def build(H, mode, subdivision=1):
    n=len(H); rows=matrix(H); m=len(rows)
    if mode=='direct':
        adj, masks=expand(rows,[2]*m)
        blocks=[(min(bits(q)),max(bits(q))) for q in masks]
        keys=[(0,j//3) if j%3!=2 else None for j in range(m)]
        main=[(0,3*i) for i in H]
        return adj,blocks,keys,main
    G=nx.Graph(); G.add_nodes_from((s,i) for s in range(2) for i in range(m))
    owner={(s,i):(s,i) for s in range(2) for i in range(m)}
    for i,r in enumerate(rows):
        for j in bits(r):
            prev=(0,i)
            for k in range(1,subdivision):
                x=(k%2,i,j,k)
                G.add_edge(prev,x); prev=x
                owner[x]=(k%2,j if k%2 else i)
            G.add_edge(prev,(1,j))
    vertices=list(G); idx={v:i for i,v in enumerate(vertices)}
    blocks=[]; keys=[]; main=[]; a=[]
    for v in vertices:
        side,j=owner[v]; sz=2 if side==0 else 1
        block=tuple(range(len(a),len(a)+sz)); a.extend([0]*sz); blocks.append(block)
        keys.append((side,j//3) if j%3!=2 else None)
    for u,v in G.edges():
        for x,y in product(blocks[idx[u]],blocks[idx[v]]):a[x]|=1<<y; a[y]|=1<<x
    if mode=='split':
        cols=[b[0] for v,b in zip(vertices,blocks) if v[0]==1]
        for x,y in combinations(cols,2):a[x]|=1<<y; a[y]|=1<<x
    main=[(s,idx[(s,3*i)]) for s in range(2) for i in H]
    return a,blocks,keys,main

def components(profiles,n):
    lab={}; num=0; e=0; allmask=(1<<n)-1
    for p in profiles:
        if p in lab:continue
        todo=[p]; lab[p]=num
        while todo:
            q=todo.pop()
            for i,j in product(bits(q),bits(allmask^q)):
                z=q^(1<<i)^(1<<j)
                if z not in profiles:continue
                e+=1
                if z not in lab:lab[z]=num; todo.append(z)
        num+=1
    return lab,num,e//2

def check(H,mode,subdivision=1):
    n=len(H); allcov=covers(H); tau=min(c.bit_count() for c in allcov)
    mincov={c for c in allcov if c.bit_count()==tau}
    covlab,k,_=components(mincov,n)
    adj,blocks,keys,main=build(H,mode,subdivision); m=len(blocks)
    base=sum(1<<b[0] for b in blocks if len(b)==2)
    extras=[1<<b[-1] for b in blocks]
    count=1 if mode=='direct' else 2
    profiles=set(); tests=0
    for size in range(count*tau+1):
        for inds in combinations(range(m),size):
            tests+=1
            B=base|sum(extras[i] for i in inds)
            if force(B,adj):
                assert size==count*tau,(H.edges(),mode,size,tau)
                profiles.add(sum(1<<i for i in inds))
    assert profiles
    def project(p):
        C=[0]*count
        for i in bits(p):
            assert keys[i] is not None
            s,v=keys[i]; assert not C[s]&(1<<v)
            C[s]|=1<<v
        assert all(c in mincov for c in C)
        return tuple(C)
    proj={p:project(p) for p in profiles}
    assert set(proj.values())==set(product(mincov,repeat=count))
    lab,num,edges=components(profiles,m)
    assert num==k**count
    forward={}; back={}
    for p,c in proj.items():
        target=tuple(covlab[x] for x in c); source=lab[p]
        assert forward.setdefault(source,target)==target
        assert back.setdefault(target,source)==source
    canonical={}
    for C in product(mincov,repeat=count):
        p=sum(1<<j for h,(s,j) in enumerate(main) if C[s]&(1<<(h%n)))
        assert p in profiles and proj[p]==C
        canonical[C]=p
    for C,p in canonical.items():
        for s in range(count):
            for v in mincov:
                if (C[s]^v).bit_count()!=2:continue
                D=C[:s]+(v,)+C[s+1:]; q=canonical[D]
                assert (p^q).bit_count()==2
                if mode=='direct' or (mode=='split' and s==1):
                    i,j=bits(p^q)
                    assert adj[blocks[i][-1]] & extras[j]
    return tests,len(profiles),edges,num

def main():
    totals=defaultdict(lambda:[0]*5)
    for H in nx.graph_atlas_g():
        if not 1<=len(H)<=5:continue
        H=nx.convert_node_labels_to_integers(H)
        modes=[('direct',1)]
        if len(H)<=4:modes.append(('bipartite',1))
        if len(H)<=3 or nx.is_isomorphic(H,nx.cycle_graph(4)):modes.append(('split',1))
        if len(H)==2:modes.append(('bipartite',3))
        for mode,sub in modes:
            stats=check(H,mode,sub)
            for j,x in enumerate((1,)+stats):totals[mode,sub][j]+=x
    for key,value in sorted(totals.items()):
        print(key,'bases, actual closures, minimum profiles, TJ edges, components =',*value,'PASS')
if __name__=='__main__':main()
