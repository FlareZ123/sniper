#!/usr/bin/env python3
"""Exact scalar and small-block diagnostics for the near-feasibility maximum.
Requires networkx for its independent graph atlas; no test is a proof premise.
"""
from math import isqrt, comb
from random import Random
import networkx as nx


def ceildiv(a, b):
    return (a + b - 1) // b


def ceil_sqrt(a):
    return isqrt(a - 1) + 1


def scalar(C, L):
    assert C >= 16384 and 16384*C <= L*L and L <= C
    Q = ceildiv(8*C, L) + 4
    n = C+L+3
    assert 1024*Q <= L
    assert L >= 2*Q+6
    assert (Q-1)*(Q-2)+C < L*(Q-2)
    assert C < (Q+1)*(L-Q-2)
    assert L >= 3*isqrt(2*C)+1
    # Worst small exterior, and weakest possible nonneighbor and rank bounds.
    s = Q-1
    b = L+1-s
    B = ceildiv(4*n,b)+1
    assert 10*L*(B+1) <= 111*C
    assert n-C > 1440*(B+1)
    assert n-B-3 >= n.bit_length()
    assert n-B-3 > s
    # Large exterior and near-tree estimates.
    s = L-Q+1
    assert 2*(s-3) >= L
    m = (4*C)//L
    assert C >= 3*m+3
    assert 2+2*m <= s
    assert (3*C*C).bit_length() <= s


def n_connected(G):
    v = list(G)
    a = [sum(1 << j for j,w in enumerate(v) if G.has_edge(u,w)) for u in v]
    result=0
    for mask in range(1,1<<len(v)):
        todo=mask&-mask
        seen=todo
        while todo:
            x=todo&-todo
            todo-=x
            new=a[x.bit_length()-1]&mask&~seen
            seen|=new
            todo|=new
        result+=seen==mask
    return result


def count_rooted(G,v):
    return n_connected(G)-n_connected(G.subgraph(set(G)-{v}))


def check_block(G,v):
    H=G.subgraph(set(G)-{v})
    r=len(H)
    c=G.number_of_edges()-len(G)+1
    Z=set(H)-set(G[v])
    m=len(Z)
    if not m:return False
    k=r-m
    lam=H.number_of_edges()-r+1
    assert 0<=lam==c+m-r+1
    d=2**r-count_rooted(G,v)
    assert d>=m
    for z in Z:
        dz=G.degree(z)
        assert d>=2**(r-1-dz)
        Hz=H.subgraph(set(H)-{z})
        p=nx.number_connected_components(Hz)
        assert p>=dz-lam
        assert n_connected(Hz)<=2**(r-p)+p-2
        assert n_connected(Hz)<=2**(lam+1)*d+r
    assert n_connected(H)<=2**k+m*(2**(lam+1)*d+r)
    if d==1:
        assert m==1 and G.degree(next(iter(Z)))==r-1
    return True


def kernel(G,M):
    # Construct the exact finite obstruction used by the isolation lemma.
    lows=[v for v in G if G.degree(v)<=3]
    supports={v:set(G[v])|{v} for v in lows}
    S0=set()
    pack=[]
    for v in lows:
        if supports[v].isdisjoint(S0):
            pack.append(v)
            S0.update(supports[v])
    if len(pack)>=11:
        return 'disjoint'
    S=set(S0)
    for a in S0:
        P=set()
        count=0
        for v in lows:
            if v in S0 or supports[v]&S0!={a}:continue
            petal=supports[v]-{a}
            if petal.isdisjoint(P):
                P.update(petal)
                count+=1
        if count>=M:return 'sunflower'
        S.update(P)
    assert len(S)<=120*M
    assert all(len(set(G[v])&S)>=2 for v in lows if v not in S)
    n=len(G)
    c=G.number_of_edges()-n+1
    assert 2*(n-c)+2<=4*len(S)
    return 'kernel'


def main():
    assert 128*15**11<=63*16**11
    assert 2*7**6<=8**6
    rng=Random(492590)
    cases=0
    for C in list(range(16384,22000))+[2**a for a in range(14,61)]+[rng.randrange(16384,10**18) for _ in range(5000)]:
        lo=ceil_sqrt(16384*C)
        for L in {lo, C, (lo+C)//2, rng.randrange(lo,C+1)}:
            scalar(C,L)
            cases+=1
    blocks=0
    kinds={'disjoint':0,'sunflower':0,'kernel':0}
    for G in nx.graph_atlas_g():
        if len(G)<3 or not nx.is_connected(G):continue
        if nx.is_biconnected(G):
            for v in G: blocks+=check_block(G,v)
        for M in (1,2,3,6): kinds[kernel(G,M)]+=1
    # Sparse large stars with and without a remote nonneighbor, and paths.
    for p in (12,30,100,1000,10000):
        G=nx.star_graph(p)
        for M in (2,6,12):kinds[kernel(G,M)]+=1
        G.add_edge(1,p+1)
        for M in (2,6,12):kinds[kernel(G,M)]+=1
        G=nx.path_graph(p)
        for M in (2,6,12):kinds[kernel(G,M)]+=1
    print('PASS exact_probability_constants=2 scalar_parameter_cases=%d'%cases)
    print('PASS rooted_nonuniversal_atlas_blocks=%d kernel_branches=%s'%(blocks,kinds))

if __name__=='__main__':main()
