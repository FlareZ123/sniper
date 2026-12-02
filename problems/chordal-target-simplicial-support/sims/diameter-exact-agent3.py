"""Exact diagnostics for the analytic all-diameter theorem. NetworkX 3.6.1."""
from fractions import Fraction as F
from itertools import combinations
import random
import networkx as nx

def coeff_generic(m,n):
    R=F(m+4,m+2)
    a=F(2*m,(m+2)*(m-1));b=R/F(n-1)
    return a,R-a-b,b

def diagnostic(g):
    h=nx.diameter(g)
    if h<4:return (0,0,0,0,0,0,0)
    d=dict(nx.all_pairs_shortest_path_length(g))
    S=[u for u in g if all(g.has_edge(v,w) for v,w in combinations(g[u],2))]
    diam=[(a,b) for a,b in combinations(S,2) if d[a][b]==h]
    assert diam
    counts=[1,0,0,0,0,0,0]
    R=F(2**h+8,2**h+4)
    for x in g:
        if x in S:continue
        p=max(d[x].values()); k=d[x]
        def test(sources,coeffs):
            assert min(coeffs)>=0 and sum(coeffs)<=R
            for w in g:
                assert sum(c*2**d[u][w] for u,c in zip(sources,coeffs))>=2**k[w]
        for a,b in diam:
            if max(k[a],k[b])<=h-2:
                test([a,b],[F(1,2),F(1,2)])
                counts[1]+=1
        if any(max(k[a],k[b])<=h-2 for a,b in diam):continue
        assert p>=h-1
        s=next(u for u in S if k[u]==p)
        if p==h-1:
            a,b=diam[0]
            s,b=(a,b) if k[a]>=k[b] else (b,a)
            assert k[s]==p
        H=next(set(K) for K in nx.connected_components(g.subgraph([u for u in g if k[u]>=2])) if s in K)
        B={u for v in H for u in g[v] if u not in H}
        assert all(g.has_edge(u,v) for u,v in combinations(B,2))
        t=next(u for u in S if u not in H)
        assert t not in B and t!=x
        if p==h:
            q=k[t];m=2**p
            if q>=3:test([s,t],[F(1,2),F(1,2)])
            else:
                alpha=F(3*m,m*m+3*m-4);c=F(m+1,m+4)
                test([s,t],[alpha/c,(1-alpha)/c])
            counts[2]+=1;continue
        far=[u for u in S if u not in H and k[u]>=3]
        if far:
            test([s,far[0]],[F(1,2),F(1,2)])
            counts[3]+=1;continue
        assert all(k[u]<=2 for u in g if u not in H)
        t=b if b not in H else t
        if min(d[t][v] for v in B)>=2:
            test([s,t],[F(1,2),F(1,2)])
            counts[3]+=1;continue
        m=2**p
        if k[t]==1:
            alpha=F(m,(m+2)*(m-1));c=F(m+1,m+2)
            test([s,t],[alpha/c,(1-alpha)/c])
            counts[4]+=1;continue
        if b not in H:
            alpha=F(2*m,(m+4)*(m-2));c=F(m+2,m+4)
            test([s,b],[alpha/c,(1-alpha)/c])
            counts[5]+=1;continue
        n=2**k[b]
        lam=coeff_generic(m,n)
        test([s,t,b],lam)
        rows=[(F(1,m),1,1),(F(m,n),1,F(1,n)),(F(m,4),F(1,4),F(n,4)),(F(m,2*n),1,F(1,2))]
        for w in g:
            rho=[F(2)**(d[u][w]-k[w]) for u in (s,t,b)]
            assert any(all(z>=q for z,q in zip(rho,row)) for row in rows)
        counts[6]+=1
    return tuple(counts)

def rand_chordal(n,rng):
    g=nx.Graph();g.add_node(0)
    for i in range(1,n):
        v=rng.randrange(i);ns=list(g[v]);rng.shuffle(ns);q=[v]
        for w in ns:
            if all(g.has_edge(w,u) for u in q) and rng.random()<.7:q.append(w)
        g.add_edges_from((i,w) for w in q)
    return g

def interval(n,L,span,rng):
    ints=[(a:=rng.randrange(L),min(L,a+rng.randrange(1,span+1))) for _ in range(n)]
    g=nx.Graph();g.add_nodes_from(range(n))
    g.add_edges_from((i,j) for i in range(n) for j in range(i) if max(ints[i][0],ints[j][0])<=min(ints[i][1],ints[j][1]))
    return g

def critic(h):
    ints={0:(0,4),1:(1,6),2:(2,5),3:(3,8),5:(5,10),6:(6,7),7:(7,9),8:(8,12),10:(10,15),12:(12,16),13:(13,14)}
    g=nx.Graph();g.add_nodes_from(ints)
    g.add_edges_from((i,j) for i,j in combinations(ints,2) if max(ints[i][0],ints[j][0])<=min(ints[i][1],ints[j][1]))
    b,t=12,13
    for _ in range(4,h):
        B=max(g)+1;T=B+1
        g.add_edges_from([(b,B),(t,B),(t,T),(B,T)])
        b,t=B,T
    assert nx.diameter(g)==h
    assert [u for u in g if all(g.has_edge(v,w) for v,w in combinations(g[u],2))]==[0,t]
    assert [nx.shortest_path_length(g,u,v) for u,v in [(0,2),(t,b),(0,b),(t,2),(6,b),(6,2)]]==[1,1,h-1,h-1,h-1,2]
    return nx.convert_node_labels_to_integers(g)

def add(a,b):return [u+v for u,v in zip(a,b)]
tot=[0]*7
for g in nx.graph_atlas_g():
    if len(g) and nx.is_connected(g) and nx.is_chordal(g):tot=add(tot,diagnostic(g))
print("atlas",tot)
rng=random.Random(63214);tot=[0]*7
for i in range(2500):
    if i%2==0:g=rand_chordal(rng.randrange(9,36),rng)
    else:g=interval(rng.randrange(9,36),rng.randrange(10,32),rng.randrange(3,10),rng)
    if nx.is_connected(g):tot=add(tot,diagnostic(g))
print("random",tot)
tot=[0]*7
for h in range(4,31):tot=add(tot,diagnostic(critic(h)))
print("lower family",tot)
for p in range(3,60):
    for r in range(2,p+1):
        m,n=2**p,2**r;lam=coeff_generic(m,n)
        assert min(lam)>=0 and sum(lam)==F(m+4,m+2)
        for row in [(F(1,m),1,1),(F(m,n),1,F(1,n)),(F(m,4),F(1,4),F(n,4)),(F(m,2*n),1,F(1,2))]:
            assert sum(a*b for a,b in zip(lam,row))>=1
print("1710 exponent-pair checks PASS")
