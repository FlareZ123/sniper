#!/usr/bin/env python3
"""Exact small-graph checks + certified two-arm families for the sharp deficit lemma.
Requires networkx >=3.0. No probabilistic claim: seeded random tests are regression only.
"""
from functools import lru_cache
from random import Random
import networkx as nx


def neighbors(G, W):
    return set().union(*(set(G[x]) for x in W)) if W else set()


def exact_invariants(G):
    nodes = list(G)
    ind = {u:i for i,u in enumerate(nodes)}
    adj = [sum(1<<ind[v] for v in G[u]) for u in nodes]
    full = (1<<len(nodes))-1
    def bits(x):
        while x:
            y = x & -x
            yield y.bit_length()-1
            x ^= y
    @lru_cache(None)
    def v(M):
        # Selecting one witness vertex removes it and its open neighborhood.
        useful = [j for j in bits(M) if adj[j]&M]
        if not useful:
            return 0
        return 1+min(v(M & ~(adj[j]|(1<<j))) for j in useful)
    @lru_cache(None)
    def a(M):
        if not M:
            return (0,0)
        j=max(bits(M), key=lambda x:(adj[x]&M).bit_count())
        p,A=a(M & ~(1<<j))
        q,B=a(M & ~(adj[j]|(1<<j)))
        return (q+1,B|(1<<j)) if q+1>=p else (p,A)
    _,A=a(full)
    return v(full),{nodes[j] for j in bits(A)}


def partition(G):
    H=set(G); S=[]; blocks=[]; t=[]
    while H:
        x=max(H,key=lambda y:(len(set(G[y])&H),-y))
        K=set(G[x])&H
        if len(K)<=1:
            break
        S.append(x); blocks.append(K); t.append(len(K)-1)
        H-=K|{x}
    edges={tuple(sorted(e)) for e in G.subgraph(H).edges()}
    isolated=H-set().union(*map(set,edges)) if edges else H
    assert len(H)==2*len(edges)+len(isolated)
    assert neighbors(G,set(S))==set().union(*blocks)
    return S,blocks,t,edges,isolated


def check(G,v,A,L):
    S,blocks,t,edges,isolated=partition(G)
    s=len(S); D=sum(t); i=len(isolated); m=len(edges); n=len(G)
    delta=n-2*v; kap=n-len(A)-v; e=s+m-v
    assert e>=0 and delta==D+i+2*e and kap>=0
    small=set().union(*(K for K,T in zip(blocks,t) if T<L))
    P0=set().union(*(K for K,T in zip(blocks,t) if T>=L))
    N={E:neighbors(G,set(E)) for E in edges}
    E0={E for E in edges if not (N[E]&small)}
    assert m-len(E0)<=L*D
    # Clones + alternating reachability produce the exact Hall peeling.
    clones={(0,x,l) for x in P0 for l in range(L)}
    right={(1,)+E for E in E0}
    B=nx.Graph(); B.add_nodes_from(clones|right)
    for E in E0:
        for x in N[E]&P0:
            for l in range(L):
                B.add_edge((0,x,l),(1,)+E)
    M=nx.algorithms.bipartite.maximum_matching(B,top_nodes=clones)
    reach=set(clones-M.keys()); stack=list(reach)
    while stack:
        c=stack.pop()
        for q in B[c]:
            if q==M.get(c) or q in reach:
                continue
            reach.add(q)
            if q in M and M[q] not in reach:
                reach.add(M[q]); stack.append(M[q])
    removed={c[1] for c in clones&reach}
    P=P0-removed; E1={E for E in E0 if not (N[E]&removed)}
    assert len(E0)-len(E1)<=L*len(removed)
    assert m-len(E1)<=3*L*D
    assert all(N[E] & P and not (N[E] & (small|removed)) for E in E1)
    weights={x:0 for x in P}; used=set()
    for c in clones:
        if c[1] in P:
            E=M[c][1:]
            assert E in E1 and E not in used
            used.add(E); weights[c[1]]+=1
    for E in E1-used:
        x=min(N[E]&P); weights[x]+=1
    assert all(w>=L for w in weights.values())
    p=len(P); h=sum(T>=L for T in t); m1=len(E1); ap=len(A&P)
    assert sum(weights.values())==m1
    assert h*L<=D
    assert ap*(L-1)<=delta
    assert 2*m1<=p*(delta+h+2-p)
    assert m1<=p*(kap-p+ap+h+1)
    assert n<=2*m1+6*L*delta+3*delta
    assert 4*n<=(delta+h+2)**2+24*L*delta+12*delta
    # Enumerate maximal independent high sets when practical. Test both
    # witness bounds directly from residual graph and actual cover counts.
    cases=0
    if p<=20:
        for w in nx.find_cliques(nx.complement(G.subgraph(P))) if p else [[]]:
            W=set(w); T={j for j,x in enumerate(S) if x in neighbors(G,W)}
            U=W|{x for j,x in enumerate(S) if j not in T}
            assert not any(y in U for x in U for y in G[x])
            c={E for E in E1 if N[E]&W}
            residual=set(G)-U-neighbors(G,U)
            discard=set().union(*map(set,c)) if c else set()
            assert all(not (set(G[x])&residual) for x in residual&discard)
            R=residual-discard
            assert len(R)<=2*(m-len(c))+i+sum(len(blocks[j]-P) for j in T)
            C=set(G)-A
            assert v<=len(U)+len(R)//2
            assert v<=len(U)+len(R&C)
            assert sum(weights[x]-1 for x in W)<=len(c)-len(W)
            assert 2*(len(c)-len(W))<=delta-p+h
            assert len(c)-len(W)<=kap-p+ap+h
            cases+=1
    return p,m1,cases


