#!/usr/bin/env python3
"""Finite constructive grammar for Hajibaba--Jafari Rad's equality trees.
The state is two four-digit signatures and a gap in 0..3, or None.
Every arithmetic operation is bounded. No domination numbers are required.
"""
from collections import deque, Counter
from itertools import product
import argparse

IDENT=((0,2,2,0),(0,3,3,0),0)

def combine_one(A,B,b):
    x,y,z,v=A;X,Y,Z,V=B
    return (min(b,x+X),min(b,x+Y,y+X),min(b,x+Z,y+Y,z+X),min(b,v+V))

def combine(A,B):
    return (combine_one(A[0],B[0],2),combine_one(A[1],B[1],3),min(7,A[2]+B[2]))

def node_one(M,a,b):
    u0,u1,u2,v=M
    w=min(b,a+v)
    alpha=min(u0,w)
    return (min(u2,w)-alpha,w-alpha,b-alpha,min(u1,w)-alpha),alpha

def node(M):
    I,i=node_one(M[0],1,2);D,d=node_one(M[1],2,3)
    g=M[2]+2*i-d
    if g>3:return None
    assert g>=0,(M,I,D,g)
    return I,D,g

def accepting(st):
    if st is None:return False
    I,D,g=st
    return g+2*I[0]==D[0]

def type_of_tree(ch):
    M=IDENT
    for s in ch:
        if s is None:return None
        M=combine(M,s)
    return node(M)

def enumerate_states(verbose=False):
    S=set()
    while True:
        M={IDENT};Q=deque([IDENT]);out=set()
        while Q:
            x=Q.popleft();s=node(x)
            if s is not None:out.add(s)
            for y in S:
                if x[2]+y[2]>6:continue
                z=combine(x,y)
                if z not in M:M.add(z);Q.append(z)
        if verbose:print('closure',len(out),len(M),flush=True)
        if out==S:return S,M
        S=out

def exact_one(G,u,c1,c2,parent):
    # Full untruncated conditional profile DP, distinct implementation.
    table=[exact_one(G,v,c1,c2,u) for v in G[u] if v!=parent]
    result=[]
    for par in range(3):
        row=[]
        for q in range(3):
            v=[0,10**9,10**9]
            for x in table:
                z=[10**9]*3
                for i,j in product(range(3),repeat=2):
                    k=min(2,i+j);z[k]=min(z[k],v[i]+x[q][j])
                v=z
            row.append(min(v[max(0,2-par) if q==0 else 0:])+(0,c1,c2)[q])
        result.append(row)
    return result

def tree_state(G,u,parent=-1):
    return type_of_tree([tree_state(G,v,u) for v in G[u] if v!=parent])

def test_trees(max_order):
    import networkx as nx
    counts=Counter();stats=Counter();root_count=0
    for n in range(1,max_order+1):
        gs=[nx.empty_graph(1)] if n==1 else nx.nonisomorphic_trees(n)
        for g in gs:
            G=[list(g[v]) for v in range(n)]
            I=min(exact_one(G,0,1,2,-1)[0]);D=min(exact_one(G,0,2,3,-1)[0])
            truth=2*I==D
            for u in range(n):
                s=tree_state(G,u);root_count+=1
                assert accepting(s)==truth,(n,G,I,D,s,u)
            counts[n]+=1;stats[n]+=truth
        print(n,counts[n],stats[n],flush=True)
    print('trees',sum(counts.values()),'roots',root_count,'accepted',sum(stats.values()))

def brute(G):
    n=len(G);bestI=2*n;bestD=3*n
    for a in product(range(3),repeat=n):
        if any(a[v]==0 and sum(a[w] for w in G[v])<2 for v in range(n)):continue
        bestI=min(bestI,sum(a));bestD=min(bestD,sum((0,2,3)[x] for x in a))
    return bestI,bestD

def test_brute(max_order):
    import networkx as nx
    ntest=0
    for n in range(1,max_order+1):
        for g in ([nx.empty_graph(1)] if n==1 else nx.nonisomorphic_trees(n)):
            G=[list(g[v]) for v in range(n)]
            I,D=brute(G)
            assert (I,D)==(min(exact_one(G,0,1,2,-1)[0]),min(exact_one(G,0,2,3,-1)[0]))
            assert accepting(tree_state(G,0))==(2*I==D)
            ntest+=1
    print('brute',ntest,'trees')

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--trees',type=int,default=0);p.add_argument('--brute',type=int,default=0);args=p.parse_args()
    S,M=enumerate_states(True);counts=(len(S),len(M),sum(map(accepting,S)))
    print('reachable states, summaries, accepting',counts)
    assert counts==(323,1730,29)
    if args.trees:test_trees(args.trees)
    if args.brute:test_brute(args.brute)
