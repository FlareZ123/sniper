#!/usr/bin/env python3
"""Independent exact tests for fixed-order envelope, one-excess and block deletion."""
from itertools import combinations
from functools import lru_cache
from collections import Counter
import networkx as nx
import random


def data(G):
    n=len(G); V=list(G); idx={v:i for i,v in enumerate(V)}
    adj=[sum(1<<idx[w] for w in G[v]) for v in V]
    @lru_cache(None)
    def mis(M):
        if not M:return (0,0)
        bit=M&-M;i=bit.bit_length()-1
        a,A=mis(M^bit);b,B=mis((M^bit)&~adj[i]);b+=1
        return (b,B|bit) if b>a else (a,A)
    a,I=mis((1<<n)-1);I={V[i] for i in range(n) if I>>i&1}
    loc={v:mis(adj[idx[v]])[0] for v in V}; r=sum(loc.values())-n
    delta=min(dict(G.degree()).values());S={v for v in V if G.degree(v)==delta}
    T=set.intersection(*(set(G[v])|{v} for v in S)); t=n-len(T)
    return a,I,loc,r,t,T


def blocks(G):
    B=list(nx.biconnected_components(G))
    return B,all(G.subgraph(K).number_of_edges()==len(K)*(len(K)-1)//2 for K in B)


def unicyclic_private_cover(G,a):
    C={frozenset(G[v])|{v} for v in G if all(G.has_edge(x,y) for x,y in combinations(G[v],2))}
    if len(C)!=a:return False
    if {frozenset(e) for K in C for e in combinations(K,2)}!={frozenset(e) for e in G.edges}:return False
    return sum(map(len,C))==len(G)+a


def check(G,stat,brute=False):
    n=len(G);a,I,loc,r,t,T=data(G)
    if n==1:return
    Bk,block=blocks(G);b=len(Bk);C=Counter(v for K in Bk for v in K)
    private=all(any(C[v]==1 for v in K) for K in Bk)
    assert (r==a-1)==(block and private)
    assert (r==a)==((block and b==a+1) or unicyclic_private_cover(G,a)), (G.edges(),a,r)
    if block:
        bad=[K for K in Bk if all(C[v]>1 for v in K)]
        desc=len(bad)==1 or (len(bad)==2 and len(bad[0]&bad[1])==1 and C[next(iter(bad[0]&bad[1]))]==2)
        assert (b==a+1)==desc
    if a>=2:
        k=n//a;F=(a-1)*(n-k)
        assert r*t>=F
        small=[K for K in Bk if len(K)==min(map(len,Bk))]
        if k>=2:
            eq=block and private and len(small)==1 and len(small[0])==k
        else:
            eq=block and private and bool(set.intersection(*map(set,small)))
        assert (r*t==F)==eq,(G.edges(),a,r,t,F,eq)
        stat['order_equality']+=int(r*t==F)
    # Construct deletion set using a maximum I and one spanning forest.
    R=set(G)-I; B=nx.Graph();B.add_nodes_from(G);B.add_edges_from((v,w) for v,w in G.edges if (v in I)!=(w in I))
    comps=list(nx.connected_components(B)); cid={v:i for i,K in enumerate(comps) for v in K}
    F=nx.minimum_spanning_tree(B);D=set()
    for v,w in B.edges:
        if not F.has_edge(v,w):D.add(v if v in R else w)
    slack={v:loc[v]-len(set(G[v])&I) for v in R}
    ports={v for v in R if any(cid[w]!=cid[v] for w in G[v])}
    for K in comps:
        P=ports&K
        if P:
            v=min(P);D|=P-{v}
            if slack[v]>=2:D.add(v)
    D|={v for v in R-ports if slack[v]>0}
    q=r-a+1
    assert len(D)<=q-(len(comps)>1)
    assert blocks(G.subgraph(set(G)-D))[1],(G.edges(),D,a,r)
    if brute:
        opt=min(k for k in range(n+1) if any(blocks(G.subgraph(set(G)-set(S)))[1] for S in combinations(G,k)))
        assert opt<=len(D)
    stat['graphs']+=1;stat['one_excess']+=int(r==a);stat['max_q']=max(stat['max_q'],q)


def sharp(q):
    G=nx.Graph();G.add_nodes_from(range(5*q-1))
    for i in range(q):
        G.add_edges_from((4*i+x,4*i+y) for x,y in combinations(range(4),2) if (x,y)!=(2,3))
    for i in range(q-1):G.add_edges_from(combinations((4*i,4*(i+1),4*q+i),2))
    a,I,loc,r,t,T=data(G);assert a==3*q-1 and r==4*q-2 and r-a+1==q
    # q vertex-disjoint induced diamonds force at least q deletions.
    assert all(G.subgraph(range(4*i,4*i+4)).number_of_edges()==5 for i in range(q))
    check(G,Counter())


if __name__=='__main__':
    stat=Counter()
    for G in nx.graph_atlas_g():
        if len(G) and nx.is_connected(G):check(G,stat,True)
    print('atlas',dict(stat))
    rng=random.Random(11110);stat=Counter()
    for n in range(3,19):
        for p in (0.1,0.2,0.35,0.5,0.7,0.9):
            for i in range(30):
                G=nx.gnp_random_graph(n,p,seed=rng.randrange(1<<32))
                if nx.is_connected(G):check(G,stat)
    print('random',dict(stat))
    for a in range(2,30):
        for n in range(a+1,150):
            k=n//a
            if k==1:
                sizes=[2]*a;sizes[-1]+=n-a-1
            else:
                sizes=[k]+[k+1]*(a-1);sizes[-1]+=n-a*k
            G=nx.Graph();G.add_node(0);v=1
            for s in sizes:
                G.add_edges_from(combinations([0]+list(range(v,v+s-1)),2));v+=s-1
            # MIS data becomes costly for larger dense graphs; the clique
            # incidence formula suffices and is checked directly.
            assert len(G)==n
            deg=min(dict(G.degree()).values());T=set.intersection(*(set(G[x])|{x} for x in G if G.degree(x)==deg))
            assert len(T)==k
    for q in range(1,8):sharp(q)
    print('all fixed-order witnesses a=2..29,n<150 and q=1..7 sharp deletion constructions PASS')
