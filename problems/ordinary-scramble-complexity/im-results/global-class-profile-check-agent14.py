#!/usr/bin/env python3
"""Finite regression for global-charge unary replacements and bounded-td grouping."""
from collections import Counter, defaultdict
from itertools import combinations
from random import Random
import json, networkx as nx
from importlib.util import spec_from_file_location, module_from_spec
from pathlib import Path
source = Path(__file__).with_name("unary-terminal-profile-check-agent14.py")
if not source.exists(): source = Path(__file__).with_name("unary_terminal_profile_check.py")
spec = spec_from_file_location("unary_checker", source)
u = module_from_spec(spec); spec.loader.exec_module(u)
graph, oracle, subsets, glue, context, random_connected = (u.graph,u.oracle,u.subsets,u.glue,u.context,u.random_connected)

def unary(W,p,r):
    T=frozenset(range(p));I=frozenset(W)-T;cuts={}
    for Q in subsets(T):
        rows=[]
        for U in subsets(I):
            X=Q|U
            c=sum(d['w'] for u,v,d in W.edges(data=True) if (u in X)!=(v in X))
            rows.append((X,c))
        cuts[Q]=rows
    qs=list(cuts);mu=tuple(min(r,min(c for X,c in cuts[Q])) for Q in qs)
    prof=[]
    for h in range(p):
        types=set()
        for H in combinations(sorted(I),h):
            H=frozenset(H);row=[]
            for S in qs:
                if not S:continue
                comps=list(nx.connected_components(W.subgraph(set(W)-(T-S)-H)))
                rooted=[frozenset(C) for C in comps if C&S]
                part=tuple(sorted(tuple(sorted(C&S)) for C in rooted))
                trace=frozenset().union(*rooted)
                vals=tuple(min([r]+[c for X,c in cuts[Q] if trace<=X]) for Q in qs if S<=Q)
                row.append((part,vals))
            types.add(tuple(row))
        prof.append(frozenset(types))
    return mu,tuple(prof)

def classes(W,d):
    # Small exact oracle; use Gomory-Hu tree in a polynomial implementation.
    lab={v:[] for v in W}
    for S in subsets(W):
        if not S or len(S)==len(W):continue
        c=sum(w['w'] for u,v,w in W.edges(data=True) if (u in S)!=(v in S))
        if c<d:
            for v in W:lab[v].append(v in S)
    sets=defaultdict(set)
    for v,l in lab.items():sets[tuple(l)].add(v)
    C=list(sets.values());which={v:i for i,S in enumerate(C) for v in S}
    Q=nx.Graph();Q.add_nodes_from(range(len(C)))
    for u,v,w in W.edges(data=True):
        a,b=which[u],which[v]
        if a==b:continue
        if Q.has_edge(a,b):Q[a][b]['w']+=w['w']
        else:Q.add_edge(a,b,w=w['w'])
    assert all(w['w']<d for _,_,w in Q.edges(data=True))
    return C,which,Q

def elimination(Q):
    parent={};depth={}
    def go(V,a,l):
        for C in nx.connected_components(Q.subgraph(V)):
            x=max(C,key=lambda x:(Q.subgraph(C).degree(x),-x));parent[x]=a;depth[x]=l
            go(set(C)-{x},x,l+1)
    go(set(Q),None,1);return parent,depth

def partition(W,T,d):
    C,which,Q=classes(W,d);parent,depth=elimination(Q);D=max(depth.values())
    S=set()
    for v in T:
        x=which[v]
        while x is not None:S.add(x);x=parent[x]
    assert S
    rounds=0
    while True:
        mixed=[];paircount=Counter()
        for B in nx.connected_components(Q.subgraph(set(Q)-S)):
            N={v for u in B for v in Q[u] if v in S}
            assert N
            if len(N)>1:
                mixed.append(min(B,key=lambda x:depth[x]))
                for pair in combinations(sorted(N),2):paircount[pair]+=1
        assert all(v<=d-1 for v in paircount.values())
        if not mixed:break
        assert len(mixed)<=(d-1)*len(S)*(len(S)-1)//2
        assert all(parent[x] in S for x in mixed)
        S.update(mixed);rounds+=1;assert rounds<=D
    groups={x:set(C[x]) for x in S}
    for B in nx.connected_components(Q.subgraph(set(Q)-S)):
        N={v for u in B for v in Q[u] if v in S};assert len(N)==1
        x=next(iter(N))
        for b in B:groups[x].update(C[b])
    U=list(groups.values());owner={v:i for i,g in enumerate(U) for v in g};assert set(owner)==set(W)
    assert all(u in C[which[u]] and which[u] in S and which[v] in S for u,v in W.edges() if owner[u]!=owner[v])
    for x,g in groups.items():
        B=(set(T)&g)|{u for u in g for v in W[u] if v not in g}
        assert B<=C[x] and B
        assert all(set(c)&B for c in nx.connected_components(W.subgraph(g)))
    return U,len(C),len(S),D,rounds

def relabel(W,B):
    B=sorted(B);order=B+sorted(set(W)-set(B));return nx.relabel_nodes(W,{v:i for i,v in enumerate(order)},copy=True),B

def join(W,U,B,V):
    W2=W.copy();W2.remove_nodes_from(set(U)-set(B))
    W2.remove_edges_from([(u,v) for u,v in W2.edges() if u in B and v in B])
    base=max(W2,default=-1)+1;mp={i:v for i,v in enumerate(B)}
    mp.update({i:base+i-len(B) for i in V if i>=len(B)})
    W2.add_nodes_from(mp.values());W2.add_weighted_edges_from(((mp[u],mp[v],w['w']) for u,v,w in V.edges(data=True)),weight='w')
    return W2

