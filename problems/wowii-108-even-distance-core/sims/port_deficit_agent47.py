#!/usr/bin/env python3
"""Diagnostics for the quantitative reciprocal-geodesic packing inequality.
Requires NetworkX. No computation is used in the theorem proof.
"""
from collections import defaultdict
from fractions import Fraction
from random import Random
import networkx as nx


def maximum_independent(H):
    return max(nx.find_cliques(nx.complement(H)), key=len)


def check(G, I, R=None):
    I = set(I)
    dist = dict(nx.all_pairs_shortest_path_length(G))
    E = {v: {w for w in G if dist[v][w] % 2 == 0} for v in G}
    M = max(map(len, E.values()))
    P = nx.Graph()
    P.add_nodes_from(I)
    P.add_edges_from((v, w) for v in I for w in (I & E[v]) - {v})
    R = maximum_independent(P) if R is None else R
    r, a = len(R), len(I)
    s = M-r+1
    delta = r*s-a
    assert delta >= 0
    C = [{v for v in I if E[v] & set(R) == {x}} for x in R]
    d = [s-len(A) for A in C]
    assert 0 <= sum(d) <= 2*delta
    for A in C:
        for v in A:
            assert A <= E[v] and len(E[v] & I) <= s
    p = {}
    for i, x in enumerate(R):
        for j in range(i+1, r):
            path = nx.shortest_path(G, x, R[j])
            p[i,j], p[j,i] = path[-2], path[1]
    X = [E[x] - I - {p[i,j] for j in range(r) if j != i}
         for i,x in enumerate(R)]
    assert all(len(X[i]) <= d[i] for i in range(r))
    b = {(i,j): sum(any(G.has_edge(v,z) for z in X[i]) for v in C[j])
         for i in range(r) for j in range(r) if i != j}
    q = {(i,j): d[i]+b[j,i] for i,j in p}
    Q = sum(q.values())
    assert Q <= M*sum(d)
    for (i,j), v in p.items():
        assert len(E[v] & C[i]) >= s-q[i,j]
        W = {w for w in E[v] - I - {v}
             if G.has_edge(w,R[i]) or G.has_edge(w,R[j])}
        assert len(W) <= q[i,j]
    groups = [defaultdict(list) for _ in R]
    for (i,j),v in p.items():
        groups[j][v].append(i)
    g = [len(T) for T in groups]
    for j,T in enumerate(groups):
        for v, inds in T.items():
            assert sum(q[i,j] for i in inds) >= (len(inds)-1)*(s-1)
            for i in inds:
                assert g[j]-1 <= q[i,j]+q[j,i]+d[i]
    assert sum(x*(x-1) for x in g) <= (r-1+2*M)*sum(d)
    O=sum(len(E[x]&I) for x in R)-a
    e=[s-len(E[x]&I) for x in R]
    assert sum(e)==delta-O and all(len(X[i])<=e[i] for i in range(r))
    assert Q <= (r-1)*sum(d)+s*sum(e)
    # Each virtual port has several labels, but its entire even budget is shared.
    charged=defaultdict(set)
    odd_charged=defaultdict(set)
    budget={}
    for j,T in enumerate(groups):
        for v,inds in T.items():
            budget[v]=sum(q[i,j] for i in inds)-(len(inds)-1)*(s-1)
            assert budget[v]>=0
            assert len({w for w in E[v]-I-{v} if any(G.has_edge(w,R[k]) for k in inds+[j])})<=budget[v]
            i=inds[0]
            u=p[j,i]
            for w in T:
                if w==v: continue
                if not G.has_edge(v,w):
                    assert w in E[v] and w not in charged[v]
                    charged[v].add(w)
                elif w in E[u]:
                    assert w not in charged[u]
                    charged[u].add(w)
                else:
                    assert w in X[i] and w not in odd_charged[i]
                    odd_charged[i].add(w)
    assert all(len(W)<=budget[v] for v,W in charged.items())
    assert all(len(W)<=e[i] for i,W in odd_charged.items())
    assert sum(x*(x-1) for x in g)+(r*(r-1)-sum(g))*(s-1)<=Q+sum(e)
    if r>=2:
        mu=min(g*(g-1)+(r-1-g)*(s-1) for g in range(1,r))
        K=max(M+1,2*(r-1))
        assert r*mu<=K*delta
    if s > 1:
        L = max(0, Fraction(r*(r-1)) - Fraction(2*M*delta,s-1))
        assert L*L <= r*(2*(r-1+2*M)*delta+r*(r-1))
    return M,a,r


def port_family(k,t,matching=False):
    G=nx.Graph()
    I=[]
    for i in range(k):
        P=[('p',i,j) for j in range(k) if j!=i]
        A=[('a',i,j) for j in range(t*(2 if matching else 1))]
        G.add_nodes_from(P+A)
        G.add_edges_from((x,y) for n,x in enumerate(P) for y in P[n+1:])
        G.add_edges_from((x,y) for x in P for y in A)
        if matching:
            G.add_edges_from(zip(A[::2],A[1::2])); I.extend(A[::2])
        else: I.extend(A)
        G.add_edges_from((('p',i,j),('p',j,i)) for j in range(i))
    return G,I


def upper(M):
    best=0
    for r in range(1,M+1):
        s=M-r+1
        lo,hi=0,r*s
        while lo<hi:
            a=(lo+hi+1)//2
            delta=r*s-a
            L=max(0,r*(r-1)*(s-1)-2*M*delta)
            ok=s==1 or L*L<=r*(2*(r-1+2*M)*delta+r*(r-1))*(s-1)**2
            if ok: lo=a
            else: hi=a-1
        best=max(best,lo)
    return best


def upper_shared(M):
    best=M
    for r in range(2,M+1):
        s=M-r+1
        g=min(r-1,max(1,s//2))
        mu=g*(g-1)+(r-1-g)*(s-1)
        K=max(M+1,2*(r-1))
        best=max(best,r*s-(r*mu+K-1)//K)
    return best


def main():
    N=0
    for G in nx.graph_atlas_g():
        if len(G) and nx.is_connected(G):
            check(G, maximum_independent(G));N+=1
    print('atlas',N,'PASS')
    rng=Random(47108)
    N=0
    for n in range(4,26):
        for j in range(15):
            G=nx.gnp_random_graph(n, rng.uniform(.03,.85),seed=rng.randrange(2**32))
            if nx.is_connected(G):
                check(G,maximum_independent(G)); N+=1
    print('connected random',N,'PASS')
    N=0
    for k in range(2,10):
        for t in range(2,10):
            for matching in [False,True]:
                G,I=port_family(k,t,matching)
                check(G,I,[('a',i,0) for i in range(k)]);N+=1
    print('port families',N,'PASS')
    for M in [10,20,50,100,200,500,1000,2000]:
        U=upper(M)
        print(M,U,U/(M+1)**2,upper_shared(M),upper_shared(M)/(M+1)**2)

if __name__=='__main__': main()
