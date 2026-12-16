#!/usr/bin/env python3
"""Literal diagnostic for RBDS -> total forcing seed-size kernel reduction.
Enumerate all small bipartite RBDS inputs for explicit yes witnesses;
check local lower-bound gadgets with exterior vertices made blue or white.
The unbounded lower proof is combinatorial, not an exhaustive search.
"""
from itertools import product, combinations

def force(adj, seeds, rule):
    n=len(adj); blue=set(seeds)
    while True:
        changed=False
        for v in range(n):
            white=adj[v]-blue
            if v not in blue and 'D' in rule and not white:
                blue.add(v); changed=True;continue
            if ((v in blue and 'Z' in rule) or (v not in blue and 'T' in rule)) and len(white)==1:
                blue.update(white);changed=True
        if not changed: return blue

def total(adj,S):return all(adj[v]&S for v in S)

def make(n, rows, d, rule, copies=None):
    A=[set() for _ in range(n)]
    def vertex():
        A.append(set());return len(A)-1
    def edge(u,v):A[u].add(v);A[v].add(u)
    def fresh_edge(v):u=vertex();edge(u,v);return u
    spacers=[vertex() for _ in range(n+1)]
    leaves=[]
    for i,r in enumerate(range(n)):
        edge(r,spacers[i]);edge(r,spacers[i+1])
    if rule=='ZD': leaves=[fresh_edge(s) for s in spacers]
    blocks=[]
    for b,N in enumerate(rows):
        for j in range(d+1 if copies is None else copies):
            x,y,a,c,p,q,s=[vertex() for _ in range(7)]
            for v in N:
                edge(v,x);edge(v,y)
            for v in [x,y,c]:edge(v,a)
            for u,v in [(c,p),(p,q),(q,s),(s,c)]:edge(u,v)
            B=[x,y]
            if rule=='ZD':
                u,v=vertex(),vertex()
                for z in [x,y]:edge(z,u);edge(z,v)
                B += [u,v]
            blocks.append((b,B,a,[c,p,q,s]))
    return A,spacers,leaves,blocks

def test_witnesses():
    ct=0
    for n in range(1,5):
        for m in range(1,4):
            for masks in product(range(1,1<<n),repeat=m):
                N=[{i for i in range(n) if v>>i&1} for v in masks]
                for d in range(1,min(n,m)+1):
                    D=next((set(S) for k in range(1,d+1) for S in combinations(range(n),k) if all(set(S)&R for R in N)),None)
                    if D is None:continue
                    for rule in ('Z','ZD','ZT'):
                        A,P,L,blocks=make(n,N,d,rule)
                        S=set(D)|{P[min(D)]}
                        for b,B,a,C in blocks:S.update([B[0],C[1],C[2]])
                        assert len(S)<=3*(d+1)*m+d+1
                        assert total(A,S),(n,m,masks,d,rule,S)
                        assert len(force(A,S,rule))==len(A),(n,m,masks,d,rule)
                        ct+=1
    return ct

def test_single_block():
    ct=0
    for rule in ('Z','ZD','ZT'):
        A,P,L,blocks=make(1,[{0}],1,rule,copies=1)
        _,B,a,C=blocks[0];B=set(B);C=set(C);Q=set(P+L)
        for mask in range(1<<len(A)):
            S={v for v in range(len(A)) if mask>>v&1}
            if not total(A,S) or len(force(A,S,rule))!=len(A):continue
            assert S&B and len(S&C)>=2 and S&Q
            if 0 not in S:assert len(S&B)+int(a in S)>=2
            ct+=1
    return ct

if __name__=='__main__':
    print('yes witnesses:',test_witnesses())
    print('successful total seed sets in exhaustive single-block diagnostic:',test_single_block())
