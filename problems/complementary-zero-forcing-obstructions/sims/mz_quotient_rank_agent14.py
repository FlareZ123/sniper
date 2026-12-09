#!/usr/bin/env python3
"""Independent diagnostic for the marked twin quotient and anchored rank theorems.
Requires networkx for its graph atlas and reproducible random graphs.
The mathematics is analytic; this is corroboration only.
"""
from functools import lru_cache
from itertools import combinations
import random
import networkx as nx

def bits(x):
    while x:
        b=x&-x;yield b.bit_length()-1;x^=b

def literal_mz(G):
    n=len(G);N=[sum(1<<j for j in G[i]) for i in range(n)]
    for k in range(n,-1,-1):
        for T in combinations(range(n),k):
            W=sum(1<<x for x in T)
            while W:
                for i in range(n):
                    z=N[i]&W
                    if not W>>i&1 and z and z&(z-1)==0:
                        W^=z;break
                else:break
            if not W:return k
    raise AssertionError('all-blue is always forcing')

def quotient(G):
    G=nx.convert_node_labels_to_integers(G.subgraph([i for i in G if G.degree(i)>0]))
    H=nx.complement(G);n=len(H);N=[set(H[i]) for i in range(n)]
    classes=[]
    for x in range(n):
        for c in classes:
            y=c[0]
            if N[x]-{y}==N[y]-{x}:c.append(x);break
        else:classes.append([x])
    q=len(classes);h=[0]*q;g=[0]*q
    for i,c in enumerate(classes):
        for j,d in enumerate(classes):
            if i==j:
                if len(c)>1:
                    if H.has_edge(c[0],c[1]):h[i]|=1<<i
                    else:g[i]|=1<<i
            elif H.has_edge(c[0],d[0]):h[i]|=1<<j
            else:g[i]|=1<<j
    assert all(not x&y for x,y in zip(g,h))
    return g,h

def rank(g,h,A,B):
    @lru_cache(None)
    def f(B):
        return max((1+f(B&h[x]) for x in bits(A) if B&g[x]),default=0)
    return f(B)

def check(G):
    actual=literal_mz(G);g,h=quotient(G);q=len(g);Q=(1<<q)-1
    assert rank(g,h,Q,Q)==actual
    best=-1;b4=b5=b6=False
    for u,v in combinations(range(q),2):
        A=h[u]&h[v]
        for x,z in combinations(bits(A),2):
            B=h[x]&h[z];b4=True
            best=max(best,rank(g,h,A,B))
            AA=sum(1<<a for a in bits(A) if g[a]&B)
            BB=sum(1<<b for b in bits(B) if g[b]&A)
            if AA:b5=True
            if any(h[a]&BB for a in bits(AA)):b6=True
    assert b4==(actual>=4) and b5==(actual>=5) and b6==(actual>=6)
    if best>=0:assert actual==4+best
    else:assert actual<=3

if __name__=='__main__':
    for G in nx.graph_atlas_g():check(G)
    print('atlas PASS',len(nx.graph_atlas_g()),flush=True)
    r=random.Random(1414)
    for i in range(1500):
        n=r.randrange(8,13);p=r.random();G=nx.gnp_random_graph(n,p,seed=r.randrange(10**9));check(G)
    print('random PASS 1500',flush=True)
    # Deliberately duplicate modules, including two and three representatives.
    count=0
    for i in range(300):
        q=r.randrange(2,7);Q=nx.gnp_random_graph(q,r.random(),seed=r.randrange(10**9));sizes=[r.randrange(1,4) for _ in range(q)]
        G=nx.Graph();mods=[];j=0
        for s in sizes:
            M=list(range(j,j+s));mods.append(M);G.add_nodes_from(M);j+=s
            if r.randrange(2):G.add_edges_from(combinations(M,2))
        for u,v in Q.edges:G.add_edges_from((a,b) for a in mods[u] for b in mods[v])
        if len(G)<=13:check(G);count+=1
    print('targeted blow-ups PASS',count,flush=True)
