#!/usr/bin/env python3
"""Polynomial-delay chordless cycle enumeration and linear cycle-rank kernel.
Uses networkx for elementary graph primitives and atlas diagnostics.
"""
import networkx as nx
from itertools import combinations
from collections import deque,Counter
import random

def chordless_cycles(G):
    """Yield canonical vertex cycles, polynomial delay, no dead prefix recursion."""
    N={v:set(G[v]) for v in G}
    for v in sorted(G):
        high={u for u in G if u>v}
        for w in sorted(N[v]&high):
            target=(N[v]&high)-{u for u in N[v] if u<=w}
            allowed=high-(N[v]-target)-{w}
            def feasible(P,U):
                todo=deque([P[-1]]);seen={P[-1]}
                while todo:
                    x=todo.popleft()
                    for y in (N[x]&U)-seen:
                        if y in target:return True
                        seen.add(y);todo.append(y)
                return False
            def visit(P,U):
                u=P[-1]
                for x in sorted(N[u]&U):
                    if x in target:
                        yield tuple(P+[x]);continue
                    V=U-N[u]-{x}
                    Q=P+[x]
                    if feasible(Q,V):yield from visit(Q,V)
            if feasible([v,w],allowed):yield from visit([v,w],allowed)

def edge(u,v):return (min(u,v),max(u,v))
def cycle_edges(C):return frozenset(edge(C[i],C[(i+1)%len(C)]) for i in range(len(C)))

def subset_cycles(G):
    for k in range(3,len(G)+1):
        for X in combinations(G,k):
            H=G.subgraph(X)
            if all(d==2 for _,d in H.degree()) and nx.is_connected(H):
                yield frozenset(edge(u,v) for u,v in H.edges())

def kernel(G):
    """Return simple kernel and maps of original/new edges to common chain IDs."""
    H=G.copy();H.remove_edges_from(list(nx.bridges(H)));H.remove_nodes_from(list(nx.isolates(H)))
    K=nx.Graph();oldmap={};newmap={};used=set();q=0
    nextv=max(G,default=-1)+1
    def addchain(P):
        nonlocal q,nextv
        for u,v in zip(P,P[1:]):oldmap[edge(u,v)]=q
        u,v=P[0],P[-1]
        if u==v:
            a,b=nextv,nextv+1;nextv+=2;Q=[u,a,b,u]
        elif len(P)==2:Q=[u,v]
        else:
            a=nextv;nextv+=1;Q=[u,a,v]
        for a,b in zip(Q,Q[1:]):
            assert not K.has_edge(a,b);K.add_edge(a,b);newmap[edge(a,b)]=q
        q+=1
    for C in nx.connected_components(H):
        B={u for u in C if H.degree(u)!=2}
        if not B:
            u=min(C);P=[u];prev=-1;v=u
            while True:
                x=next(x for x in H[v] if x!=prev)
                P.append(x)
                if x==u:break
                prev,v=v,x
            addchain(P);used.update(edge(a,b) for a,b in zip(P,P[1:]));continue
        for u in sorted(B):
            for v in sorted(H[u]):
                if edge(u,v) in used:continue
                P=[u,v];used.add(edge(u,v))
                while P[-1] not in B:
                    x=next(x for x in H[P[-1]] if x!=P[-2]);used.add(edge(P[-1],x));P.append(x)
                addchain(P)
    assert len(used)==H.number_of_edges() and len(oldmap)==len(used)
    return K,oldmap,newmap

def projected_cycle_space(G,mp):
    basis={}
    for C in nx.cycle_basis(G):
        x=sum(1<<j for j in {mp[e] for e in cycle_edges(C)})
        while x:
            b=x.bit_length()-1
            if b in basis:x^=basis[b]
            else:
                basis[b]=x;break
    for b in sorted(basis):
        for a in list(basis):
            if a>b and basis[a]>>b&1:basis[a]^=basis[b]
    return tuple(sorted(basis.values()))

def check(G,brute=False):
    C=list(map(cycle_edges,chordless_cycles(G)))
    assert len(C)==len(set(C))
    if brute:assert set(C)==set(subset_cycles(G)),(G.edges(),C,list(subset_cycles(G)))
    K,A,B=kernel(G)
    beta=G.number_of_edges()-len(G)+nx.number_connected_components(G)
    assert K.number_of_edges()<= (0 if beta==0 else 3 if beta==1 else 6*beta-6)
    KC=list(map(cycle_edges,chordless_cycles(K)))
    def proj(C,mp):return {frozenset(mp[e] for e in S) for S in C}
    assert proj(C,A)==proj(KC,B),(G.edges(),K.edges())
    assert projected_cycle_space(G,A)==projected_cycle_space(K,B)
    return len(C),G.number_of_edges(),K.number_of_edges()

if __name__=='__main__':
    counts=Counter();rng=random.Random(341202)
    for G in nx.graph_atlas_g():
        c,m,k=check(G,True);counts['atlas']+=1;counts['cycles']+=c
    print(dict(counts),flush=True)
    for i in range(500):
        n=rng.randrange(2,13);G=nx.gnp_random_graph(n,rng.uniform(.05,.4),seed=rng.randrange(2**32))
        H=nx.Graph();H.add_nodes_from(G);q=n
        for u,v in G.edges():
            P=[u];length=rng.randrange(1,8)
            for j in range(length-1):P.append(q);q+=1
            P.append(v);H.add_edges_from(zip(P,P[1:]))
        for _ in range(rng.randrange(5)):
            H.add_edge(q,rng.choice(list(H)));q+=1
        c,m,k=check(H);counts['subdivisions']+=1;counts['subdivision_cycles']+=c;counts['input_edges']+=m;counts['kernel_edges']+=k
    print('PASS',dict(counts),flush=True)
