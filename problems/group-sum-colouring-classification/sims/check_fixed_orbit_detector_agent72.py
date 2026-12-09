#!/usr/bin/env python3
"""Finite diagnostics of the fixed-orbit rounded detector construction.
The unbounded proof is analytic. NetworkX is used only for sampled exact mincuts.
"""
from math import factorial
from random import Random
import networkx as nx


def new_block(p, m, d=None):
    """Return graph, left/right orbit ports, orbit labels, predicted quotient |c|.
    d=None is a pure block; otherwise 0<=d<=m-2 is its capacity deficit.
    Orbit labels are tuples (part, type, local index); sheet=None means fixed.
    """
    G=nx.Graph(); orbit={}; side={}; xs=[]; groups=[]
    def free(part, name):
        vs=[(part,name,i) for i in range(p)]
        for v in vs: G.add_node(v); orbit[v]=(part,name); side[v]=part
        return vs
    def fixed(part,name):
        v=(part,name,None); G.add_node(v); orbit[v]=(part,name); side[v]=part
        return v
    def bundle(X,Y,k):
        assert 1<=k<=p
        for i in range(p):
            for t in range(k): G.add_edge(X[i],Y[(i+t)%p])
    def leaf(X,name,marked=False,F=None):
        Y=free(1,name); bundle(X,Y,p-int(marked)); groups.append((X,Y))
        if marked:
            assert F is not None
            G.add_edges_from((F,y) for y in Y)
        return Y
    def leaves(X,n,name):
        for i in range(n):
            y=fixed(1,(name,i)); G.add_edges_from((x,y) for x in X)
    A=free(0,'A'); xs.append(A)
    if d is None:
        for i in range(m): leaf(A,('a',i))
        C=1
    else:
        assert 0<=d<=m-2; a=m-d; F=fixed(0,'F')
        if (pow(2,a,p)-1)%p:
            for i in range(m): leaf(A,('a',i),i<a,F)
            leaves(A,a,'fa'); C=2**a-1
        else:
            B=free(0,'B'); xs.append(B)
            Y=free(1,'bridge'); bundle(A,Y,1); bundle(B,Y,p-1)
            for i in range(m-1): leaf(A,('a',i),i<a-1,F)
            for i in range(m-1): leaf(B,('b',i),i==0,F)
            leaves(A,p+a-2,'fa'); leaves(B,2,'fb'); C=4*(2**(a-1)-1)+1
    X,Y=groups[0]  # mark in A; shift 0, at least one sibling shift remains
    assert all(G.has_edge(x,y) for x,y in zip(X,Y))
    return G,X,Y,orbit,side,C


def quotient(G,orbit):
    Q=nx.Graph(); Q.add_nodes_from(set(orbit.values()))
    for u,v in G.edges():
        a,b=orbit[u],orbit[v]; assert a!=b; Q.add_edge(a,b)
    return Q


def coefficient_bipartite(G,left,mod=None):
    """Exact signed [q]P_G(q), via partitions of the left side."""
    left=list(left); idx={v:i for i,v in enumerate(left)}
    right=[v for v in G if v not in idx]
    N=[tuple(idx[w] for w in G[v]) for v in right]; n=len(left)
    labels=[0]*n; total=0
    def rec(i,k):
        nonlocal total
        if i==n:
            z=(-1)**(k-1)*factorial(k-1)
            for ns in N: z*=-len({labels[j] for j in ns})
            total+=z
            if mod: total%=mod
            return
        for j in range(k+1):
            if mod and j==k and k==mod: continue
            labels[i]=j; rec(i+1,max(k,j+1))
    assert n; rec(1,1)
    return total if mod is None else total%mod


def choose_blocks(p,m,x,d):
    r=x%p; n0=r or p
    for n in (n0,n0+p):
        ell=lambda delta: 1 if (pow(2,m-delta,p)-1)%p else 2
        cost=p*(ell(d)+(n-1)*ell(0))+n
        u=(x-cost)//p
        if u>=0 and x-cost==p*u and u+n>=2 and (2*(u+n)-1)%p:
            return [d]+[0]*(n-1)+[None]*u
    raise ValueError('outside guaranteed range')


