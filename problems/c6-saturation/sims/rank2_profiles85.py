#!/usr/bin/env python3
"""Exact rank-two profile bounds for odd simple paths of length 1 or 5.
No external libraries. See accompanying proof for the core-length reduction.
"""
from itertools import combinations_with_replacement, product
from collections import Counter

CAP=16

def core(kind,lengths):
    n=1 if kind=='figure8' else 2
    adj=[set() for _ in range(n)]
    def chain(a,b,l):
        nonlocal n
        u=a
        for i in range(l-1):
            v=n;n+=1;adj.append(set())
            adj[u].add(v);adj[v].add(u);u=v
        assert u!=b and b not in adj[u]
        adj[u].add(b);adj[b].add(u)
    if kind=='theta':
        for l in lengths:chain(0,1,l)
    elif kind=='figure8':
        for l in lengths:chain(0,0,l)
    else:
        l,m,b=lengths;chain(0,0,l);chain(1,1,m);chain(0,1,b)
    return adj

def cores():
    for a,b,c in combinations_with_replacement(range(1,CAP+1),3):
        if b==1 or 6 in (a+b,a+c,b+c) or (a%2==b%2==c%2):continue
        yield 'theta',(a,b,c)
    for a,b in combinations_with_replacement([x for x in range(3,CAP+1) if x!=6],2):
        if a%2==b%2==0:continue
        yield 'figure8',(a,b)
        for c in range(1,CAP+1):yield 'dumbbell',(a,b,c)

def path_masks(adj):
    n=len(adj); masks=[[0]*n for _ in adj]
    for s in range(n):
        def go(v,seen,d):
            if d:masks[s][v]|=1<<d
            if d==5:return
            for u in adj[v]:
                if not seen>>u&1:go(u,seen|1<<u,d+1)
        go(s,1<<s,0)
    return masks

def profile_graph(adj,targets=(1,5)):
    D=max(targets)-1
    p=list(product(range(len(adj)),range(D+1)))
    masks=path_masks(adj)
    g=[0]*len(p)
    for i,(u,d) in enumerate(p):
        for j in range(i):
            v,e=p[j]
            if u==v:
                ok=any(abs(d-e)<=z<=d+e and (d+e-z)%2==0 for z in targets)
            else:
                ok=any(z>d+e and (masks[u][v]>>(z-d-e)&1) for z in targets)
            if ok:g[i]|=1<<j;g[j]|=1<<i
    return p,g

def max_clique(g):
    best=[]
    # Branch on smallest-index member; all remaining choices are its later neighbors.
    def rec(c,S):
        nonlocal best
        if len(c)>len(best):best=c[:]
        while S and len(c)+S.bit_count()>len(best):
            x=S&-S;S^=x;v=x.bit_length()-1
            rec(c+[v],S&g[v])
    rec([], (1<<len(g))-1)
    return best

def run():
    hist=Counter();examples={};combined=Counter()
    for kind,lens in cores():
        a=core(kind,lens)
        row=[]
        for t in [(1,5),(3,)]:
            p,g=profile_graph(a,t);w=max_clique(g);m=len(w)
            hist[kind,t,m]+=1;row.append(m)
            if (kind,t) not in examples or m>examples[kind,t][0]:
                examples[kind,t]=m,lens,[p[i] for i in w]
        combined[kind,*row]+=1
    for k,v in sorted(hist.items()):print(k,v)
    print('maxima:')
    for k,v in sorted(examples.items()):print(k,v)
    print('joint hist:')
    for k,v in sorted(combined.items()):print(k,v)
    print('cores',sum(combined.values()))
if __name__=='__main__':run()
