#!/usr/bin/env python3
"""Exhaustive subset diagnostic for independent-twin blow-up reduction."""
import networkx as nx,random,itertools

def study(g,roots=None):
    n=len(g);adj=[sum(1<<j for j in g[i]) for i in range(n)];full=(1<<n)-1
    a=[0]*(1<<n);ind=[False]*(1<<n);ind[0]=1;neigh=[0]*(1<<n)
    for s in range(1,1<<n):
        x=(s&-s).bit_length()-1;t=s&(s-1)
        a[s]=max(a[t],1+a[t&~adj[x]]);ind[s]=ind[t] and not(adj[x]&t);neigh[s]=neigh[t]|adj[x]
    def cds(s):
        if s|neigh[s]!=full:return False
        seen=s&-s;q=seen
        while q:
            x=(q&-q).bit_length()-1;q&=q-1;new=adj[x]&s&~seen;seen|=new;q|=new
        return seen==s
    gamma=next(k for k in range(1,n) if any(cds(sum(1<<j for j in t)) for t in itertools.combinations(range(n),k)))
    if gamma<2:return
    for r in g if roots is None else roots:
        ds=nx.single_source_shortest_path_length(g,r);O=sum(1<<w for w,d in ds.items() if d%2);E=full^O;k=gamma-O.bit_count()+1
        if k<=1:continue
        b=[0]*(1<<n)
        for s in range(1<<n):
            if ind[s]:
                t=full^s
                while True:
                    if ind[t]:b[s|t]=(s|t).bit_count()
                    if t==0:break
                    t=(t-1)&(full^s)
        for x in range(n):
            for s in range(1<<n):
                if not s&(1<<x):b[s]=max(b[s],b[s|1<<x])
        S=E
        while True:
            if ind[S]:
                al=S.bit_count()+a[full&~(S|neigh[S])]
                assert b[S]-al>=k,(n,r,gamma,O,S,al,b[S],list(g.edges()))
            if S==0:break
            S=(S-1)&E

if __name__=='__main__':
    for g in nx.graph_atlas_g():
        if len(g)>=3 and nx.is_connected(g):study(g)
    print('atlas pass',flush=True)
    rng=random.Random(180406)
    for i in range(3000):
        n=rng.randrange(8,14);g=nx.random_labeled_tree(n,seed=rng.randrange(1<<31));d=nx.single_source_shortest_path_length(g,0)
        for u,v in itertools.combinations(range(n),2):
            if abs(d[u]-d[v])<=1 and rng.random()<(.4 if d[u]==d[v] else .03):g.add_edge(u,v)
        study(g,roots=[0])
    print('random pass',flush=True)
