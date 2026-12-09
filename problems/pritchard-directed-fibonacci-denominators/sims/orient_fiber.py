#!/usr/bin/env python3
"""Exact directed lifts of Pritchard's Fibonacci vertices. Requires networkx."""
from fractions import Fraction
from math import gcd
import networkx as nx

def rank(rows):
    basis = {}
    for row in rows:
        a = list(map(Fraction, row))
        for j in sorted(basis):
            if a[j]:
                c = a[j]
                a = [x-c*y for x,y in zip(a,basis[j])]
        j = next((j for j,v in enumerate(a) if v),None)
        if j is not None:
            v = a[j]
            basis[j] = [x/v for x in a]
    return len(basis)

def cut_rows(n,E):
    return [[int((mask>>u)&1 and not (mask>>v)&1) for u,v in E]
            for mask in range(1,(1<<n)-1)]

def fib_graph(t):
    assert t >= 3
    f=[0,1]
    for _ in range(2,t+1): f.append(f[-1]+f[-2])
    D=f[t]; E={}
    def add(u,v,c):
        u,v=u-1,v-1; e=tuple(sorted((u,v)))
        assert u!=v and c>0 and e not in E
        E[e]=c
    for i in range(1,t+1): add(2*i-1,2*i,D)
    for i in range(2,t): add(1,2*i,f[t-i])
    add(1,2*t,1)
    for i in range(3,t+1):
        add(2*i-3,2*i-1,f[t-i+1]); add(2*i-4,2*i-1,D-f[t-i+2])
    add(2,3,f[t-1]); add(2*t-2,2*t,D-1)
    assert len(E)==4*t-3
    return 2*t,E,D

def directed_lift(n,E,D,force=None):
    G=nx.DiGraph(); src=('s',); snk=('t',); remaining=[D]*n
    w={}
    if force is not None:
        u,v=force; c=E[tuple(sorted(force))]; w[u,v]=c; w[v,u]=0
        remaining[u]-=c; assert remaining[u]>=0
    for (u,v),c in E.items():
        if force is not None and {u,v}==set(force): continue
        z=('e',u,v);G.add_edge(src,z,capacity=c)
        for a in (u,v): G.add_edge(z,('v',a),capacity=c)
    for v,b in enumerate(remaining): G.add_edge(('v',v),snk,capacity=b)
    val,fl=nx.maximum_flow(G,src,snk)
    assert val==sum(remaining)
    for (u,v),c in E.items():
        if force is not None and {u,v}==set(force): continue
        z=('e',u,v); w[u,v]=fl[z][('v',u)]; w[v,u]=fl[z][('v',v)]
    for _ in range(len(E)+1):
        H=nx.Graph(); H.add_nodes_from(range(n)); H.add_edges_from((u,v) for u,v in E if w[u,v] and w[v,u])
        cycle=nx.cycle_basis(H)
        if not cycle: break
        C=cycle[0]; forward=list(zip(C,C[1:]+C[:1])); delta=min(w[v,u] for u,v in forward)
        assert delta>0
        for u,v in forward: w[u,v]+=delta; w[v,u]-=delta
    else: raise AssertionError('cycle cancellation not terminating')
    return {e:c for e,c in w.items() if c}

def verify(t, exhaustive=False):
    n,E,D=fib_graph(t)
    G=nx.Graph();G.add_nodes_from(range(n));G.add_weighted_edges_from((u,v,c) for (u,v),c in E.items())
    assert all(G.degree(v,weight='weight')==2*D for v in G)
    assert nx.stoer_wagner(G,weight='weight')[0]==2*D
    T=[{i} for i in range(n)]+[{2*i,2*i+1} for i in range(t)]+[set(range(2*i)) for i in range(2,t-1)]
    rows=[[int((u in S)!=(v in S)) for u,v in E] for S in T]
    assert len(T)==len(E)
    assert all(sum(a*b for a,b in zip(row,E.values()))==2*D for row in rows)
    assert rank(rows)==len(E)
    w=directed_lift(n,E,D,force=(0,1))
    assert w[0,1]==D and min(w.values())==1
    assert gcd(D,*w.values())==1
    assert all(sum(c for (u,v),c in w.items() if u==a)==D==sum(c for (u,v),c in w.items() if v==a) for a in range(n))
    assert all(w.get((u,v),0)+w.get((v,u),0)==c for (u,v),c in E.items())
    H=nx.Graph();H.add_nodes_from(range(n));H.add_edges_from((u,v) for u,v in E if w.get((u,v),0) and w.get((v,u),0))
    assert nx.is_forest(H)
    DT=T+[set(range(n))-S for S in T]
    M=[[int(u in S and v not in S) for u,v in w] for S in DT]
    assert all(sum(a*b for a,b in zip(row,w.values()))==D for row in M)
    assert rank(M)==len(w)
    if exhaustive:
        R=cut_rows(n,list(w)); z=[sum(a*b for a,b in zip(row,w.values())) for row in R]
        assert min(z)==D and rank(row for row,s in zip(R,z) if s==D)==len(w)
    return n,len(w),D

if __name__=='__main__':
    for t in range(3,31):
        print(*verify(t,exhaustive=t<=8),flush=True)
    print('PASS 28 exact Pritchard lifts; exhaustive directed cuts for t<=8')
