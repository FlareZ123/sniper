#!/usr/bin/env python3
"""Exact degree, connectivity, claw-freeness and repair/capacity witnesses."""
import itertools
import networkx as nx

def module(r):
    g=nx.Graph(); u,s='u','s'; g.add_nodes_from((u,s))
    def clique(prefix,n):
        a=[f'{prefix}{i}' for i in range(n)]
        g.add_nodes_from(a); g.add_edges_from(itertools.combinations(a,2)); return a
    def match(a,b):
        assert len(a)==len(b)
        g.add_edges_from(zip(a,b))
    if r%2==0:
        V=clique('v',r); cw=clique('w',r-1); x=cw[0]; W=cw[1:]
        g.add_edges_from((u,v) for v in V+[x]); g.add_edges_from((s,w) for w in cw)
        A=clique('a',r); B=clique('b',r); C=clique('c',r)
        match(W,A[:-2]); match(A[-2:-1],B[:1]); match(A[-1:],C[:1]); match(B[1:],C[1:]); bridge=(B[1],C[1])
    else:
        k=(r+1)//2; K=[clique(f'k{i}_',r) for i in range(2)]; A=[clique(f'a{i}_',r) for i in range(2)]
        V=K[0][:k]+K[1][:k]; W=clique('w',r-1)
        g.add_edges_from((u,v) for v in V); g.add_edges_from((s,w) for w in W)
        for i in range(2): match(K[i][k:],A[i][:k-1])
        match(A[0][k-1:],A[1][k-1:]); D=clique('d',r); E=clique('e',r)
        match(W[:k-1],D[:k-1]); match(W[k-1:],E[:k-1]); match(D[k-1:],E[k-1:]); bridge=(D[k-1],E[k-1])
    assert all(g.degree(t)==(r+1 if t==u else r-1 if t==s else r) for t in g)
    assert set(g[u])-set(g[s])-{s}==set(V)
    return g,V,bridge

def repair(g,v):
    R=g.copy(); R.remove_edge('u',v); R.add_edge('s',v); return R

def clawfree(g):
    return all(any(g.has_edge(a,b) for a,b in itertools.combinations(q,2)) for t in g for q in itertools.combinations(g[t],3))

def check(r):
    J,V,(a,b)=module(r); R0=repair(J,V[0]); n=len(V); assert n==r+(r%2)
    assert nx.is_connected(R0) and clawfree(R0)
    # Explicit module repair permutations, not graph-isomorphism heuristics.
    for v in V:
        f={t:t for t in J}
        if r%2==0: f[V[0]],f[v]=v,V[0]
        else:
            if v.startswith('k1_'):
                for t in J:
                    if t.startswith(('k0_','k1_','a0_','a1_')):
                        f[t]=t[0]+str(1-int(t[1]))+t[2:]
            w=f[V[0]]; f={t:(v if z==w else w if z==v else z) for t,z in f.items()}
        assert f[V[0]]==v and f[a]==a and f[b]==b
        assert {frozenset((f[x],f[y])) for x,y in J.edges}=={frozenset(e) for e in J.edges}
        R=repair(J,v); assert clawfree(R) and nx.is_connected(R)
        assert {frozenset((f[x],f[y])) for x,y in R0.edges}=={frozenset(e) for e in R.edges}
    # Assemble n modules with cyclic cross matching, repair only module 0.
    G=nx.Graph()
    for j in range(n): G.add_edges_from(((j,x),(j,y)) for x,y in R0.edges if {x,y}!={a,b})
    for j in range(n): G.add_edge((j,a),((j+1)%n,b))
    assert nx.is_connected(G) and all(G.degree(t)==r for t in G) and clawfree(G)
    assert {frozenset((((i+1)%n,x),((j+1)%n,y))) for (i,x),(j,y) in G.edges}=={frozenset(e) for e in G.edges}
    assert len({((j,'s'),(j,V[0])) for j in range(n)})==n
    print('r',r,'successful repairs',n,'quotient order',len(G),'PASS')

if __name__=='__main__':
    for r in range(3,13): check(r)
