#!/usr/bin/env python3
"""Literal tests of one-active-port transfer (random, not exhaustive)."""
from random import Random
import argparse
import importlib.util
from pathlib import Path
_here=Path(__file__).parent
def load(name, file):
    import sys
    spec=importlib.util.spec_from_file_location(name,_here/file)
    mod=importlib.util.module_from_spec(spec);sys.modules[name]=mod;spec.loader.exec_module(mod)
    return mod
f=load("four_terminal_replay","four-terminal-replay-agent25.py")
bits,close,connected,graph,witnesses,group_close,has_pair=(f.bits,f.close,f.connected,f.graph,f.witnesses,f.group_close,f.has_pair)
d=load("prefix_replay","prefix-dependency-replay-agent25.py")
chronology=d.chronology

def transform(adj,s,p,labels,base,active,dat,w):
    prev,nxt,t,order,own=dat
    i0=next(i for i,g in enumerate(labels) if g in active)
    path=[v for v in range(len(adj)) if own[v]==i0]
    cross=lambda v: [u for u in bits(adj[v]) if own[u]!=own[v]]
    contacts=[v for v in path if cross(v)]
    if not contacts:return None
    l=max(contacts,key=lambda v:t[v])
    if nxt[l]<0 or not base>>l&1 or not base>>nxt[l]&1:return None
    ys=[v for v in cross(l) if own[v]!=i0 and w[own[v]] and prev[p[own[v]]]==v and not base>>v&1]
    if not ys:return None
    y=ys[0];j=own[y];B=labels[j]
    if prev[l]>=0:
        u=prev[l]
        if base>>u&1 or len(cross(l))!=1:return None
    else:
        z=[v for v in cross(l) if v!=y and not base>>v&1]
        if len(z)!=1:return None
        u=z[0]
    removed=[];v=nxt[l]
    while v>=0:removed.append(v);v=nxt[v]
    keep=[v for v in range(len(adj)) if v not in removed];ind={v:i for i,v in enumerate(keep)}
    assert all(base>>v&1 for v in removed)
    ap=adj[:];ap[l]^=1<<y;ap[y]^=1<<l
    aa=[sum(1<<ind[v] for v in bits(ap[u0]) if v in ind) for u0 in keep]
    pp=p[:];pp[i0]=l;pp=[ind[v] for v in pp];ss=[ind[v] for v in s]
    ll=labels[:];ll[i0]=B;bb=sum(1<<ind[v] for v in keep if base>>v&1)
    ww=witnesses(aa,ss,pp,ll)
    assert close(aa,sum(1<<v for v in pp),sum(1<<v for v in ss))==(1<<len(aa))-1
    assert sum(not v for v in ww)<=1,(adj,s,p,labels,l,y,w,ww)
    for i in range(len(p)):
        if i not in (i0,j):assert w[i]<=ww[i]
    assert group_close(aa,pp,ll,bb)==(bb,set())
    for v in range(len(aa)):
        _,groups=group_close(aa,pp,ll,bb|(1<<v)|aa[v]);orig=keep[v]
        _,oldgroups=group_close(adj,p,labels,base|(1<<orig)|adj[orig]);assert groups<=oldgroups-active
    return prev[l]<0,not bool(w[i0])

def run(ntrial):
    rng=Random(0x25FEED);valid=cases=badactive=repeated=trans=transseed=transbad=0
    for _ in range(ntrial):
        k=rng.randrange(3,8);adj,s,p=graph(rng,k)
        if not connected(adj):continue
        dat=chronology(adj,s,p)
        if dat is None:continue
        valid+=1
        pm=sum(1<<v for v in p)
        i=rng.randrange(k)
        for ll in (list(range(k)),[k if j==i else rng.randrange(k-2) for j in range(k)]):
            if len(set(ll))<3:continue
            w=witnesses(adj,s,p,ll)
            if any(not w[j] for j in range(k) if j!=i):continue
            base,a=group_close(adj,p,ll,pm|adj[p[i]])
            if a!={ll[i]}:continue
            cases+=1;badactive+=not bool(w[i]);repeated+=len(set(ll))<k
            assert has_pair(adj,p,ll,base,a),(adj,s,p,ll,i,w)
            t=transform(adj,s,p,ll,base,a,dat,w)
            if t is not None:trans+=1;transseed+=t[0];transbad+=t[1]
    print(f'PASS proposals={ntrial} legal_connected={valid} one_active_all_inactive_good={cases} active_nongood={badactive} repeated_labels={repeated} literal_transfers={trans} seed_gate={transseed} nongood_active_transfer={transbad}')
if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--proposals',type=int,default=100000);run(ap.parse_args().proposals)
