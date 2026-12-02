#!/usr/bin/env python3
"""Exact replay of 2-separator atom elimination; synthetic packet-obstructed rows."""
import argparse
import random
from collections import Counter
from itertools import combinations
import networkx as nx

def atoms(H):
    """Split along actual 2-cuts, completing each adhesion to an edge."""
    bags=[]; T=nx.Graph()
    def rec(K):
        start=len(bags)
        if len(K)>3:
            vs=sorted(K); ix={v:i for i,v in enumerate(vs)}
            nbr=[sum(1<<ix[w] for w in K[v]) for v in vs]; allmask=(1<<len(vs))-1
            for i,j in combinations(range(len(vs)),2):
                a,b=vs[i],vs[j]; left=allmask^((1<<i)|(1<<j)); comps=[]
                while left:
                    front=left&-left; comp=0
                    while front:
                        comp|=front; left&=~front; nxt=0
                        while front:
                            bit=front&-front; front^=bit; nxt|=nbr[bit.bit_length()-1]
                        front=nxt&left
                    comps.append(comp)
                if len(comps)>1:
                    cc=[{v for i,v in enumerate(vs) if (m>>i)&1} for m in comps]
                    roots=[]
                    for X in cc:
                        J=K.subgraph(X|{a,b}).copy();J.add_edge(a,b)
                        child=rec(J);roots.append(next(i for i in child if {a,b}<=bags[i]))
                    T.add_edges_from((roots[0],x) for x in roots[1:]);return list(range(start,len(bags)))
        i=len(bags);bags.append(set(K));T.add_node(i);return [i]
    rec(H)
    assert nx.is_tree(T)
    assert all(len(bags[i]&bags[j])==2 for i,j in T.edges)
    for v in H:assert nx.is_connected(T.subgraph([i for i,X in enumerate(bags) if v in X]))
    assert all(any({u,v}<=X for X in bags) for u,v in H.edges)
    return bags,T

def check(H, rows, p=None):
    h,r=len(H),len(rows); D=set(range(h,h+r)); rows={h+i:set(R) for i,R in enumerate(rows)}
    assert nx.is_biconnected(H)
    L=nx.MultiGraph();L.add_nodes_from(H)
    for b,R in rows.items():
        if len(R)==2:L.add_edge(*R,key=b)
    unspoiled=[]
    for U in nx.connected_components(L):
        if L.subgraph(U).number_of_edges()!=len(U)-1:continue
        if any(len(R-U)<=1 for R in rows.values() if len(R)!=2):continue
        unspoiled.append(U)
        assert len(U)>=2
        assert not nx.is_connected(H.subgraph(set(H)-U)) or any(len(set(H[v])-U)<=1 for v in U)
    assert len(unspoiled)>=h-r
    pairs=[U for U in unspoiled if len(U)==2]
    assert len(pairs)>=2*h-3*r
    bags,T=atoms(H);root=next(i for i,X in enumerate(bags) if p is None or p in X)
    parent={root:None}
    for v,w in nx.bfs_edges(T,root):parent[w]=v
    adj={v:set(H[v]) for v in H}
    adj.update({b:(D-{b})|R for b,R in rows.items()})
    for b,R in rows.items():
        for v in R:adj[v].add(b)
    for X in bags:
        for v in X:adj[v].update(X-{v})
    s=sum(len(R)==2 for R in rows.values());assert h<=2*s
    spoil={b for b,R in rows.items() if len(R)==2}
    width=0; stats=Counter();stats['atoms']=len(bags);stats['pairs']=len(pairs)
    for i in reversed(list(parent)):
        X=bags[i]; n=len(X)
        if n>=4:
            stats['large_atoms']+=1
            assert n<=h-len(pairs) and 2*n<=3*r
            for U in pairs:
                if U<=X:
                    assert all(H.degree(v)>2 for v in U)
                    comps=list(nx.connected_components(H.subgraph(set(H)-U)))
                    assert any(K.isdisjoint(X) for K in comps)
        keep=({p} if p is not None else set()) if parent[i] is None else X&bags[parent[i]]
        cand=X-keep; remain=set(X); active=set()
        assert all(len(adj[b]&X)<=4 for b in spoil)
        E=sum(len(rows[b]-X) for b in spoil)
        assert E<=2*s-n
        assert sum(len(adj[b]&X) for b in spoil)<=2*s+E
        if n>=4: assert 2*(n+r-s)<=3*r
        while cand:
            v=min(cand,key=lambda v:(len(adj[v]&(spoil-active)),v));new=adj[v]&(spoil-active)
            if len(new)>=2:stats['high_steps']+=1
            assert adj[v]<=(remain-{v})|D
            d=len(adj[v]);width=max(width,d)
            assert d<=max(r+2,(3*r+5)//2)
            for w in adj[v]:adj[w].update(adj[v]-{w});adj[w].discard(v)
            del adj[v];cand.remove(v);remain.remove(v);active.update(new)
    assert set(adj)==D|({p} if p is not None else set())
    return width,stats,max(map(len,bags))

def make(rng,m,extra=True):
    sizes=[rng.randrange(2,5) if extra else 2 for _ in range(m)]
    H=nx.complete_graph(sum(sizes));rows=[];offset=0;earroots=[]
    for size in sizes:
        group=list(range(offset,offset+size));offset+=size
        for v in group[1:]: rows.append({group[0],v})
        earlen=rng.randrange(2,5) if extra else 2
        ear=list(range(len(H),len(H)+earlen));earroots.append(ear[0])
        H.add_edges_from(zip([group[0]]+ear,ear+[group[1]]))
        for v,w in zip(ear,ear[1:]):rows.append({v,w})
    if extra:
        for _ in range(rng.randrange(m+1)):
            a,b=rng.sample(earroots,2);rows.append({a,b})
        for _ in range(rng.randrange(m+1)):
            rows.append(set(rng.sample(list(H),rng.randrange(3,min(len(H),7)+1))))
    return H,rows

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--seed',type=int,default=418902);ap.add_argument('--trials',type=int,default=100);a=ap.parse_args();rng=random.Random(a.seed);stats=Counter()
    for m in range(2,18):
        H,rows=make(rng,m,False);w,s,n=check(H,rows,rng.choice(list(H)));assert n==2*m;stats.update(s)
    for _ in range(a.trials):
        H,rows=make(rng,rng.randrange(2,12));w,s,n=check(H,rows,rng.choice(list(H)) if rng.random()<.5 else None);stats.update(s)
    print('seed',a.seed,'random instances',a.trials,'tight atom family',16,dict(stats),'PASS')
if __name__=='__main__':main()
