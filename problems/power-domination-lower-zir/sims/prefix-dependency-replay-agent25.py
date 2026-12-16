#!/usr/bin/env python3
"""Dependency DAG and unique exchange matching diagnostics for legal subcubic cores."""
from random import Random
import argparse
import importlib.util
from pathlib import Path
_spec=importlib.util.spec_from_file_location('four_terminal_replay',Path(__file__).with_name('four-terminal-replay-agent25.py'))
_mod=importlib.util.module_from_spec(_spec);_spec.loader.exec_module(_mod)
bits,close,connected,graph,witnesses,group_close,has_pair=(_mod.bits,_mod.close,_mod.connected,_mod.graph,_mod.witnesses,_mod.group_close,_mod.has_pair)

def chronology(adj,s,p):
    n=len(adj);sm=sum(1<<v for v in s);pm=sum(1<<v for v in p);x=sm
    prev=[-1]*n; nxt=[-1]*n; time=[0]*n; order=[]
    while True:
        changed=False
        for v in bits(x&~pm):
            white=adj[v]&~x
            if white and white&(white-1)==0:
                w=white.bit_length()-1
                assert nxt[v]<0
                prev[w]=v;nxt[v]=w;order.append(w);time[w]=len(order);x|=white;changed=True
        if not changed:break
    if x!=(1<<n)-1:return None
    assert {v for v in range(n)if nxt[v]<0}==set(p)
    own=[-1]*n
    for i,v in enumerate(p):
        while v>=0:own[v]=i;v=prev[v]
    assert min(own)>=0
    return prev,nxt,time,order,own

def depdata(adj,s,prev,order):
    n=len(adj);k=len(s);count=[[0]*k for _ in range(n)];pure=[[False]*k for _ in range(n)]
    for i,v in enumerate(s):count[v][i]=1;pure[v][i]=True
    for w in order:
        v=prev[w]
        for z in bits((adj[v]|(1<<v))&~(1<<w)):
            for i,c in enumerate(count[z]):
                if c:
                    old=count[w][i]
                    count[w][i]=min(2,old+c)
                    pure[w][i]=old==0 and c==1 and z!=v and pure[z][i]
    return count,pure

def run(ntrial):
    rng=Random(0x250DAD);valid=ndels=nexchange=onebad=onebad_distinct=0
    for _ in range(ntrial):
        k=rng.randrange(3,8);adj,s,p=graph(rng,k)
        if not connected(adj):continue
        dat=chronology(adj,s,p)
        if dat is None:continue
        valid+=1;prev,nxt,time,order,own=dat;n=len(adj)
        counts,pure=depdata(adj,s,prev,order)
        pm=sum(1<<v for v in p);sm=sum(1<<v for v in s);full=(1<<n)-1
        dels=[]
        for j,u in enumerate(s):
            c=close(adj,pm,sm^(1<<u));dels.append(c);ndels+=1
            assert all(bool(c>>v&1)==(counts[v][j]==0)for v in range(n))
            for v in range(n):
                if c>>v&1 and prev[v]>=0:assert c>>prev[v]&1
            for v in p:
                if c>>v&1:continue
                legal=close(adj,pm,c|(1<<v))==full
                assert legal==(counts[v][j]==1 and pure[v][j]),(adj,s,p,v,u,legal,counts[v][j],pure[v][j])
                nexchange+=1
        for labels in (list(range(k)),[rng.randrange(max(2,k-1))for _ in p]):
            if len(set(labels))<2:continue
            good=witnesses(adj,s,p,labels)
            if sum(bool(w)for w in good)<k-1:continue
            base,a=group_close(adj,p,labels,pm)
            if a:continue
            onebad+=1
            if len(set(labels))==k:onebad_distinct+=1
            assert has_pair(adj,p,labels,base,a),(adj,s,p,labels,good)
    print(f'PASS proposals={ntrial} legal_connected={valid} exact_deletions={ndels} exact_swaps={nexchange} all_inactive_at_most_one_nongood={onebad} distinct_label_cases={onebad_distinct}')
if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--proposals',type=int,default=200000);run(ap.parse_args().proposals)
