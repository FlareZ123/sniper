#!/usr/bin/env python3
"""Diagnostics for the degree-3/4 equality dichotomy (not proof premises)."""
from itertools import product,combinations
from functools import lru_cache
import random
import networkx as nx

def cubic_test(G):
    n=len(G)
    if n<3 or not nx.is_connected(G) or max(dict(G.degree()).values())>3:return False
    cut=set(nx.articulation_points(G))
    blocks=list(nx.biconnected_components(G))
    tri=set();orders=[];inc={v:[] for v in G}
    for i,X in enumerate(blocks):
        H=G.subgraph(X)
        if len(X)==2:order=list(X)
        else:
            if any(d!=2 for _,d in H.degree()):return False
            a=next(iter(X));order=[a];prev=None;v=a
            while True:
                w=next(u for u in H[v] if u!=prev)
                if w==a:break
                order.append(w);prev,v=v,w
            assert len(order)==len(X)
            if len(X)==3:tri.update(X)
        orders.append(order)
        for v in X:inc[v].append(i)
    allowed={v:({0} if v not in cut else {0,1}) for v in G} # 0=A, 1=B
    for v in G:
        if G.degree(v)==3 and v not in tri:allowed[v]&={1}
    @lru_cache(None)
    def at_vertex(v,parent):
        s=set(allowed[v])
        for i in inc[v]:
            if i!=parent:s&=at_block(i,v)
        return frozenset(s)
    @lru_cache(None)
    def at_block(i,v):
        order=orders[i];j=order.index(v);order=order[j:]+order[:j]
        if len(order)==2:return frozenset(1-c for c in at_vertex(order[1],i))
        target=len(order)%2;out=set()
        for c in (0,1):
            states={(c,0)}
            for w in order[1:]:
                states={(b,k+int(a==b==1)) for a,k in states for b in at_vertex(w,i) if a or b if k+int(a==b==1)<=target}
            if any((a or c) and k+int(a==c==1)==target for a,k in states):out.add(c)
        return frozenset(out)
    return bool(at_vertex(next(iter(G)),-1))

def brute_invariants(G):
    V=list(G);n=len(V);edges=list(G.edges());a=b=0;g=n
    for k in range(n+1):
        for S in combinations(V,k):
            S=set(S)
            if not any(u in S and v in S for u,v in edges):a=max(a,k)
            if k>b and nx.is_bipartite(G.subgraph(S)):b=k
            if k and k<g and all(v in S or any(u in S for u in G[v]) for v in G) and nx.is_connected(G.subgraph(S)):g=k
    return a,b,n-g

def score(H,x):
    return sum((1 if s=='-' else -1)*(x[u]!=x[v]) for u,v,s in H)

def deleted_score(H,x):
    return sum((x[u]==2 or x[v]==2 or x[u]!=x[v]) if s=='-' else -(x[u]!=2 and x[v]!=2 and x[u]!=x[v]) for u,v,s in H)-x.count(2)

def convert(H,n):
    G=nx.Graph();B=set(range(n));G.add_nodes_from(B);v=n
    def connector(i,j):
        nonlocal v
        G.add_edges_from([(i,v),(v,j)]);v+=1
    for i,j,s in H:
        if s=='+':connector(i,j)
        else:
            p,q=v,v+1;v+=2;B.update([p,q]);G.add_edge(p,q);connector(i,p);connector(q,j)
    for i in sorted(B):G.add_edge(i,v);v+=1
    return G,B

def crossbar(d):
    G=nx.Graph();T=[('t',j) for j in range(d)]
    for j in range(d):
        G.add_edge(T[j],('v',0,j))
        for r in range(d):
            G.add_edge(('v',r,j),('h',r,j))
            if r:G.add_edge(('v',r-1,j),('v',r,j))
            if j:G.add_edge(('h',r,j-1),('h',r,j))
    return G,T

def paths(d,left,right):
    if len(left)>len(right):left,right=right,left
    for r,(a,b) in enumerate(zip(left,right)):
        step=1 if a<=b else -1
        yield [('t',a)]+[('v',i,a) for i in range(r+1)]+[('h',r,j) for j in range(a,b+step,step)]+[('v',i,b) for i in range(r,-1,-1)]+[('t',b)]

