#!/usr/bin/env python3
import random,itertools,networkx as nx,sys,functools

def bits(x):
    while x:
        b=x&-x;x^=b;yield b.bit_length()-1

def violation(nb,adj):
    def go(avail,S,U):
        if S and U.bit_count()<=S.bit_count(): return S
        while avail:
            bit=avail&-avail; avail^=bit; i=bit.bit_length()-1
            r=go(avail&~adj[i],S|bit,U|nb[i])
            if r: return r
        return 0
    return go((1<<len(nb))-1,0,0)

def tds_exists(adj,k):
    n=len(adj); full=(1<<n)-1;neigh=[list(bits(a)) for a in adj];memo={}; nodes=0
    def go(U,t):
        nonlocal nodes
        nodes+=1
        if not U: return 0
        if t==0: return None
        if memo.get(U,-1)>=t:return None
        gains=[(a&U).bit_count() for a in adj]
        if sum(sorted(gains,reverse=True)[:t])<U.bit_count():memo[U]=t;return None
        d=min(bits(U),key=lambda d:(len(neigh[d]),-sum(gains[v] for v in neigh[d])))
        choices=sorted(neigh[d],key=lambda v:gains[v],reverse=True);seen=set()
        for v in choices:
            new=U&~adj[v]
            if new in seen:continue
            seen.add(new);r=go(new,t-1)
            if r is not None:return r|(1<<v)
        memo[U]=t;return None
    return go(full,k),nodes

def make(c,b,rng,deg=2):
    nb=[sum(1<<j for j in rng.sample(range(c),rng.randint(2,deg))) for _ in range(b)]
    if functools.reduce(int.__or__,nb)!=((1<<c)-1):return
    adj=[0]*b
    while (v:=violation(nb,adj)):
        i,j=rng.sample(list(bits(v)),2);adj[i]|=1<<j;adj[j]|=1<<i
    edges=[(i,j) for i in range(b) for j in bits(adj[i]) if j>i];rng.shuffle(edges)
    for i,j in edges:
        adj[i]^=1<<j;adj[j]^=1<<i
        if violation(nb,adj):adj[i]^=1<<j;adj[j]^=1<<i
    aa=[0]*c+[a<<c|s for a,s in zip(adj,nb)]
    for i,s in enumerate(nb):
        for j in bits(s):aa[j]|=1<<(c+i)
    return nb,adj,aa

def rep_exists(c,b,nb,aa,rng):
    H=nx.Graph(); H.add_nodes_from(range(c+b)); es=[(j,c+i) for i,s in enumerate(nb) for j in bits(s)];rng.shuffle(es);H.add_edges_from(es)
    m=nx.bipartite.maximum_matching(H,top_nodes=set(range(c)))
    if any(i not in m for i in range(c)):return None,None
    p=[m[i] for i in range(c)]
    for mask in range(1<<c):
        D=sum(1<<(p[i] if mask>>i&1 else i) for i in range(c))
        if all(a&D for a in aa): return D,p
    return False,p

def main():
    rng=random.Random(471205);N=bad=maxnodes=0;first=None
    for t in range(int(sys.argv[1]) if len(sys.argv)>1 else 2000):
        c=rng.randint(3,10);b=rng.randint(c+1,2*c+2);deg=2 if t%2 else min(c,4)
        data=make(c,b,rng,deg)
        if not data:continue
        nb,adj,aa=data;N+=1;r,p=rep_exists(c,b,nb,aa,rng)
        if r is False:
            bad+=1
            if first is None:
                first=(c,b,nb,adj,p);print('representative failure',first,flush=True)
        D,nodes=tds_exists(aa,c);maxnodes=max(maxnodes,nodes)
        if D is None:
            print('COUNTEREXAMPLE',c,b,nb,adj,'matching',p,'nodes',nodes,flush=True);return
        if t%1000==0:print(t,'valid',N,'rep fail',bad,'maxnodes',maxnodes,flush=True)
    print('DONE',N,'rep fail',bad,'maxnodes',maxnodes,'first',first,flush=True)
if __name__=='__main__':main()
