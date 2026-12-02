#!/usr/bin/env python3
"""Exact replay of multi-sink routing and split-graph counting construction."""
from fractions import Fraction as Q
from itertools import combinations, product
from random import Random
import networkx as nx


def solve(a,b):
    n=len(b)
    t=[[Q(x) for x in row]+[Q(y)] for row,y in zip(a,b)]
    for i in range(n):
        p=next(j for j in range(i,n) if t[j][i]); t[i],t[p]=t[p],t[i]
        d=t[i][i]; t[i]=[x/d for x in t[i]]
        for j in range(n):
            if i==j or not t[j][i]:continue
            d=t[j][i]; t[j]=[x-d*y for x,y in zip(t[j],t[i])]
    return [t[i][-1] for i in range(n)]


def rank_mod(rows,n,p=1000003):
    basis={}
    for row in rows:
        v=[int(x)%p for x in row]
        for i in sorted(basis):
            if v[i]:
                d=v[i]; v=[(a-d*b)%p for a,b in zip(v,basis[i])]
        i=next((i for i,x in enumerate(v) if x),None)
        if i is not None:
            inv=pow(v[i],-1,p);basis[i]=[x*inv%p for x in v]
    return len(basis)


def verify(F,D,w):
    V=list(F); A=[i for i in V if D.out_degree(i)]; S=set(V)-set(A)
    assert all(nx.is_connected(nx.complement(F.subgraph(list(D[i])))) for i in A)
    assert all(any(nx.has_path(D,i,s) for s in S) for i in A)
    M=[[sum(w[k] for k in D[i]) if i==j else -w[j] if D.has_edge(j,i) else 0 for j in A] for i in A]
    t=dict(zip(A,solve(M,[1]*len(A))))
    assert all(x>0 for x in t.values())
    v={(i,j):t[i] for i,j in D.edges()};v.update({(j,i):-t[i] for i,j in D.edges()})
    def get(i,j):return v.get((i,j),Q(0))
    qs={i:sum(w[j]*get(i,j) for j in V) for i in V}
    assert all(qs[i]==1 for i in A)
    assert all(qs[i]<=0 for i in S)
    E=sorted(tuple(sorted(e)) for e in F.edges());ids={e:i for i,e in enumerate(E)}
    def add(row,i,j,x):
        if F.has_edge(i,j):row[ids[tuple(sorted((i,j)))]]+=x if i<j else -x
    rows=[]
    for i in A:
        row=[0]*len(E)
        for j in F[i]:add(row,i,j,w[j])
        rows.append(row)
    for i,j,k in combinations(V,3):
        if get(i,j)+get(j,k)+get(k,i)==0:
            row=[0]*len(E)
            for a,b in [(i,j),(j,k),(k,i)]:add(row,a,b,1)
            rows.append(row)
    assert rank_mod(rows,len(E))==len(E)
    return tuple(get(i,j) for i,j in E)


def split(C,I,neigh,orientation):
    F=nx.Graph(); F.add_nodes_from(C+I);F.add_edges_from(combinations(C,2));F.add_edges_from((c,i) for c in C for i in neigh[c]);D=nx.DiGraph();D.add_nodes_from(F)
    for c in C:
        D.add_edges_from((c,i) for i in neigh[c])
    k=0
    for c,d in combinations(C,2):
        a,b=neigh[c]-neigh[d],neigh[d]-neigh[c]
        assert a or b
        if a and b:
            bit=orientation[k];k+=1
            D.add_edge(c,d) if bit==0 else D.add_edge(d,c)
        elif a:D.add_edge(c,d)
        else:D.add_edge(d,c)
    assert k==len(orientation)
    return F,D


def main():
    rng=Random(306)
    small=0;orientations=0;seeded=0
    # Every distinct-neighborhood split template on at most 6 vertices,
    # all incomparable directions, canonical order of the clique's profiles.
    for ni in range(1,5):
        I=list(range(ni)); profiles=[set(j for j in I if m>>j&1) for m in range(1<<ni)]
        for nc in range(1,min(6-ni,len(profiles))+1):
            C=list(range(ni,ni+nc))
            for family in combinations(profiles,nc):
                N=dict(zip(C,family)); r=sum(bool(N[c]-N[d]) and bool(N[d]-N[c]) for c,d in combinations(C,2))
                w={v:1+(v*v+3*v)%11 for v in C+I}
                seen=set()
                for bits in product(range(2),repeat=r):
                    F,D=split(C,I,N,bits);seen.add(verify(F,D,w));orientations+=1
                assert len(seen)==2**r
                small+=1
    # Large antichain families and arbitrary cyclic tournament choices.
    for _ in range(80):
        ni=rng.randrange(4,9);I=list(range(ni));p=list(combinations(I,ni//2));rng.shuffle(p);nc=rng.randrange(2,min(len(p),16)+1);C=list(range(ni,ni+nc));N={c:set(s) for c,s in zip(C,p)}
        F,D=split(C,I,N,[rng.randrange(2) for _ in combinations(C,2)]);w={v:rng.randrange(1,41) for v in F};verify(F,D,w);seeded+=1
    # General orientation family: complete bipartite with one nonempty side
    # of chosen sinks, allowing nontrivial directed cycles off the sinks.
    for _ in range(80):
        p,q=rng.randrange(2,8),rng.randrange(2,8);F=nx.complete_bipartite_graph(p,q);D=nx.DiGraph();D.add_nodes_from(F);sinks={0,1}
        for a,b in F.edges():
            if a in sinks:D.add_edge(b,a)
            elif rng.randrange(2):D.add_edge(a,b)
            else:D.add_edge(b,a)
        # Every non-sink can reach some sink, including newly formed sinks.
        S={v for v in D if not D.out_degree(v)}
        if all(any(nx.has_path(D,v,s) for s in S) for v in D if v not in S):
            verify(F,D,{v:rng.randrange(1,31) for v in F});seeded+=1
    print(f'PASS {small} split templates, {orientations} exact orientations, {seeded} seeded routing cases')
if __name__=='__main__':main()