def signed_threshold(G,k):
    n=len(G);s=n;t=n+1;M=max(1,max(dict(G.degree()).values()))
    E=[(u,v,'-') for u,v in G.edges()]
    for v in G:E.extend([(s,v,'+'),(t,v,'+')]*M)
    E.extend([(s,t,'-')]*(n*M-k+1))
    return E

if __name__=='__main__':
    atlas=[G for G in nx.graph_atlas_g() if len(G)>=3 and nx.is_connected(G) and max(dict(G.degree()).values())<=3]
    eq=0
    for G in atlas:
        a,b,L=brute_invariants(G);ok=L==2*a-b+1;eq+=ok
        assert cubic_test(G)==ok,(G.edges(),a,b,L)
    print('subcubic atlas',len(atlas),'equality',eq,flush=True)
    rng=random.Random(22);tested=0
    for n in range(8,12):
        for trial in range(15):
            G=nx.random_labeled_tree(n,seed=rng.randrange(10**9))
            if max(dict(G.degree()).values())>3:continue
            for u,v in combinations(G,2):
                if G.degree(u)<3 and G.degree(v)<3 and rng.random()<.05:G.add_edge(u,v)
            a,b,L=brute_invariants(G);assert cubic_test(G)==(L==2*a-b+1);tested+=1
    print('subcubic random',tested,flush=True)
    # All signed simple graphs on four vertices, including nonconnected cases.
    e=list(combinations(range(4),2));cnt=0
    for z in product('0+-',repeat=len(e)):
        H=[(u,v,s) for (u,v),s in zip(e,z) if s!='0']
        assert max(score(H,x) for x in product(range(2),repeat=4))==max(deleted_score(H,x) for x in product(range(3),repeat=4));cnt+=1
    print('signed deletion restoration',cnt,flush=True)
    # Direct graph-invariant validation on every connected signed graph on <=3 vertices.
    cnt=0
    for n in (2,3):
        e=list(combinations(range(n),2))
        for z in product('0+-',repeat=len(e)):
            H=[(u,v,s) for (u,v),s in zip(e,z) if s!='0'];F=nx.Graph();F.add_nodes_from(range(n));F.add_edges_from((u,v) for u,v,s in H)
            if not nx.is_connected(F):continue
            G,B=convert(H,n);A=set(G)-B;m=nx.number_connected_components(G.subgraph(B));a=len(A);L=a-m+1
            assert max(dict(G.degree()).values())<=4 and B=={next(iter(G[v])) for v in G if G.degree(v)==1}
            b=next(len(G)-d for d in range(len(G)+1) if any(nx.is_bipartite(G.subgraph(set(G)-set(S))) for S in combinations(G,d)))
            expect=max(score(H,x) for x in product(range(2),repeat=n))
            assert L-(2*a-b+1)==expect;cnt+=1
    print('direct graph gap',cnt,flush=True)
    cnt=0
    for d in range(1,13):
        G,T=crossbar(d);assert max(dict(G.degree()).values())<=3 and all(G.degree(t)==1 for t in T)
        for c in product(range(2),repeat=d):
            E=set();P=list(paths(d,[j for j in range(d) if c[j]==0],[j for j in range(d) if c[j]==1]))
            assert len(P)==min(c.count(0),c.count(1))
            for p in P:
                assert c[p[0][1]]!=c[p[-1][1]]
                for u,v in zip(p,p[1:]):
                    edge=frozenset((u,v));assert G.has_edge(u,v) and edge not in E;E.add(edge)
            cnt+=1
    print('crossbar terminal cuts',cnt,flush=True)
    cnt=0
    for G in nx.graph_atlas_g():
        if not 2<=len(G)<=5 or not nx.is_connected(G):continue
        n=len(G);C=max(sum(x[u]!=x[v] for u,v in G.edges()) for x in product(range(2),repeat=n))
        for k in range(1,G.number_of_edges()+1):
            E=signed_threshold(G,k);M=max(score(E,x) for x in product(range(2),repeat=n+2));assert M==max(0,C-k+1);cnt+=1
    print('max-cut threshold reduction',cnt,flush=True)
    print('PASS',flush=True)
