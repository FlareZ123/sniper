#!/usr/bin/env python3
"""Independent direct-component bold-homology calculation over GF(2).
Uses the original component basis, not connected-dominating supports.
NetworkX 3.6.1 graph atlas.
"""
from collections import Counter
import networkx as nx

def rank(columns):
    pivots={}
    for col in columns:
        while col:
            h=col.bit_length()-1
            if h in pivots: col ^= pivots[h]
            else:
                pivots[h]=col
                break
    return len(pivots)

def bold(adj):
    n=len(adj); full=(1<<n)-1
    def comp(s):
        cc=[]
        while s:
            t=s & -s; q=t
            while q:
                bit=q & -q; q^=bit
                frontier=adj[bit.bit_length()-1]&s&~t
                q|=frontier; t|=frontier
            cc.append(t); s^=t
        return cc
    c=[comp(s) for s in range(1<<n)]
    bases=[[] for _ in range(n+1)]
    for s in range(1,1<<n):
        for t in c[s]: bases[s.bit_count()].append((s,t))
    inds=[{v:i for i,v in enumerate(b)} for b in bases]
    dim=[len(b) for b in bases]
    ranks=[0]*(n+1)
    differentials=[[] for _ in range(n+1)]
    for k in range(1,n):
        columns=[]
        for s,t in bases[k]:
            col=0; outside=full^s
            while outside:
                b=outside&-outside; outside^=b
                s2=s|b
                t2=next(u for u in c[s2] if u&t)
                assert t2&t == t
                col ^= 1<<inds[k+1][(s2,t2)]
            columns.append(col)
        differentials[k]=columns
        ranks[k]=rank(columns)
    for k in range(1,n-1):
        for col in differentials[k]:
            image=0
            while col:
                b=col&-col;col^=b
                image^=differentials[k+1][b.bit_length()-1]
            assert image==0
    h=tuple(dim[k]-ranks[k]-ranks[k-1] for k in range(1,n+1))
    assert all(v>=0 for v in h)
    assert sum((-1)**(k+1)*v for k,v in enumerate(h))==sum((-1)**k*v for k,v in enumerate(dim))
    return h,dim,ranks

def adj(G):
    return [sum(1<<int(w) for w in G.neighbors(v)) for v in G.nodes()]

def main():
    atlas=nx.graph_atlas_g()
    counts=Counter(); zero=Counter(); examples=[]
    for i,G in enumerate(atlas):
        n=G.number_of_nodes()
        if not n:continue
        h,d,r=bold(adj(G))
        counts[n]+=1
        chi=sum((-1)**(k+1)*v for k,v in enumerate(h))
        if chi==0:
            zero[n]+=1
            if any(h):
                g6=nx.to_graph6_bytes(G,header=False).decode().strip()
                examples.append((i,n,G.number_of_edges(),g6,h,nx.is_connected(nx.complement(G))))
    print('atlas orders',dict(sorted(counts.items())))
    print('chi=0',dict(sorted(zero.items())))
    print('nonzero examples',len(examples))
    for e in examples:print(e)
    G=nx.complete_multipartite_graph(5,2)
    G.add_edges_from((i,(i+1)%5) for i in range(5))
    h,d,r=bold(adj(G))
    print('literal C5 join I2',h,d,r)
    assert h==(0,1,1,0,0,0,0)
    assert len(examples)==1 and examples[0][1]==7
    assert nx.is_isomorphic(G,atlas[examples[0][0]])
    print('unique minimum verified')

if __name__=='__main__':main()
