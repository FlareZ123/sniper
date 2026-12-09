"""Exact edge-envelope regression for the WOWII 310 equality companion."""
from itertools import combinations
from math import comb
import random
import networkx as nx
from transmission_equality import gamma_t


def bound(n, s):
    if s == 2:
        return comb(n,2)
    if n < 2*s-1:
        a, b = 2*n-3*s+1, 2*s-1-n
        assert a>=1 and b>=1
        if (a,b)==(1,1):
            return 6
        return n-1+comb(a+b-1,2)+(a-1)//2
    m,l=s-1,n-s
    return comb(l,2)+l+1+m//2-int(m>=4 and m%2==0)


def f(n,s):
    return n-1 if s==2 else max(3*(s-1),n+s-2)


def extremizer(n,s):
    G=nx.Graph();G.add_node(0)
    if s==2:
        return nx.complete_graph(n)
    if n<2*s-1:
        a,b=2*n-3*s+1,2*s-1-n
        if (a,b)==(1,1):return nx.cycle_graph(6)
        idx=1;L=[];tips=[]
        for length in [2]*a+[3]*b:
            L.append(idx);u=0
            for _ in range(length):
                G.add_edge(u,idx);u=idx;idx+=1
            if length==2:tips.append(u)
        G.add_edges_from(combinations(L[1:],2))
        G.add_edges_from(zip(tips[1::2],tips[2::2]))
    else:
        m,l=s-1,n-s
        L=list(range(1,l+1));B=list(range(l+1,l+m+1))
        G.add_edges_from((0,i) for i in L)
        G.add_edges_from(zip(L[:m],B))
        G.add_edges_from((u,v) for u,v in combinations(L,2) if not(u==1 and v<=m))
        if m==2:G.add_edge(*B)
        else:G.add_edges_from(zip(B[1::2],B[2::2]))
    assert len(G)==n
    return G


def atlas():
    maxima={};cnt=0
    for G in nx.graph_atlas_g():
        n=len(G)
        if n<3 or not nx.is_connected(G):continue
        cnt+=1;s=gamma_t(G)
        tau=min(sum(d.values()) for _,d in nx.all_pairs_shortest_path_length(G))
        if tau==f(n,s):
            key=(n,s);maxima[key]=max(maxima.get(key,0),G.number_of_edges())
    for key,v in maxima.items():assert v==bound(*key),(key,v,bound(*key))
    return cnt,sorted(maxima.items())


def witnesses():
    cnt=0
    for s in range(2,10):
        for n in range(max(3,(3*s+1)//2),min(17,2*s+4)+1):
            G=extremizer(n,s)
            assert G.number_of_edges()==bound(n,s),(n,s,G.edges())
            assert gamma_t(G)==s,(n,s,G.edges())
            assert min(sum(d.values()) for _,d in nx.all_pairs_shortest_path_length(G))==f(n,s)
            cnt+=1
    return cnt


def matchings(B):
    if not B:
        yield [];return
    x,*rest=B
    yield from matchings(rest)
    for y in rest:
        for M in matchings([z for z in rest if z!=y]):yield [(x,y)]+M


def partitions(l,m,lo=1):
    """All sorted positive fiber sizes with sum at most l."""
    if m==0:
        yield ();return
    for k in range(lo,l//m+1):
        for p in partitions(l-k,m-1,k):yield (k,)+p


def exact_dense_census(l,m):
    """Exhaustive all fiber sizes, B matchings and H graphs up to relabeling.
    Actual total domination checked by independent exhaustive size-m masks.
    Every such graph has gamma between m and m+1 by direct covering.
    """
    n=l+m+1;L=list(range(1,l+1));B=list(range(l+1,n))
    Hedges=list(combinations(L,2));maxe=-1;count=0
    full=(1<<n)-1
    sets=[tuple(D) for D in combinations(range(n),m)]
    for sizes in partitions(l,m):
        E=[(0,v) for v in L];offset=0
        for b,k in zip(B,sizes):
            E.extend((x,b) for x in L[offset:offset+k]);offset+=k
        for M in matchings(B):
            base=[0]*n
            for x,y in E+M:base[x]|=1<<y;base[y]|=1<<x
            # Only potentially covering target sets can be TDS. Filter
            # independent exhaustive m-subsets by this necessary condition.
            target=sum(1<<x for x in B)
            possible=[]
            for D in sets:
                union=0
                for x in D:union|=base[x]
                if union&target==target:possible.append(D)
            for mask in range(1<<len(Hedges)):
                adj=base.copy()
                for i,(x,y) in enumerate(Hedges):
                    if mask>>i&1:adj[x]|=1<<y;adj[y]|=1<<x
                td=False
                for D in possible:
                    union=0
                    for x in D:union|=adj[x]
                    if union==full:td=True;break
                if not td:maxe=max(maxe,len(E)+len(M)+mask.bit_count())
                count+=1
    assert maxe==bound(n,m+1),(l,m,maxe,bound(n,m+1))
    return count,maxe


if __name__=='__main__':
    print('atlas',atlas(),flush=True)
    print('extremizer witnesses',witnesses(),flush=True)
    for m in range(2,6):
        for l in range(m,min(5,m+3)+1):
            print('dense',l,m,exact_dense_census(l,m),flush=True)
