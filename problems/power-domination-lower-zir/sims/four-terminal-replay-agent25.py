#!/usr/bin/env python3
"""Literal core replay for the active-singleton exchange and four-port theorem.
No external dependencies. Random path-cover proposals are diagnostics only.
"""
from random import Random
import argparse

def bits(x):
    while x:
        b=x & -x
        yield b.bit_length()-1
        x^=b

def close(adj, p_mask, blue):
    while True:
        old=blue
        for v in bits(blue & ~p_mask):
            white=adj[v]&~blue
            if white and white&(white-1)==0:
                blue|=white
        if old==blue:return blue

def connected(adj):
    x=1
    while True:
        y=x
        for v in bits(x):y|=adj[v]
        if y==x:return x==(1<<len(adj))-1
        x=y

def witnesses(adj,s,p,labels):
    n=len(adj); full=(1<<n)-1
    sm=sum(1<<v for v in s); pm=sum(1<<v for v in p)
    out=[set() for _ in p]
    for i,u in enumerate(s):
        c=close(adj,pm,sm^(1<<u))
        if c>>u&1:continue
        for j,v in enumerate(p):
            if c>>v&1:continue
            if any(labels[l]==labels[j] and l!=j and not(c>>w&1) for l,w in enumerate(p)):continue
            if close(adj,pm,c|(1<<v))==full:out[j].add(i)
    return out

def group_close(adj,p,labels,blue):
    pm=sum(1<<v for v in p)
    active=set()
    while True:
        old=blue; olda=len(active)
        for v,g in zip(p,labels):
            if not adj[v] or adj[v]&blue:active.add(g)
        for v,g in zip(p,labels):
            if g in active:blue|=adj[v]
        blue=close(adj,pm,blue)
        if old==blue and olda==len(active):return blue,active

def has_pair(adj,p,labels,base,active):
    for v in range(len(adj)):
        _,a=group_close(adj,p,labels,base|(1<<v)|adj[v])
        if len(a-active)>=2:return True
    return False

def graph(rng,k):
    s=[];p=[];paths=[];adj=[]
    def edge(a,b):adj[a]|=1<<b;adj[b]|=1<<a
    for _ in range(k):
        l=rng.randrange(1,5);a=len(adj);adj.extend([0]*l)
        s.append(a);p.append(a+l-1);paths.append(list(range(a,a+l)))
        for v in range(a,a+l-1):edge(v,v+1)
    own={v:i for i,row in enumerate(paths) for v in row};ps=set(p)
    choices=[(a,b) for a in range(len(adj)) for b in range(a+1,len(adj)) if own[a]!=own[b]]
    rng.shuffle(choices)
    for a,b in choices:
        if rng.randrange(3):continue
        if adj[a].bit_count() >= (1 if a in ps else 3):continue
        if adj[b].bit_count() >= (1 if b in ps else 3):continue
        edge(a,b)
    return adj,s,p

def run(proposals):
    rng=Random(0x25F04A);valid=repeat_good=allgood=active_cases=0; nontrivial_active=0
    for _ in range(proposals):
        k=rng.randrange(3,6);adj,s,p=graph(rng,k)
        pm=sum(1<<v for v in p);sm=sum(1<<v for v in s)
        if not connected(adj) or close(adj,pm,sm)!=(1<<len(adj))-1:continue
        valid+=1
        labels=[rng.randrange(max(2,k-1)) for _ in p]
        if len(set(labels))>=2 and len(set(labels))<k:
            w=witnesses(adj,s,p,labels)
            if all(w):
                repeat_good+=1
                base,a=group_close(adj,p,labels,pm)
                if not a:assert has_pair(adj,p,labels,base,a),(adj,s,p,labels)
        labels=list(range(k));w=witnesses(adj,s,p,labels)
        if not all(w):continue
        allgood+=1
        base,a=group_close(adj,p,labels,pm)
        if not a:assert has_pair(adj,p,labels,base,a),(adj,s,p)
        for i,v in enumerate(p):
            base,a=group_close(adj,p,labels,pm|adj[v])
            if a!={i}:continue
            active_cases+=1
            if v not in s:nontrivial_active+=1
            assert has_pair(adj,p,labels,base,a),(adj,s,p,i)
            # Exact exchange chronology remains legal after removing the active leaf.
            for j in w[i]:
                swap=(sm^(1<<s[j]))|(1<<v)
                removed=1<<v
                after=close([m&~removed for m in adj],pm&~removed,swap&~removed)
                assert after==((1<<len(adj))-1)^removed
    print(f'PASS proposals={proposals} legal_connected={valid} repeated_all_good={repeat_good} all_distinct_good={allgood} one_active_cases={active_cases} nontrivial_active={nontrivial_active}')
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--proposals',type=int,default=200000);run(p.parse_args().proposals)
