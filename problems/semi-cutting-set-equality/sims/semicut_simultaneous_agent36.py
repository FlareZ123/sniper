#!/usr/bin/env python3
"""Exact regression of the cyclic-rail minimal simultaneous obstruction."""
from itertools import combinations
import heapq

def distances(n,edges,root,omit=frozenset()):
    g=[[] for _ in range(n)]
    for i,(a,b,w) in enumerate(edges):
        if i not in omit:g[a].append((b,w));g[b].append((a,w))
    d=[float('inf')]*n;d[root]=0;h=[(0,root)]
    while h:
        x,v=heapq.heappop(h)
        if x!=d[v]:continue
        for u,w in g[v]:
            if x+w<d[u]:d[u]=x+w;heapq.heappush(h,(d[u],u))
    return d

def forest_components(n,edges,ids):
    p=list(range(n))
    def root(a):
        while p[a]!=a:a=p[a]
        return a
    for i in ids:
        a,b,_=edges[i];a,b=root(a),root(b)
        if a==b:return None
        p[a]=b
    return tuple(root(a) for a in range(n))

def make(q,subdivide=False):
    z=2*q;u=z+1;n=u+1;E=[];F=set();Q=[];spokes=[];ring=set();T=[z]+[2*i+1 for i in range(q)]
    def add(a,b,w):
        nonlocal n
        if not subdivide:
            E.append((a,b,w));return {len(E)-1}
        p=a;ids=set()
        for j in range(w):
            x=b if j==w-1 else n
            if x==n:n+=1
            E.append((p,x,1));ids.add(len(E)-1);p=x
        return ids
    for i in range(q):
        p=2*i;t=p+1
        Q.append(add(p,t,3 if i==0 else 2));ring |= Q[-1]
        spokes.append(add(z,p,1))
        if i==0:
            s=add(2*(q-1),u,1);F|=s;ring|=s;ring|=add(u,t,1)
        else:
            s=add(2*(i-1),t,1);F|=s;ring|=s
    return n,E,F,Q,spokes,ring,T

def check(q,subdivide):
    n,E,F,Q,spokes,ring,T=make(q,subdivide)
    assert len(F)==len(T)-1==q
    allQ=set.union(*Q)
    assert forest_components(n,E,F|allQ) is not None
    for i,a in enumerate(T):
        d=distances(n,E,a);dh=distances(n,E,a,F)
        for b in T[i+1:]:assert d[b]<dh[b]
    for i,Q_i in enumerate(Q):
        p,t=2*i,2*i+1
        L=3 if i==0 else 2
        assert sum(E[e][2] for e in Q_i)==L==distances(n,E,p)[t]
        for e in Q_i:assert distances(n,E,p,{e})[t]>L
    for j in range(q):
        S=ring-{min(Q[j])};S |= spokes[j]
        assert F <= S and (allQ-Q[j])<=S
        assert len(S)==n-1
        C=forest_components(n,E,S);assert C is not None and len(set(C))==1
        D=forest_components(n,E,S-F);assert D is not None
        assert len({D[t] for t in T})==len(T)==len(set(D))
    C=forest_components(n,E,allQ);assert C is not None
    assert all(any(C[E[e][1] if E[e][0]==T[0] else E[e][0]]==C[t] for t in T[1:]) for e in set.union(*spokes))
    return n,len(E),q*(q+1)//2,q

if __name__=='__main__':
    cases=[check(q,False) for q in range(2,101)]+[check(q,True) for q in range(2,41)]
    print('PASS',len(cases),'instances,',sum(c[2] for c in cases),'strict terminal pairs,',sum(c[3] for c in cases),'maximal proper subfamily witnesses')
    print('q=2 weighted/unweighted (vertices, edges, terminal pairs, witnesses):',check(2,False),check(2,True))