def assemble(p,m,ds):
    assert len(ds)>=2
    G=nx.Graph(); orbit={}; side={}; ports=[]; Cs=[]
    for i,d in enumerate(ds):
        B,X,Y,o,s,c=new_block(p,m,d)
        B.remove_edges_from(zip(X,Y))
        G.add_nodes_from((i,v) for v in B)
        G.add_edges_from(((i,u),(i,v)) for u,v in B.edges())
        orbit.update({(i,v):(i,o[v]) for v in B})
        side.update({(i,v):s[v] for v in B})
        ports.append(([(i,v) for v in X],[(i,v) for v in Y])); Cs.append(c)
    for i,(_,Y) in enumerate(ports): G.add_edges_from(zip(Y,ports[(i+1)%len(ds)][0]))
    return G,orbit,side,Cs


def verify_structure(G,side,p,m,delta):
    X=[v for v in G if side[v]==0]; Y=[v for v in G if side[v]==1]
    assert len(Y)==m*len(X)-delta
    assert all(side[u]!=side[v] for u,v in G.edges())
    assert all(G.degree(y)==p for y in Y)
    assert all(p<=G.degree(x)<=m*p for x in X)
    assert sum(m*p-G.degree(x) for x in X)==p*delta
    return X,Y


def run():
    rng=Random(72); blocks=0; exact_coeff=0; exact_cuts=0; sampled=0; assembled=0; literal_rings=0; formulas=0; switched=0
    for p in (3,5,7,11):
        for m in range(2,10):
            for d in [None]+list(range(m-1)):
                G,X,Y,o,s,c=new_block(p,m,d)
                verify_structure(G,s,p,m,d or 0)
                Q=quotient(G,o); qx=[v for v in Q if v[0]==0]
                assert abs(coefficient_bipartite(Q,qx))==c
                assert c%p
                if d is not None and (p==3 and m<=6):
                    cx=coefficient_bipartite(G,[v for v in G if s[v]==0],p)
                    assert cx==coefficient_bipartite(Q,qx,p)
                    exact_coeff+=1
                if p==3 and m<=4:
                    assert nx.node_connectivity(G)==p; exact_cuts+=1
                if d is not None and not (pow(2,m-d,p)-1)%p: switched+=1
                blocks+=1
    # Small rings, including bad 2t-1=0 examples, verify exact quotient and
    # literal graph coefficient with the fixed-vertex orbit lemma.
    for p in (3,5):
        for m in range(2,6):
            for ds in ([0,None],[m-2,None],[0,0],[0,None,None],[m-2,0,None]):
                G,o,s,Cs=assemble(p,m,ds)
                X,Y=verify_structure(G,s,p,m,sum(d or 0 for d in ds)); Q=quotient(G,o)
                qx=[v for v in Q if v[1][0]==0]
                cq=coefficient_bipartite(Q,qx)
                pred=2*len(ds)-1
                for c in Cs: pred*=c
                assert abs(cq)==pred; formulas+=1
                if p==3 and len(X)<=9:
                    assert coefficient_bipartite(G,X,p)==cq%p; literal_rings+=1
                if p==3 and m<=3:
                    assert nx.node_connectivity(G)==p; exact_cuts+=1
    for p in (3,5,7):
        for m in (2,3,5):
            for d in sorted({0,m-2}):
                for r in range(p):
                    x=4*p*p+3*p+r
                    ds=choose_blocks(p,m,x,d); G,o,s,Cs=assemble(p,m,ds)
                    X,Y=verify_structure(G,s,p,m,d); assert len(X)==x
                    assert (2*len(ds)-1)%p and all(c%p for c in Cs)
                    vs=list(G)
                    for _ in range(2):
                        cut=set(rng.sample(vs,p-1)); assert nx.is_connected(G.subgraph(set(vs)-cut)); sampled+=1
                    assembled+=1
    print(f'PASS {blocks} local blocks ({switched} two-column alternatives), {exact_coeff} literal local orbit coefficients, {formulas} exact quotient ring coefficients, {literal_rings} literal ring coefficients, {exact_cuts} exact mincuts, {assembled} threshold assemblies, {sampled} seeded cuts')

if __name__=='__main__': run()
