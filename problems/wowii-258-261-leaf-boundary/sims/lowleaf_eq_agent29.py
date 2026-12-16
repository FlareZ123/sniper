#!/usr/bin/env python3
"""Exhaustive connected graphs of maximum spanning-tree leaf count <=3.
Requires Python 3 and NetworkX. Isomorphism dedup is exact, WL only buckets.
"""
from itertools import combinations
from collections import defaultdict
import networkx as nx

def four_leaf_tree(g):
    if max(dict(g.degree()).values()) >= 4:
        return True
    branch = [v for v in g if g.degree(v) == 3]
    for u,v in combinations(branch, 2):
        for A in combinations(set(g[u])-{v}, 2):
            for B in combinations(set(g[v])-{u}, 2):
                if len(set(A+B)) != 4:
                    continue
                if nx.has_path(g.subgraph(set(g)-set(A+B)),u,v):
                    return True
    return False

def extend(g):
    n=len(g)
    eligible=[v for v in g if g.degree(v)<3]
    for k in range(1,min(3,len(eligible))+1):
        for S in combinations(eligible,k):
            h=g.copy();h.add_node(n);h.add_edges_from((n,v) for v in S)
            if not four_leaf_tree(h): yield h

def parameters(g):
    n=len(g)
    N=[sum(1<<u for u in g[v]) for v in range(n)]
    full=(1<<n)-1
    unions=[0]*(1<<n)
    t=n
    for s in range(1,1<<n):
        low=s&-s;v=low.bit_length()-1
        unions[s]=unions[s^low]|N[v]
        if unions[s]==full:t=min(t,s.bit_count())
    ds=dict(g.degree());e=nx.eccentricity(g);L=max(ds.values())
    L=max(2,L)
    M=sum(1<<v for v in g if ds[v]==max(ds.values()))
    B=sum(1<<v for v in g if e[v]==max(e.values()))
    S=sum(1<<v for v in g if ds[v]==2)
    b=[(unions[x]&~x).bit_count() for x in (M,B,S)]
    bmax=max((unions[x]&~x).bit_count() for x in range(1<<n))
    return L,t,b,bmax

def main():
    graphs=[nx.path_graph(2)]
    print('n,count,maxleaf3,equality all-subsets,eq M,B,S at L=3,t>=3',flush=True)
    for n in range(2,14):
        q=[0,0,0,0];witnesses=[]
        if n in (9,13):
            for g in graphs:
                L,t,b,bmax=parameters(g)
                if L==3 and t>=3 and 2*bmax==L*t:
                    q[0]+=1
                    w=(nx.to_graph6_bytes(g,header=False).strip().decode(),t,b,bmax,tuple(sorted(dict(g.degree()).values())))
                    witnesses.append(w)
                if L==3 and t>=3:
                    for i,bi in enumerate(b):q[1+i]+=2*bi==L*t
        print(n,len(graphs),sum(max(dict(g.degree()).values())==3 for g in graphs),q,flush=True)
        for w in witnesses:print('EQ',w,flush=True)
        if n==13:break
        buckets=defaultdict(list)
        for g in graphs:
            for h in extend(g):
                key=nx.weisfeiler_lehman_graph_hash(h,iterations=5)
                if not any(nx.is_isomorphic(h,j) for j in buckets[key]):buckets[key].append(h)
        graphs=[h for bucket in buckets.values() for h in bucket]

if __name__=='__main__':main()
