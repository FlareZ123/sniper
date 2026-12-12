#!/usr/bin/env python3
"""Necessary one-target projected losing-core constraints, with multiplicities."""
import argparse
import itertools as it
from aligned_core_sat import CNF

def construct(t,a,b,full=False,extra=True):
    F=CNF();P=list(range(t));U=list(range(t,t+a));V=list(range(t+a,t+a+b))
    E={}
    for r in P:
        for w in U+V:E[r,w]=E[w,r]=F.new()
    for w in U+V:
        row=[E[w,r] for r in P];F.two(row);F.two([-x for x in row])
    for r in P:
        for H in (U,V):
            row=[E[r,w] for w in H];F.two(row);F.two([-x for x in row])
    for u,v in it.product(U,V):
        F.add(*(F.conj(E[u,r],-E[v,r]) for r in P))
        F.add(*(F.conj(-E[u,r],E[v,r]) for r in P))
    X={};Y={};Z={}
    for u,v in it.product(U,V):
        for r in P:
            x=X[u,v,r]=F.new();F.add(-x,-E[u,r]);F.add(-x,-E[v,r])
        F.add(*(X[u,v,r] for r in P))
    for r in P:
        for u in U:
            y=Y[r,u]=F.new();F.add(-y,-E[r,u])
        for v in V:
            z=Z[r,v]=F.new();F.add(-z,-E[r,v])
        F.two([Y[r,u] for u in U]);F.two([Z[r,v] for v in V])
    if full:
        for u in U:F.add(*(Y[r,u] for r in P))
        for v in V:F.add(*(Z[r,v] for r in P))
        for r in P:F.add(*(X[u,v,r] for u,v in it.product(U,V)))
    # Reach from a B or C robber to target A after the cops arrive at u,v.
    R={}
    for w,u,v in it.product(U+V,U,V):
        R[w,u,v]=F.disj(*(F.conj(E[w,r],X[u,v,r]) for r in P))
    for w in U:
        for x in P:
            y=Y[x,w]
            for u,v in it.product(U,V):F.add(-y,-E[x,u],R[w,u,v])
            for v in V:F.add(-y,-E[x,v],*(R[w,u,v] for u in U))
    for w in V:
        for x in P:
            z=Z[x,w]
            for u,v in it.product(U,V):F.add(-z,-E[x,v],R[w,u,v])
            for u in U:F.add(-z,-E[x,u],*(R[w,u,v] for v in V))
    # Reach from target robber r into B/C losing projections with A cop x.
    for r,x in it.product(P,P):
        qU=F.disj(*(F.conj(E[r,u],Y[x,u]) for u in U))
        qV=F.disj(*(F.conj(E[r,v],Z[x,v]) for v in V))
        for u,v in it.product(U,V):
            z=X[u,v,r]
            F.add(-z,-E[x,u],qU);F.add(-z,-E[x,u],qV)
            F.add(-z,-E[x,v],qU);F.add(-z,-E[x,v],qV)
    if extra:
        # If Y[x,w], each same-source arrival u containing x must leave
        # at least two points of w's target row, since the opposite guard
        # can cover any singleton. Also at least two Y witnesses per x.
        for H,Dom in [(U,Y),(V,Z)]:
            for w,u in it.product(H,H):
                diff=[F.conj(E[w,r],-E[u,r]) for r in P]
                ok=F.new()
                for i in range(len(P)):F.add(-ok,*(diff[:i]+diff[i+1:]))
                for x in P:F.add(-Dom[x,w],-E[x,u],ok)
    # Global lex minimization of A-B, then relabel C independently.
    for x,y in zip(P,P[1:]):F.lex([E[x,w] for w in U],[E[y,w] for w in U])
    for u,w in zip(U,U[1:]):F.lex([E[r,u] for r in P],[E[r,w] for r in P])
    for v,w in zip(V,V[1:]):F.lex([E[r,v] for r in P],[E[r,w] for r in P])
    return F,E,X,Y,Z
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('sizes',type=int,nargs=3);p.add_argument('output');p.add_argument('--full',action='store_true');p.add_argument('--no-extra',action='store_true');a=p.parse_args();f,*_=construct(*a.sizes,a.full,not a.no_extra);f.save(a.output);print(a.sizes,'vars',f.n,'clauses',len(f.clauses))