def pendant(core,arms):
    G=nx.convert_node_labels_to_integers(core); H=G.copy(); p=len(H)
    A0=max(nx.find_cliques(nx.complement(H)),key=len)
    weight=max(sum(arms[x]-1 for x in W) for W in nx.find_cliques(nx.complement(H)))
    A=set(A0); k=p
    for x,r in enumerate(arms):
        for _ in range(r):
            G.add_edges_from([(x,k),(k,k+1)]); A.add(k+1); k+=2
    return G,sum(arms)-weight,A


def main():
    literal=nx.Graph([(0,1),(1,2),(0,3),(3,4),(1,5),(5,6),(2,7),(7,8)])
    v,A=exact_invariants(literal)
    counts=[0]*10
    for W in nx.enumerate_all_cliques(nx.complement(literal)):
        counts[len(W)]+=1
    counts[0]=1
    assert (v,len(A),counts)==(3,5,[1,9,28,36,17,2,0,0,0,0])
    from math import comb
    hc=[sum(counts[j]*(-1)**(k-j)*comb(5-j,k-j) for j in range(k+1)) for k in range(6)]
    assert hc==[1,4,2,-4,-2,1]
    rng=Random(680812)
    graphs=[g for g in nx.graph_atlas_g() if len(g)>=3 and nx.is_connected(g)]
    for n in range(8,19):
        for j in range(20):
            G=nx.gnp_random_graph(n,rng.uniform(.08,.7),seed=rng.randrange(2**32))
            cs=[list(c) for c in nx.connected_components(G)]
            G.add_edges_from((a[0],b[0]) for a,b in zip(cs,cs[1:]))
            graphs.append(G)
    cases=nonempty=total=0
    for G in graphs:
        v,A=exact_invariants(G)
        for L in (2,3,4):
            p,m1,c=check(G,v,A,L); total+=1; cases+=c; nonempty+=bool(p)
    large=0
    for n in (3,4,5,8,12,20):
        for k in (3,8,20):
            for H in (nx.complete_graph(n),nx.cycle_graph(n)):
                G,v,A=pendant(H,[k+rng.randrange(3) for _ in H])
                delta=len(G)-2*v
                for L in (2,3,int(delta**.5)+1):
                    p,m1,c=check(G,v,A,L); total+=1; cases+=c; nonempty+=bool(p); large+=1
    print('literal PASS: v=3, alpha=d=5',hc)
    print('connected exact small graphs',len(graphs),'large formula family checks',large)
    print('threshold checks',total,'nonempty high cores',nonempty,'maximal independent high-set checks',cases,'ALL PASS')
if __name__=='__main__':
    main()