def remap_terminals(W,T):
    T=list(T);order=T+sorted(set(W)-set(T));return nx.relabel_nodes(W,{v:i for i,v in enumerate(order)},copy=True)

def run():
    rng=Random(142003);stats=Counter();table={}
    def add(W,b,r):
        if any(not (set(C)&set(range(b))) for C in nx.connected_components(W)):return
        key=(b,r,unary(W,b,r))
        if key not in table or len(W)<len(table[key]):table[key]=W
    for n in range(1,6):
        es=list(combinations(range(n),2))
        for z in range(1<<len(es)):
            W=graph(n,[(u,v,1) for i,(u,v) in enumerate(es) if z>>i&1])
            for b in range(1,min(3,n)+1):
                for r in (3,4,5):add(W,b,r)
    print('table',len(table),flush=True)
    for i in range(1200):
        p=rng.choice([2,3,4]);r=rng.choice([p,p+1,p+2]);n=rng.randrange(p,min(p+5,9));W=random_connected(n,rng,(1,1,1,2,3,4));T=set(range(p));d=min(p,r)
        U,m,s,D,rounds=partition(W,T,d)
        stats['partition_checks']+=1;stats['classes']+=m;stats['selected_classes']+=s;stats['absorbed_classes']+=m-s;stats['rounds']+=rounds
        W2=W.copy();repls=[]
        for R in U:
            B=(T&R)|{u for u in R for v in W[u] if v not in R};b=len(B)
            if b>3 or len(R)>7:continue
            Z,BB=relabel(W.subgraph(R).copy(),B);key=(b,r,unary(Z,b,r));V=table.get(key)
            if V is None or len(V)>=len(Z):continue
            mu=key[2][0];qs=list(subsets(range(b)));low=any(c<min(p,r) for q,c in zip(qs,mu) if q and len(q)<b)
            repls.append((R,BB,V));stats['region_replacements']+=1;stats['low_local_replacements']+=low
        if not repls:continue
        R,BB,V=rng.choice(repls);W2=join(W,R,BB,V)
        X=remap_terminals(W,T);Y=remap_terminals(W2,T);A,protected=context(rng,p,r,r);nn,e=glue(A,X,p);mm,f=glue(A,Y,p)
        ans=oracle(nn,e,r,r,protected);ans2=oracle(mm,f,r,r,protected)
        assert ans==ans2,(p,r,W.edges(data=True),W2.edges(data=True),A,protected,ans,ans2)
        stats['partition_replacement_checks']+=1;stats['partition_yes']+=ans
    # Fixed equal-unary-profile graph pairs from low-connectivity search.
    data=[]
    def pair(rs,W,X):
        for r in rs:data.append(dict(p=3,r=r,W=W,X=X))
    pair([3,4,5],[[0,1,1],[0,2,1],[0,4,1],[1,3,1],[3,4,1]],[[0,1,1],[0,2,1],[0,3,1],[0,4,1],[1,3,1]])
    pair([4,5],[[0,1,1],[0,2,1],[0,4,1],[1,2,1],[1,3,1],[3,4,1]],[[0,1,1],[0,2,1],[0,3,1],[0,4,1],[1,2,1],[1,3,1]])
    pair([3,4,5],[[0,2,1],[0,3,1],[0,4,1],[1,3,1],[1,4,1],[3,4,1]],[[0,2,1],[0,3,1],[0,4,1],[1,3,1],[1,4,1]])
    pair([4,5],[[0,1,1],[0,2,1],[0,3,1],[0,4,1],[1,3,1],[1,4,1],[3,4,1]],[[0,1,1],[0,2,1],[0,3,1],[0,4,1],[1,3,1],[1,4,1]])
    pair([5],[[0,1,1],[0,2,1],[0,3,1],[0,4,1],[1,2,1],[1,3,1],[1,4,1],[3,4,1]],[[0,1,1],[0,2,1],[0,3,1],[0,4,1],[1,2,1],[1,3,1],[1,4,1]])
    pair([3],[[0,1,1],[0,2,2],[2,3,2]],[[0,1,1],[0,2,1],[0,3,1],[2,3,1]])
    for i in range(600):
        row=rng.choice(data);b=row['p'];r=row['r'];p=rng.choice([2,3]);d=min(p,r)
        W=graph(1+max(max(u,v) for u,v,w in row['W']),row['W']);V=graph(1+max(max(u,v) for u,v,w in row['X']),row['X'])
        assert unary(W,b,r)==unary(V,b,r)
        mu=unary(W,b,r)[0];qs=list(subsets(range(b)))
        stats['forced_low_local_checks']+=any(c<d for q,c in zip(qs,mu) if q and len(q)<b)
        z=len(W);zz=len(V)
        for u in range(b):W.add_edge(z,u,w=d);V.add_edge(zz,u,w=d)
        T=list(range(p-1))+[z];TT=list(range(p-1))+[zz]
        X=remap_terminals(W,T);Y=remap_terminals(V,TT)
        A,protected=context(rng,p,r,r);nn,e=glue(A,X,p);mm,f=glue(A,Y,p)
        ans=oracle(nn,e,r,r,protected);ans2=oracle(mm,f,r,r,protected)
        assert ans==ans2,(row,p,r,A,protected,ans,ans2)
        stats['global_charge_checks']+=1;stats['global_charge_yes']+=ans
    print(json.dumps({'profiles':len(table),'stats':dict(stats)},sort_keys=True,indent=2))
if __name__=='__main__':run()
