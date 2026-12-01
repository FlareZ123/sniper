#!/usr/bin/env python3
"""Exact replay of X3C-to-C4-factor and square-preserving degree completion."""
from collections import defaultdict
from itertools import combinations
from functools import lru_cache
import random
import sys
sys.setrecursionlimit(10000)
import networkx as nx

def squares(G,left):
    pairs=defaultdict(list)
    for u in left:
        for p in combinations(sorted(G[u]),2):pairs[p].append(u)
    return {frozenset((u,v,a,b)) for (a,b),U in pairs.items() for u,v in combinations(U,2)}

def exact_cover(U,S):
    U=set(U);S=[frozenset(x) for x in S];by=defaultdict(list)
    for s in S:
        for u in s:by[u].append(s)
    @lru_cache(None)
    def f(U):
        if not U:return True
        u=min(U,key=lambda x:sum(s<=U for s in by[x]))
        return any(s<=U and f(U-s) for s in by[u])
    return f(frozenset(U))

def gadget(U,S):
    U=list(U);S=list(map(tuple,S));G=nx.Graph();expected=set();pcount=0
    def pair():
        nonlocal pcount
        p=pcount;pcount+=1;G.add_edge((p,0),(p,1));return p
    def block(P):return frozenset((p,s) for p in P for s in (0,1))
    def link(p,q):
        G.add_edges_from([((p,0),(q,1)),((q,0),(p,1))]);expected.add(block((p,q)))
    occ=defaultdict(list)
    for a,T in enumerate(S):
        for j,u in enumerate(T):
            for k in (0,1):occ[(u,k)].append((a,2*j+k))
    ports={}
    for u in U:
        for k in (0,1):
            O=occ[(u,k)];assert O
            P=[pair() for _ in range(2*len(O)-1)]
            for a,b in zip(P,P[1:]):link(a,b)
            for i,z in enumerate(O):ports[z]=P[2*i]
    for a,T in enumerate(S):
        P=[pair() for _ in range(6)]
        for g in range(3):
            left=P[2*g:2*g+2];h=(g+1)%3;right=P[2*h:2*h+2]
            G.add_edges_from(((p,0),(q,1)) for p in left for q in right)
            expected.add(frozenset([(p,0) for p in left]+[(q,1) for q in right]))
        for j,p in enumerate(P):link(p,ports[(a,j)])
    left={v for v in G if v[1]==0}
    assert max(dict(G.degree()).values())<=4
    assert squares(G,left)==expected
    two=defaultdict(int)
    for u in G:
        if u[1]==1:
            for p in combinations(sorted(G[u]),2):two[p]+=1
    assert max(two.values(),default=0)<=2
    for C in nx.connected_components(G):
        dl=sum(4-G.degree(v) for v in C if v[1]==0)
        dr=sum(4-G.degree(v) for v in C if v[1]==1)
        assert dl==dr and dl>0
    return G,left,expected

def lift_plan(G,left,D=4):
    Cs=list(nx.connected_components(G));L=[];R=[];tailL=[];tailR=[]
    for C in Cs:
        a=[u for u in sorted(C&left) for _ in range(D-G.degree(u))]
        b=[v for v in sorted(C-left) for _ in range(D-G.degree(v))]
        assert len(a)==len(b)>0
        L.append(a.pop());R.append(b.pop());tailL.extend(a);tailR.extend(b)
    pairs=list(zip(L,R[1:]+R[:1]))+list(zip(tailL,tailR))
    m=len(pairs);c=2*m*m+1
    shifts=[c*i+i*i for i in range(1,m+1)]
    S=sum(shifts[:len(Cs)]);bound=max(2*shifts[-1],16)
    N=S*(bound//S+1)+1
    assert N>bound and __import__('math').gcd(S,N)==1
    T=[0]+shifts
    assert len({(a+b)%N for a,b in combinations_with_replacement(T,2)})==len(T)*(len(T)+1)//2
    return pairs,shifts,N

def combinations_with_replacement(T,k):
    assert k==2
    for i,a in enumerate(T):
        for b in T[i:]:yield a,b

def materialize(G,left):
    pairs,shifts,N=lift_plan(G,left)
    H=nx.Graph()
    H.add_edges_from(((u,t),(v,t)) for t in range(N) for u,v in G.edges())
    for (u,v),s in zip(pairs,shifts):
        H.add_edges_from(((u,t),(v,(t+s)%N)) for t in range(N))
    assert set(dict(H.degree()).values())=={4} and nx.is_connected(H)
    W={(u,t) for u in left for t in range(N)}
    actual=squares(H,W);expected={frozenset((u,t) for u in Q) for Q in squares(G,left) for t in range(N)}
    assert actual==expected
    print('LIFT PASS',len(G),len(pairs),N,len(H),len(actual),flush=True)
    return H

def tests():
    rng=random.Random(261201)
    count=0;yes=0;no=0;largest=0
    for n in (3,6,9,12):
        triples=list(combinations(range(n),3))
        for rep in range(60 if n>3 else 1):
            S=triples if n==3 else rng.sample(triples,rng.randrange(n//3,min(len(triples),2*n)+1))
            if set().union(*map(set,S))!=set(range(n)):continue
            G,L,Q=gadget(range(n),S)
            result=exact_cover(range(n),S);value=exact_cover(G,Q)
            assert result==value,(n,S,result,value)
            count+=1;yes+=result;no+=not result;largest=max(largest,len(G))
            lift_plan(G,L)
    G=nx.complete_bipartite_graph(3,3);materialize(G,set(range(3)))
    G=nx.disjoint_union(nx.complete_bipartite_graph(3,3),nx.complete_bipartite_graph(3,3));materialize(G,set(range(3))|set(range(6,9)))
    G,L,Q=gadget(range(3),[(0,1,2)]);materialize(G,L)
    print('GADGET PASS',count,yes,no,'largest',largest,flush=True)
if __name__=='__main__':tests()
