#!/usr/bin/env python3
"""Deterministic O(k)-coloring of arbitrary trees, k = optimal region-pi budget.
Requires NetworkX. See tree-approx-agent75.md for analytic approximation proof.
"""
from collections import defaultdict, Counter
from math import isqrt
import random
import networkx as nx
from check_region_pi_agent75 import debruijn, valid


def ceil_root(n, d):
    a,b=0,max(1,n)
    while b-a>1:
        m=(a+b)//2
        if m**d>=n:b=m
        else:a=m
    return b


def approximate(T):
    n=len(T)
    assert nx.is_tree(T)
    if n<=2:return {v:('small',i) for i,v in enumerate(T)},1
    p=ceil_root(n,3)
    L=sum(T.degree(v)==1 for v in T)
    max_leaf=max(sum(T.degree(w)==1 for w in T[v]) for v in T)
    q=max(ceil_root(L,2),p,max_leaf+2)
    if max(dict(T.degree()).values())<=2:
        v=next(v for v in T if T.degree(v)==1)
        path=list(nx.dfs_preorder_nodes(T,v));w=debruijn(p)
        return {v:('B',i%4,w[i]) if i else ('fresh',) for i,v in enumerate(path)},q
    root=next(v for v in T if T.degree(v)>=3)
    R=nx.bfs_tree(T,root);order=list(R);dep={root:0};par={}
    for v in order[1:]:
        par[v]=next(R.predecessors(v));dep[v]=dep[par[v]]+1
    special={v for v in T if T.degree(v)!=2}
    S=set(special);chains=[]
    for u in order:
        if u not in special:continue
        for v in R[u]:
            chain=[]
            while v not in special:
                chain.append(v);v=next(iter(R[v]))
            S.update(chain[:2]);S.update(chain[-2:]);chains.append((u,chain,v))
    assert len(S)<=10*L
    # Compress bulk segments to virtual edges.
    P=nx.DiGraph();P.add_nodes_from(S)
    paths=[];w=debruijn(p);offset=0;bulk={};group={}
    for u,chain,v in chains:
        seq=[u]+chain+[v];positions=[i for i,x in enumerate(seq) if x in S]
        for a,b in zip(positions,positions[1:]):
            x,y=seq[a],seq[b];P.add_edge(x,y)
            if b==a+1:continue
            seg=seq[a+1:b];paths.append((x,seg,y))
            vals=w[offset:offset+len(seg)];offset+=len(seg)
            for z,c in zip(seg,vals):bulk[z]=('B',dep[z]%4,c)
            if len(seg)>=2:
                assert x not in group and y not in group
                group[x]=('top',vals[0],vals[1]);group[y]=('bottom',vals[-2],vals[-1])
    assert nx.is_tree(P.to_undirected()) and len(bulk)==n-len(S)
    assert max(Counter(group.values()).values(),default=0)<=p
    # Identifier edges.
    E=set();kind={};marked=set()
    for v in S:
        if v==root:kind[v]='root';continue
        if T.degree(v)==1:
            kind[v]='leaf';E.add((par[v],v));continue
        children=[x for x in R[v] if x in S]
        if children:
            x=children[0];kind[v]='plus';marked.add(x);E.add((v,x))
        else:
            assert par[v] in S
            kind[v]='minus';E.add((par[v],v))
    for x,seg,y in paths:
        E.add((x,y)) # harmless also for segments of length >=2
    assert E<=set(P.edges())
    weights=Counter(x for x,y in E)
    assert max(weights.values(),default=0)<=q
    c={root:('root',)};loads=Counter({c[root]:weights[root]})
    used_children=defaultdict(set);used_groups=defaultdict(set)
    for v in nx.bfs_tree(P,root):
        if v==root:continue
        u=next(P.predecessors(v));base=(kind[v],int(v in marked),dep[v]%4)
        for a in range(10*q):
            cv=(*base,a)
            if loads[cv]+weights[v]>4*q:continue
            if (u,v) in E and cv in used_children[c[u]]:continue
            if v in group and cv in used_groups[group[v]]:continue
            break
        else:raise AssertionError(('palette exhausted',v,q))
        c[v]=cv;loads[cv]+=weights[v]
        if (u,v) in E:used_children[c[u]].add(cv)
        if v in group:used_groups[group[v]].add(cv)
    c.update(bulk)
    assert len(c)==n and len(set(c.values()))<=244*q+1
    return c,q


def check():
    cases=0;max_ratio=0
    for n in range(2,15):
        for T in nx.nonisomorphic_trees(n):
            c,q=approximate(T);assert valid(T,c),(T.edges,c)
            cases+=1;max_ratio=max(max_ratio,len(set(c.values()))/q)
    print('all unlabeled trees to 14:',cases,'max colors/q',max_ratio)
    rng=random.Random(75);cases=0
    for n in (20,50,100,200,500,1000,5000):
        for _ in range(20):
            T=nx.from_prufer_sequence([rng.randrange(n) for _ in range(n-2)])
            # Independently subdivide a random selection of edges, creating long bulk paths.
            for u,v in list(T.edges):
                if rng.random()<0.2:
                    T.remove_edge(u,v);r=rng.randint(1,12);seq=[u]+list(range(len(T),len(T)+r))+[v]
                    T.add_edges_from(zip(seq,seq[1:]))
            c,q=approximate(T);assert valid(T,c);cases+=1
            max_ratio=max(max_ratio,len(set(c.values()))/q)
    print('random subdivided trees:',cases,'max colors/q',max_ratio)
    # High degree but no leaf bottleneck: many long spokes.
    for degree in (10,100,1000,5000):
        for length in (2,3,5,6,9,20):
            T=nx.Graph();T.add_node(0)
            for j in range(degree):
                seq=[0]+list(range(1+j*length,1+(j+1)*length));T.add_edges_from(zip(seq,seq[1:]))
            c,q=approximate(T);assert valid(T,c);max_ratio=max(max_ratio,len(set(c.values()))/q)
    print('high-degree subdivided stars: 24; max colors/q',max_ratio)


if __name__=='__main__':check()
