"""Regression of the constructive block-gluing theorem (NetworkX 3.6.1).
Run with Python 3 and networkx. Not a proof of the all-order result.
"""
import networkx as nx
from itertools import combinations
import random

def rank(G): return G.number_of_edges()-len(G)+1

def verify(G,S):
    ds={s:nx.single_source_shortest_path_length(G,s) for s in S}
    vs=[tuple(ds[s][v] for s in S) for v in G]
    es=[tuple(min(ds[s][a],ds[s][b]) for s in S) for a,b in G.edges]
    assert len(set(vs))==len(vs),(list(G.edges),S,'vertices',vs)
    assert len(set(es))==len(es),(list(G.edges),S,'edges',es)

def threads(G):
    branch={v for v in G if G.degree(v)>2}
    done=set(); out=[]
    for u in branch:
        for v in G[u]:
            if frozenset([u,v]) in done: continue
            P=[u,v]
            while P[-1] not in branch:
                P.append(next(x for x in G[P[-1]] if x!=P[-2]))
            done.update(frozenset(e) for e in zip(P,P[1:]))
            out.append(P)
    return out

def ear(H,P,S):
    u,v=P[0],P[-1]
    D=dict(nx.all_pairs_shortest_path_length(H));r=next(s for s in S if D[s][u]!=D[s][v])
    if D[r][u]<D[r][v]: P=P[::-1]
    return S|{P[len(P)//2]}

def solve(G,prescribed=None):
    c=rank(G)
    if c==1:
        a=prescribed if prescribed is not None else next(iter(G));return {a,next(iter(G[a]))}
    if nx.is_biconnected(G):
        P=threads(G)
        if c==2:
            P.sort(key=len)
            if prescribed in P[-1][1:-1]: p=P[-2]
            else: p=P[-1]
            H=G.copy();H.remove_nodes_from(p[1:-1]);assert len(p)>=3
            return ear(H,p,solve(H,prescribed))
        for p in P:
            H=G.copy();H.remove_nodes_from(p[1:-1])
            if len(p)==2:H.remove_edge(*p)
            if len(p)-1>=nx.shortest_path_length(H,p[0],p[-1]):return ear(H,p,solve(H))
        return {v for v in G if G.degree(v)>2}
    blocks=[G.subgraph(b).copy() for b in nx.biconnected_components(G)]
    cuts=set(nx.articulation_points(G));T=nx.Graph()
    for i,B in enumerate(blocks):
        T.add_node(('b',i));T.add_edges_from((('b',i),('a',a)) for a in B if a in cuts)
    leaves=[i for i,B in enumerate(blocks) if T.degree(('b',i))==1]
    assert all(rank(blocks[i])>=1 for i in leaves)
    if all(rank(B)<=1 for B in blocks):
        pair=next(((i,j) for i,j in combinations(leaves,2) if next(iter(T[('b',i)]))!=next(iter(T[('b',j)]))),None)
    else:pair=None
    S=set();core=set()
    if pair:
        i,j=pair; path=nx.shortest_path(T,('b',i),('b',j));core=set(path)
        for k,t in enumerate(path):
            if t[0]!='b':continue
            B=blocks[t[1]]
            if rank(B)==0:continue
            if k==0 or k==len(path)-1:
                a=path[1 if k==0 else -2][1]; S.add(next(iter(B[a])))
            else:
                p,q=path[k-1][1],path[k+1][1]; route=nx.shortest_path(B,p,q)
                S.add(next(v for v in B[p] if v!=route[1]));S.add(next(v for v in B[q] if v!=route[-2]))
    else:
        i=next((i for i in leaves if rank(blocks[i])==1),None)
        if i is not None:
            a=next(iter(T[('b',i)]))[1];S.add(next(iter(blocks[i][a])))
        else:
            i=next(i for i,B in enumerate(blocks) if rank(B)>1);S|=solve(blocks[i])
        core={('b',i)}
    for i,B in enumerate(blocks):
        t=('b',i)
        if t in core or rank(B)==0:continue
        p=min((nx.shortest_path(T,t,q) for q in core),key=len);a=p[1][1]
        if rank(B)==1:S.update(B[a]);continue
        R=solve(B,a if rank(B)==2 else None);D=dict(nx.all_pairs_shortest_path_length(B));bad=[]
        for b in B[a]:
            if all(D[s][b]>=D[s][a] for s in R):bad.append(b)
        assert len(bad)<=1
        S.update((R|set(bad))-{a})
    return S

def check(G):
    if not nx.is_connected(G) or min(dict(G.degree()).values())<2:return False
    S=solve(G);verify(G,S);c=rank(G)
    daisy=not nx.is_biconnected(G) and len(list(nx.biconnected_components(G)))==c and sum(G.degree(v)>2 for v in G)==1
    if c>=2:assert len(S)<=2*c-1,(list(G.edges),S,c)
    if c>=3 and not daisy:assert len(S)<=2*c-2,(list(G.edges),S,c)
    return True
if __name__=='__main__':
    count=0
    for G in nx.graph_atlas_g():
        if len(G)>0:count+=check(G)
    print('atlas verified',count,flush=True)
    rng=random.Random(813)
    def grow(G,n):
        start=len(G);G.add_nodes_from(range(start,start+n));return list(range(start,start+n))
    for i in range(5000):
        G=nx.cycle_graph(rng.randint(3,8))
        for _ in range(rng.randint(1,6)):
            a=rng.choice(list(G));N=grow(G,rng.randint(2,7))
            if rng.randrange(3)==0:
                if len(N)<3:N+=grow(G,1)
                G.add_edge(a,N[0]);nx.add_cycle(G,N)
            else:nx.add_cycle(G,[a]+N)
            if rng.randrange(3)==0:
                u,v=rng.sample([a]+N,2)
                if not G.has_edge(u,v):G.add_edge(u,v)
        check(G)
    print('5000 seeded block-assembled graphs verified',flush=True)
