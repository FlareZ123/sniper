#!/usr/bin/env python3
"""Exact diagnostics for subdivision-girth detector theorem.
Run from sims/ alongside hamiltonian_girth_agent72.py. No dependencies.
The large-order theorem and p-adic splice argument are analytic.
"""
from collections import Counter
from itertools import product
from random import Random
from hamiltonian_girth_agent72 import Graph, distance_ball, shortest_bad_edge


def connected(n, edges):
    if n == 1:
        return True
    adj = [[] for _ in range(n)]
    for a,b in edges:
        adj[a].append(b); adj[b].append(a)
    reached = {0}; todo = [0]
    for u in todo:
        for v in adj[u]:
            if v not in reached:
                reached.add(v); todo.append(v)
    return len(reached)==n


def weight(n, edges):
    """Literal integer W_M(-2), retaining distinct parallel edge identities."""
    ans = 0
    m = len(edges)
    powers = [(-2)**i for i in range(m+1)]
    for bits in range(1<<m):
        if bits.bit_count() < n-1:
            continue
        parent = list(range(n)); c = n
        def find(a):
            while parent[a]!=a:
                parent[a]=parent[parent[a]]; a=parent[a]
            return a
        for i,(u,v) in enumerate(edges):
            if (bits>>i)&1:
                a,b=find(u),find(v)
                if a!=b:
                    parent[a]=b; c-=1
        if c==1:
            ans += powers[m-bits.bit_count()]
    return ans


def splice(n, E, i, m, F, j):
    a,b=E[i]; c,d=F[j]
    out=E[:i]+E[i+1:]+[(u+n,v+n) for u,v in F[:j]+F[j+1:]]
    out += [(a,c+n),(b,d+n)]
    return n+m,out,len(out)-1


def test_splices():
    blocks=[(2,[(0,1),(0,1)]), (3,[(0,1),(1,2),(2,0)]),
            (4,[(0,1),(1,2),(2,3),(3,0)]),
            (4,[(a,b) for a in range(4) for b in range(a+1,4)]),
            (5,[(a,b) for a in range(2) for b in range(2,5)])]
    cases=0
    for n,E in blocks:
        c=weight(n,E)
        for m,F in blocks:
            d=weight(m,F)
            for i in range(len(E)):
                a=weight(n,E[:i]+E[i+1:])
                for j in range(len(F)):
                    b=weight(m,F[:j]+F[j+1:])
                    N,G,k=splice(n,E,i,m,F,j)
                    C,A=weight(N,G),weight(N,G[:k]+G[k+1:])
                    assert C==c*b+a*d-a*b and A==a*b
                    assert abs(C)==abs(c*b)+abs(a*d)+abs(a*b)
                    cases+=1
    return cases


def base_cover(p,r,dipole):
    """Elementary abelian voltage lift, diagnostic for invariant-subset lemma."""
    Q=list(product(range(p),repeat=r)); idx={q:i for i,q in enumerate(Q)}
    types=[]
    if dipole:
        types.append([(i,i+len(Q)) for i in range(len(Q))])
    for j in range(r):
        edges=[]
        for i,q in enumerate(Q):
            v=list(q); v[j]=(v[j]+1)%p
            edges.append((i,idx[tuple(v)]+(len(Q) if dipole else 0)))
        types.append(edges)
    return len(Q)*(2 if dipole else 1),types


def test_covers():
    cnt=0; brute=0
    for p,r in [(2,2),(2,3),(3,2),(3,3),(5,2)]:
        for dipole in [False,True]:
            n,types=base_cover(p,r,dipole)
            for bits in range(1<<len(types)):
                edges=[e for i,T in enumerate(types) if (bits>>i)&1 for e in T]
                assert connected(n,edges)==(bits==(1<<len(types))-1)
                cnt+=1
            E=[e for T in types for e in T]
            if len(E)<=18:
                assert weight(n,E)%p==1
                brute+=1
    return cnt,brute


def mul(A,B,mod=None):
    a,b,c,d=A; e,f,g,h=B
    C=(a*e+b*g,a*f+b*h,c*e+d*g,c*f+d*h)
    return tuple(x%mod for x in C) if mod else C


def inv(A):
    a,b,c,d=A; assert a*d-b*c==1
    return d,-b,-c,a


def test_words():
    I=(1,0,0,1); count=0
    for p in (2,3,5,11):
        for r in (2,3,4):
            L=5; C=(1+(r-1)*p)**2*(1+p); q=p*p
            while q<=C**L+1: q*=p
            gens=[]
            for i in range(r):
                A=(1,i*p,0,1); B=(1,0,p,1)
                G=mul(mul(A,B),inv(A)); gens.extend([G,inv(G)])
            def visit(W,last,depth):
                nonlocal count
                if depth:
                    assert W!=I and tuple(x%q for x in W)!=I
                    count+=1
                if depth==L:return
                for i,G in enumerate(gens):
                    if last is not None and i==(last^1):continue
                    visit(mul(W,G),i,depth+1)
            visit(I,None,0)
    return count


def construct(D,j,L,seed):
    R=D-2; x=(2*j+R-1)//R
    B=2*sum((D-1)**i for i in range(L-1))
    assert x>=L>=3 and j>R*B
    edges=[(i,(i+1)%x,'P') for i in range(x)]
    a,b=divmod(2*j,x); stubs=[]
    for u in range(x):
        stubs.extend([u]*(a+(u<b)))
    assert len(stubs)==2*j and a+(b>0)<=min(R,j)
    edges.extend((stubs[i],stubs[i+j],'R') for i in range(j))
    G=Graph(x,edges); rng=Random(seed); count=0; last=0
    while True:
        adj=G.adjacency(); s,e=shortest_bad_edge(G,adj,L-1,kinds='R')
        if e is None:break
        assert s>=last; last=s
        a,b,_=G.edges[e]; near=distance_ball(adj,[a,b],L-2)
        assert len(near)<=B
        candidates=[i for i,(c,d,k) in enumerate(G.edges) if k=='R' and c not in near and d not in near]
        assert candidates
        f=rng.choice(candidates); c,d,_=G.edges[f]
        G.edges[e]=(a,c,'R'); G.edges[f]=(b,d,'R'); count+=1
    adj=G.adjacency()
    assert G.edges[:x]==[(i,(i+1)%x,'P') for i in range(x)]
    assert len(G.edges)==x+j and all(2<=len(row)<=D for row in adj)
    assert len({tuple(sorted((a,b))) for a,b,k in G.edges})==len(G.edges)
    assert shortest_bad_edge(G,adj,L-1,kinds='PR')==(None,None)
    return count


def test_switches():
    cases=0; switches=0
    for D,L in [(3,3),(3,4),(3,5),(3,6),(4,3),(4,4),(5,3),(5,4),(6,3),(7,3)]:
        R=D-2; B=2*sum((D-1)**i for i in range(L-1))
        for j in range(R*B+1,R*B+1+min(R,3)):
            switches+=construct(D,j,L,2026+j); cases+=1
    return cases,switches


if __name__=='__main__':
    print('weighted splice exact cases:',test_splices())
    print('invariant subsets / literal W cases:',test_covers())
    print('nonempty free matrix words:',test_words())
    print('high-girth graphs / switches:',test_switches())
    print('PASS')
