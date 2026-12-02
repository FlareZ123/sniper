#!/usr/bin/env python3
"""Exact finite certificate for an 11-vertex graph of sum index 4, exclusive index 6."""
from itertools import product
from math import gcd
from functools import reduce
U0=(2,3,4,5,6); V0=(1,2,3,4,5,6)
E=frozenset({(0,0),(0,1),(1,0),(1,1),(2,0),(2,1),(2,2),(2,3),
             (3,2),(3,3),(4,2),(4,3),(4,4),(4,5)})
N=len(U0)+len(V0)
def canonical(values):
    p=sorted(set(values))
    if len(p)!=5:return None
    p=[v-p[0] for v in p]
    g=reduce(gcd,p)
    p=tuple(v//g for v in p)
    return min(p,tuple(p[-1]-v for v in reversed(p)))
def candidates():
    p=set(); k=N//2
    for a in range(1,k+1):
        for b in range(-3*k,3*k+1):
            if gcd(a,b)!=1:continue
            for vals in ((0,a,2*a,3*a,b),(0,a,2*a,b,b+a)):
                c=canonical(vals)
                if c is not None:p.add(c)
    B=10*N+1
    p.add(canonical((0,1,2,3,B)))
    p.add(canonical((0,1,2,B,B+1)))
    return sorted(p)
V=[(0,i) for i in range(len(U0))]+[(1,j) for j in range(len(V0))]
def edge(u,v):
    if u[0]==v[0]:return False
    if u[0]:u,v=v,u
    return (u[1],v[1]) in E
order=[max(V,key=lambda v:sum(edge(v,w) for w in V))]
while len(order)<len(V):
    v=max((v for v in V if v not in order),key=lambda v:(sum(edge(v,w) for w in order),sum(edge(v,w) for w in V),v))
    assert any(edge(v,w) for w in order)
    order.append(v)
def feasible(p):
    A=set(p);x={order[0]:0};nodes=0
    def dfs(k):
        nonlocal nodes
        nodes+=1
        if k==len(order):return True
        v=order[k];u=next(w for w in order[:k] if edge(v,w));sgn=1 if v[0]==0 else -1
        for c in p:
            z=x[u]+sgn*c
            if any((z==x[w] if w[0]==v[0] else (((z-x[w])*sgn in A)!=edge(v,w))) for w in order[:k]):continue
            x[v]=z
            if dfs(k+1):return True
            del x[v]
        return False
    return dfs(1),nodes
def main():
    assert N==11 and len(E)==14
    assert {U0[i]-V0[j] for i,j in E}=={0,1,2,3}
    assert max(sum(edge(v,w) for w in V) for v in V)==4
    assert all((i,j) in E for i in (0,1,2) for j in (0,1))
    P=candidates();states=0;good=[]
    for p in P:
        yes,nodes=feasible(p);states+=nodes
        if yes:good.append(p)
    assert not good and len(P)==123 and states==14222
    A={0,1,2,4,6,7};U=(2,4,0,-5,-6);W=(0,-2,-6,-7,-8,-10)
    assert len(set(U))==len(U) and len(set(W))==len(W)
    assert {(i,j) for i,j in product(range(len(U)),range(len(W))) if U[i]-W[j] in A}==E
    assert {U[i]-W[j] for i,j in E}==A
    print('11 vertices, 14 edges; candidate palettes:',len(P),'DFS states:',states,'feasible:',len(good))
    print('explicit six-palette cross-pairs:',len(U)*len(W),'PASS')
if __name__=='__main__':main()
