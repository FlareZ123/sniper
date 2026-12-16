#!/usr/bin/env python3
"""Independent exact subset-partition regressions. Requires NetworkX 3.x."""
from functools import lru_cache
from itertools import combinations
import random
import networkx as nx

def majority(G):
    n=len(G); A=[sum(1<<j for j in G[i]) for i in range(n)]
    q=[(x.bit_count()+1)//2 for x in A]; C=[[] for i in range(n)]
    for S in range(1,1<<n):
        T=S
        while T:
            x=T&-T;i=x.bit_length()-1;T-=x
            if (A[i]&S).bit_count()<q[i]:break
        else:C[(S&-S).bit_length()-1].append(S)
    @lru_cache(None)
    def dp(S):
        if not S:return 0
        return max((1+dp(S^T) for T in C[(S&-S).bit_length()-1] if T&S==T),default=-10000)
    return dp((1<<n)-1)

def check(G,expected,full_limit=3):
    G=nx.convert_node_labels_to_integers(G); base=majority(G);E=list(G.edges());tests=0
    for k in range(1,min(expected,full_limit+1)):
        for D in combinations(E,k):
            H=G.copy();H.remove_edges_from(D);v=majority(H);tests+=1
            assert v==base,(list(G.edges()),expected,D,base,v)
    witness=None
    for D in combinations(E,expected):
        H=G.copy();H.remove_edges_from(D);v=majority(H);tests+=1
        if v!=base:witness=D;break
    assert witness is not None
    return tests

def cycle(k,n):
    G=nx.Graph();G.add_nodes_from(range(n));G.add_edges_from((i,(i+j)%n) for i in range(n) for j in range(1,k+1));return G

def modules(t,d,seed):
    G=nx.Graph();ports=[];owner={};v=0
    for i in range(t+d):
        if i<t:
            Q=list(range(v,v+3));G.add_edges_from(combinations(Q,2));ports+=Q
        else:
            Q=list(range(v,v+4));G.add_edges_from((a,b) for a,b in combinations(Q,2) if (a,b)!=(Q[2],Q[3]));ports+=Q[2:]
        for x in Q:owner[x]=i
        v+=len(Q)
    rng=random.Random(seed)
    for _ in range(10000):
        P=ports[:];rng.shuffle(P);E=list(zip(P[::2],P[1::2]))
        if any(owner[a]==owner[b] for a,b in E):continue
        H=G.copy();H.add_edges_from(E)
        if nx.is_connected(H):return H
    raise ValueError('no pairing')

def main():
    cubic=[(nx.complete_graph(4),2),(nx.circular_ladder_graph(3),3)]
    for t,d in [(0,2),(2,1),(4,0),(0,3)]:
        for seed in range(2):cubic.append((modules(t,d,seed),2 if d else 3))
    count=0
    for G,v in cubic:count+=check(G,v);print('CUBIC',len(G),v,flush=True)
    print('CUBIC PASS',len(cubic),count,flush=True)
    cs=[(k,n) for k,n in [(1,4),(1,6),(1,8),(2,5),(2,6),(2,7),(2,8),(2,9),(2,10),(3,8),(3,9),(3,12),(4,10),(4,11)]]
    count=0
    for k,n in cs:
        h=k+1;r=n%h;v=3 if (k,n)==(1,4) else r+2
        count+=check(cycle(k,n),v);print('CYCLE',k,n,v,flush=True)
    print('CYCLE PASS',len(cs),count,flush=True)
if __name__=='__main__':main()
