#!/usr/bin/env python3
"""Literal random near-saturation checks; not an exhaustive graph census."""
from random import Random
import argparse
import importlib.util
from pathlib import Path
from itertools import combinations
_spec=importlib.util.spec_from_file_location("four_terminal_replay",Path(__file__).with_name("four-terminal-replay-agent25.py"))
_f=importlib.util.module_from_spec(_spec);_spec.loader.exec_module(_f)
bits,close,graph,connected=_f.bits,_f.close,_f.graph,_f.connected

def append(adj):adj.append(0);return len(adj)-1
def edge(adj,a,b):adj[a]|=1<<b;adj[b]|=1<<a
def neigh(adj,x):
    y=x
    for v in bits(x):y|=adj[v]
    return y
def maximal(adj,s):
    sm=sum(1<<v for v in s);C=close(adj,0,sm)
    ds=[close(adj,0,sm^(1<<v))for v in s]
    if any(c>>v&1 for c,v in zip(ds,s)):return None
    for x in range(len(adj)):
        if C>>x&1:continue
        if not any(close(adj,0,c|1<<x)>>v&1 for c,v in zip(ds,s)):return None
    return C

def make(rng,k,kind):
    adj,s,T=graph(rng,k);q=T[-1];P=T[:-1];n=len(adj);pm=sum(1<<v for v in T);sm=sum(1<<v for v in s)
    if close(adj,pm,sm)!=(1<<n)-1:return None
    rng.shuffle(P);D=[]
    for p in P:
        d=append(adj);a=append(adj);b=append(adj);edge(adj,p,d);edge(adj,d,a);edge(adj,d,b);D.append(d)
    groups=[];i=0
    if kind==0:
        for _ in range(2):
            x,y=P[i:i+2];i+=2;w=append(adj);z=append(adj);v=append(adj)
            edge(adj,x,w);edge(adj,w,z);edge(adj,z,v);edge(adj,v,y);edge(adj,q,z);groups.append([w,z,v])
    elif kind==1:
        x,y=P[:2];i=2;w=append(adj);v=append(adj);ell=append(adj);z=append(adj)
        edge(adj,x,w);edge(adj,w,v);edge(adj,v,q);edge(adj,v,ell);edge(adj,q,z);edge(adj,z,y);groups.extend([[w,v],[z]])
    elif kind==2:
        x,y=P[:2];i=2
        for x0 in (x,y):
            w=append(adj);edge(adj,x0,w);edge(adj,w,q);groups.append([w])
    elif kind==3:
        for _ in range(2):
            a=append(adj);edge(adj,q,a)
    else:
        if q in s or adj[q].bit_count()!=1:return None
    for j in range(i,len(P),2):
        x,y=P[j:j+2];w=append(adj);edge(adj,x,w)
        if rng.randrange(2):v=append(adj);edge(adj,w,v);edge(adj,v,y);groups.append([w,v])
        else:edge(adj,w,y);groups.append([w])
    if not connected(adj) or any(x.bit_count()>3 for x in adj):return None
    return adj,s,P,q,D,n,groups

def run(ntrial):
    rng=Random(0x250771);valid=[0]*5;ret=[0]*5;maximal_n=[0]*5;below=[0]*5
    for z in range(ntrial):
        k=rng.choice([7,9]);kind=z%5;out=make(rng,k,kind)
        if out is None:continue
        adj,s,P,q,D,n,groups=out;valid[kind]+=1
        C=maximal(adj,s)
        if C is None or C!=(1<<n)-1:continue
        maximal_n[kind]+=1
        dm=sum(1<<v for v in D);m=max((close(adj,0,C|1<<v)&dm).bit_count()for v in D)
        if m!=2:continue
        ret[kind]+=1
        assert kind!=0, (adj,s,P,q,D)
        base=neigh(adj,dm);full=(1<<len(adj))-1
        budget=(k-1)//2-1;opts=[v for v in range(len(adj))if not dm>>v&1 and neigh(adj,1<<v)&~base]
        found=False
        for vs in combinations(opts,budget):
            x=base
            for v in vs:x|=neigh(adj,1<<v)
            if close(adj,0,x)==full:found=True;break
        assert found,(kind,k,adj,s,P,q,D)
        below[kind]+=1
    print('PASS proposals',ntrial,'legal_connected',valid,'maximal',maximal_n,'m2',ret,'upper',below)
if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--proposals',type=int,default=50000);run(ap.parse_args().proposals)
