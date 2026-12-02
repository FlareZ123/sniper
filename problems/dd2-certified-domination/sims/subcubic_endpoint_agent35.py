#!/usr/bin/env python3
"""Literal exact tests for subcubic DD2 endpoint and shadow elimination."""
from itertools import combinations
import random
import networkx as nx

def data(G):
    L={v for v in G if G.degree(v)==1}
    S={next(iter(G[v])) for v in L}
    R=set(G)-L-S
    W={v for v in S if len(set(G[v])&L)==1}
    return L,S,R,W

def dd2(G):
    if any(G.degree(v)==0 for v in G):return False
    L,S,R,W=data(G)
    return all(set(G[v])&R for v in W)

def exact(G, illuminate=False):
    V=list(G);n=len(V);ind={v:i for i,v in enumerate(V)}
    N=[sum(1<<ind[w] for w in G[v]) for v in V]; full=(1<<n)-1
    L,S,R,W=data(G)
    F=sum(1<<ind[v] for v in S)
    if illuminate:
        rem=[ind[v] for v in R]
    else:
        rem=[i for i in range(n) if not F>>i&1]
    for k in range(len(rem)+1):
        for X in combinations(rem,k):
            D=F|sum(1<<i for i in X);O=full^D
            if not all(N[i]&D for i in range(n) if O>>i&1):continue
            counts=[(N[i]&O).bit_count() for i in range(n) if D>>i&1]
            if all(x>=2 if illuminate else x!=1 for x in counts):return D.bit_count()
    return n+1

def reversed_cycle(G,A):
    L,S,R,W=data(G);A=A&set(G);B=set(G)-A
    if not L or not L<=A or not S<=B or not all(G.degree(b)==2 for b in B):return False
    for a in A-L:
        if G.degree(a)!=3 or len(set(G[a])&S)!=1:return False
    for s in S:
        if len(set(G[s])&L)!=1:return False
    return True

def A_certified_local(G,A):
    A=A&set(G);B=set(G)-A
    L,S,R,W=data(G)
    if L&A:return False
    assert S<=A
    U=R-set().union(*(set(G[s]) for s in S)) if S else R
    def m(x,y):
        return sum(b in U and G.degree(b)==2 for b in set(G[x])&set(G[y]))
    for b in B&U:
        if G.degree(b)!=2:return False
        x,y=G[b]
        if m(x,y)<2:return False
    for b in B&R-U:
        X=set(G[b])&R
        if len(X)==2:
            x,y=X
            if m(x,y)==0:
                ss=set(G[b])&S
                if len(ss)!=1:return False
                s=next(iter(ss))
                if s not in W or G.degree(s)!=2:return False
    return True

def endpoint(G,A):
    L,S,R,W=data(G)
    H=G.copy();H.remove_edges_from((u,v) for u,v in G.edges() if u in S and v in S)
    return all(reversed_cycle(H.subgraph(C),A) if any(v in A and H.degree(v)==1 for v in C) else A_certified_local(H.subgraph(C),A) for C in nx.connected_components(H))

def cycle_corona(r):
    G=nx.Graph();A=set(range(r));B=set(range(r,2*r))
    G.add_nodes_from(A|B)
    for i in range(r):
        G.add_edges_from([(i,r+i),((i+1)%r,r+i)])
        s=2*r+i;l=3*r+i
        G.add_edges_from([(i,s),(s,l)])
        A.add(l);B.add(s)
    return G,A,B

def gap_tree():
    G=nx.Graph();G.add_edges_from([(0,1),(1,2)])
    for i in range(3):
        x,y,t,l,m=range(3+5*i,8+5*i)
        G.add_edges_from([(0,x),(x,y),(y,t),(t,l),(t,m)])
    return G

def main():
    count=0;shadow=0;yes=0;random_count=0
    for a,b in [(2,2),(2,3),(3,3),(3,4),(4,4)]:
        E=[(u,a+v) for u in range(a) for v in range(b)]
        for M in range(1<<len(E)):
            G=nx.Graph();G.add_nodes_from(range(a+b));G.add_edges_from(e for i,e in enumerate(E) if M>>i&1)
            if max(dict(G.degree()).values())>3 or not dd2(G):continue
            c=exact(G);d=exact(G,True)
            assert c==d<=a,(a,b,sorted(G.edges()),c,d)
            z=endpoint(G,set(range(a)))
            assert z==(c==a),(a,b,sorted(G.edges()),z,c)
            count+=1;yes+=z
    for G in nx.graph_atlas_g():
        if not len(G) or max(dict(G.degree()).values())>3 or not dd2(G):continue
        assert exact(G)==exact(G,True)
        shadow+=1
    rng=random.Random(3503)
    for _ in range(2000):
        a=rng.randrange(3,8);b=rng.randrange(a,9)
        G=nx.Graph();G.add_nodes_from(range(a+b));E=[(u,a+v) for u in range(a) for v in range(b)];rng.shuffle(E)
        for u,v in E:
            if G.degree(u)<3 and G.degree(v)<3 and rng.random()<.57:G.add_edge(u,v)
        if not dd2(G):continue
        c=exact(G);d=exact(G,True);z=endpoint(G,set(range(a)))
        assert c==d<=a and z==(c==a),(a,b,sorted(G.edges()),z,c,d)
        random_count+=1
    for r in range(2,5):
        G,A,B=cycle_corona(r);s=2*r
        p=len(G);G.add_edges_from([(p,p+1),(p,p+2),(s,p)]);A.add(p);B.update((p+1,p+2))
        assert dd2(G) and endpoint(G,A) and exact(G)==len(A)
        G.remove_edge(s,p);G.add_edge(r,p)
        assert dd2(G) and not endpoint(G,A) and exact(G)<len(A)
    G=gap_tree();assert dd2(G) and max(dict(G.degree()).values())==4
    assert exact(G)==6 and exact(G,True)==7
    print('PASS',count,'labeled bipartite DD2;',yes,'endpoint yes;',shadow,'atlas shadow;',random_count,'random; 6 bridge tests; degree-four gap tree')

if __name__=='__main__':main()
