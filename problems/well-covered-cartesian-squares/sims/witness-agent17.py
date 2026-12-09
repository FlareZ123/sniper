"""Construct unequal maximal independent sets of G square G, unless G is a cluster graph."""
import networkx as nx
from itertools import combinations

def extend(G, seed=()):
    S=set(seed)
    assert all(not G.has_edge(a,b) for a,b in combinations(S,2))
    blocked=S|{u for v in S for u in G[v]}
    for v in G:
        if v not in blocked:
            S.add(v);blocked.add(v);blocked.update(G[v])
    return S

def cluster(G):
    return all(all(G.degree(v)==len(C)-1 for v in C) for C in nx.connected_components(G))

def check(G,S):
    assert set(S)<=set(G)
    assert all(not G.has_edge(a,b) for a,b in combinations(S,2))
    assert set(S)|{u for v in S for u in G[v]}==set(G)

def square_witness(G):
    if cluster(G): return None
    F=nx.cartesian_product(G,G)
    def residual(H,S):
        return H.subgraph(set(H)-set(S)-{u for v in S for u in H[v]})
    def lift(C,I):
        A,B=square_witness(C)
        X={(a,b) for a in I for b in I}
        R=residual(F,X)
        others=R.subgraph(set(R)-{(a,b) for a in C for b in C})
        J=extend(others)
        return X|A|J,X|B|J
    def compare(I,J):
        for K in (I,J):
            H=G.subgraph(set(G)-set(K))
            for C in nx.connected_components(H):
                C=H.subgraph(C)
                if not cluster(C): return lift(C,K)
        opts=[extend(F,{(a,b) for a in K for b in L}) for K,L in [(I,I),(I,J),(J,J)]]
        A=min(opts,key=len); B=max(opts,key=len)
        assert len(A)<len(B)
        return A,B
    def use_leaves(S,c,a,b):
        R=residual(F,S)
        assert a in R and b in R and c in R and a!=b
        assert set(R[a])==set(R[b])=={c}
        A=extend(R,{c})
        B=extend(R,(A-{c})|{a,b})
        return S|A,S|B
    if not nx.is_connected(G):
        for C in nx.connected_components(G):
            C=G.subgraph(C)
            if not cluster(C):
                A,B=square_witness(C)
                J=extend(F.subgraph(set(F)-{(a,b) for a in C for b in C}))
                return A|J,B|J
    tri=next(((a,b,c) for a in G for b in G[a] for c in G[b] if c in G[a]),None)
    if tri:
        Q=set(tri)
        for v in G:
            if v not in Q and Q<=set(G[v]):Q.add(v)
        for v in set(G)-Q:
            P=set(G[v])&Q
            if len(P)>=2:
                x,y=sorted(P,key=repr)[:2];z=next(iter(Q-P))
                I=extend(G,{y});assert {v,x,z}<=set(G)-I
                H=G.subgraph(set(G)-I); C=H.subgraph(nx.node_connected_component(H,x))
                return lift(C,I)
        for v in set(G)-Q:
            P=set(G[v])&Q
            if P and G.degree(v)>1:
                x=next(iter(P));u=next(iter(set(G[v])-{x}))
                y=next(iter(Q-{x}-set(G[u])));z=next(iter(Q-{x,y}))
                I=extend(G,{u,y});assert {v,x,z}<=set(G)-I
                H=G.subgraph(set(G)-I); C=H.subgraph(nx.node_connected_component(H,x))
                return lift(C,I)
        leaves=set(G)-Q
        assert all(G.degree(v)==1 and set(G[v])<=Q for v in leaves)
        L={x:set(G[x])&leaves for x in Q}
        x=min(Q,key=lambda v:len(L[v]));y=max(Q,key=lambda v:len(L[v]))
        Ix={x}|(leaves-L[x]);Iy={y}|(leaves-L[y])
        if len(L[x])!=len(L[y]):return compare(Ix,Iy)
        assert len(L[x])>=1
        return compare(leaves,Ix)
    leaf=next((x for x in G if G.degree(x)==1),None)
    if leaf is not None:
        x=leaf;y=next(iter(G[x]));U=set(G[y])-{x}
        S={(u,v) for u in U for v in G[y]}
        return use_leaves(S,(x,y),(x,x),(y,y))
    y=next(iter(G));I=extend(G.subgraph(set(G)-{y}-set(G[y])))
    R=residual(G,I);L=set(R)-{y}
    assert all(G.has_edge(y,v) for v in L)
    if len(L)>=2:return compare(I|{y},I|L)
    if not L:
        x=y;y1,y2=list(G[x])[:2];s=x;t1,t2=y1,y2
        T=(set(G[t1])|set(G[t2]))-{s};B=T&set(G[t2]);A=T-B
        S={(i,t) for i in I for t in (t1,t2)}|{(y1,a) for a in A}|{(y2,b) for b in B}
        return use_leaves(S,(x,s),(x,t1),(x,t2))
    x=next(iter(L));w=next(iter(set(G[x])-{y}))
    s1,s2=next(iter(G.edges));T=set(G[s2])-{s1};Z=set(G[s1])-{s2}
    S={(i,s1) for i in I}|{(v,t) for v in G[y] for t in T}|{(w,z) for z in Z}
    return use_leaves(S,(y,s1),(y,s2),(x,s1))

if __name__=='__main__':
    from random import Random
    n=0
    graphs=nx.graph_atlas_g()
    rng=Random(170167)
    graphs += [nx.gnp_random_graph(k,p,seed=rng.randrange(2**32)) for k in (10,15,20,30) for p in (0.05,0.1,0.2,0.4,0.7,0.95) for _ in range(10)]
    for G in graphs:
        if not G: continue
        W=square_witness(G)
        if W is None: assert cluster(G)
        else:
            F=nx.cartesian_product(G,G); A,B=W
            check(F,A);check(F,B);assert len(A)!=len(B)
            n+=1
    print('Constructed and verified',n,'unequal-size MIS pairs among',len(graphs),'graphs')
