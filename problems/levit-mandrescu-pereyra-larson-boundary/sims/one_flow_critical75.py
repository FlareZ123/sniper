#!/usr/bin/env python3
"""One max-flow for all weighted critical invariants; independent brute-force tests.

Python 3 + NetworkX. Integer weights >=0; rational input can be scaled.
No reliance on A109's implementation. All residual comparisons exact.
"""
from itertools import product
import random
import networkx as nx


def neighbors(G, S):
    return {y for x in S for y in G[x]}


def independent(G, S):
    return all(not (u in S and v in S) for u, v in G.edges)


def weight(w, S):
    return sum(w[x] for x in S)


def difference(G, w, S):
    return weight(w, S) - weight(w, neighbors(G, S))


def closure(adj, S):
    seen = set(S)
    todo = list(S)
    while todo:
        for v in adj[todo.pop()]:
            if v not in seen:
                seen.add(v)
                todo.append(v)
    return seen


def critical_invariants(G, w):
    """Returns d, kernel, diadem, positive Larson part, nucleus, and A.

    Assumes vertex labels 0,...,n-1. Exactly one max-flow call. The
    nucleus definition maximizes weight, not number of zero vertices.
    """
    n = len(G)
    assert set(G) == set(range(n)) and all(w[x] >= 0 for x in G)
    total = sum(w)
    s, t = 2*n, 2*n+1
    H = nx.DiGraph()
    H.add_nodes_from(range(2*n+2))
    for x in G:
        H.add_edge(s, x, capacity=w[x])
        H.add_edge(n+x, t, capacity=w[x])
    for u, v in G.edges:
        H.add_edge(u, n+v, capacity=total+1)
        H.add_edge(v, n+u, capacity=total+1)
    R = nx.algorithms.flow.preflow_push(H, s, t)
    d = total - R.graph['flow_value']
    adj = {u: [v for v, dat in R[u].items() if dat['capacity'] > dat['flow']]
           for u in R}
    base = closure(adj, {s})
    assert t not in base
    kernel = {x for x in G if x in base}
    reach = [closure(adj, {x}) for x in G]
    diadem = {x for x in G if t not in reach[x] and n+x not in base | reach[x]}
    # Each successful test supplies an actual critical independent witness.
    for x in diadem:
        cut = base | reach[x]
        X = {v for v in G if v in cut}
        S = X - neighbors(G, X)
        assert x in S and independent(G, S) and difference(G,w,S) == d
    positive = {x for x in G if w[x] > 0}
    Dpos = diadem & positive
    L = Dpos | (neighbors(G, Dpos) & positive)
    nucleus = L - neighbors(G, Dpos)
    # Greedy feasibility on all vertices; no repeated max-flow.
    A = set()
    cur = set(base)
    for x in G:
        cand = cur | reach[x]
        if t not in cand and all(n+y not in cand for y in A | {x}):
            A.add(x)
            cur = cand
    assert independent(G,A) and difference(G,w,A) == d
    return d,kernel,diadem,L,nucleus,A


def brute(G,w):
    n=len(G)
    sets=[]
    for b in range(1<<n):
        S={x for x in G if b>>x&1}
        if independent(G,S): sets.append(S)
    d=max(difference(G,w,S) for S in sets)
    crit=[S for S in sets if difference(G,w,S)==d]
    a=max(weight(w,S) for S in crit)
    mc=[S for S in crit if weight(w,S)==a]
    ker=set.intersection(*crit)
    D=set.union(*crit)
    Nuc=set.intersection(*mc)
    pos={x for x in G if w[x]>0}
    L=(mc[0]|neighbors(G,mc[0]&pos))&pos
    assert all(((S|neighbors(G,S&pos))&pos)==L for S in mc)
    assert all(any(S<=T for T in mc) for S in crit)
    assert D==set.union(*mc)
    return d,ker,D,L,Nuc,a


def support_formula(G,w,A):
    """One crown flow checks every critical independent set via closure."""
    pos={x for x in G if w[x]>0}
    A=A&pos
    B=neighbors(G,A)&pos
    L=A|B
    R=pos-L
    T=L|(set(G)-pos)
    s,t='s','t'
    H=nx.DiGraph()
    H.add_nodes_from([s,t,*L])
    K=sum(w)+1
    for a in A: H.add_edge(a,t,capacity=w[a])
    for b in B:
        H.add_edge(s,b,capacity=w[b])
        for a in G[b]:
            if a in A: H.add_edge(b,a,capacity=K)
    val,f=nx.maximum_flow(H,s,t)
    assert val==weight(w,B)
    seed={a for a in A if f[a][t]<w[a]}
    support={u:set() for u in G}
    for b in B:
        for a in f[b]:
            if a in A and f[b][a]>0:
                support[a].add(b);support[b].add(a)
    P={u for u in T if set(G[u])&R}
    arcs={u:set().union(*(support[v] for v in G[u])) for u in T}
    d=difference(G,w,A)
    for mask in range(1<<len(G)):
        I={x for x in G if mask>>x&1}
        expected=independent(G,I) and difference(G,w,I)==d
        actual=(I<=T and independent(G,I) and seed<=I and not I&P and
                all(arcs[u]<=I for u in I))
        assert actual==expected,(G.edges,w,I,A,B,seed,actual,expected)


def run_tests():
    rng=random.Random(755253)
    count=0
    atlas=nx.graph_atlas_g()
    for G in atlas:
        n=len(G)
        if n<=4:
            ws=product(range(4),repeat=n)
        elif n<=5:
            ws=[(1,)*n]+[tuple(rng.randrange(5) for _ in G) for _ in range(12)]
        else:
            ws=[tuple(rng.randrange(8) for _ in G) for _ in range(3)]
        for w in ws:
            a=critical_invariants(G,w)
            b=brute(G,w)
            assert a[:5]==b[:5],(G.edges,w,a,b)
            assert weight(w,a[5])==b[5]
            support_formula(G,w,a[5])
            count+=1
    # A few larger graphs, still fully enumerable.
    for n in range(8,12):
        for _ in range(30):
            G=nx.gnp_random_graph(n,rng.random(),seed=rng.randrange(1<<31))
            w=tuple(rng.randrange(10) for _ in G)
            a=critical_invariants(G,w);b=brute(G,w)
            assert a[:5]==b[:5] and weight(w,a[5])==b[5]
            support_formula(G,w,a[5]);count+=1
    print(f'{count} exact weighted graph instances passed; all critical subsets checked against support closure')

if __name__=='__main__': run_tests()
