#!/usr/bin/env python3
"""Exact replay of the 16-vertex lower example, and upper construction."""
from itertools import product

def add(a,b): return tuple(x+y for x,y in zip(a,b))
def sub(a,b): return tuple(x-y for x,y in zip(a,b))

def graph(n, m, mask):
    edges={(i,n+i) for i in range(n)} | {(i,n+i+1) for i in range(n-1)}
    edges |= {(i,n+i+m) for i,b in enumerate(mask) if b}
    return edges

def solve(n,edges,P):
    P=set(P); d=len(next(iter(P))); zero=(0,)*d
    adj=[set() for _ in range(2*n)]
    for i,j in edges: adj[i].add(j);adj[j].add(i)
    root=max(range(2*n),key=lambda i:len(adj[i])); A={root:zero};nodes=0
    def admissible(i,x):
        for j,y in A.items():
            if (i<n)==(j<n):
                if x==y:return False
            else:
                z=sub(y,x) if i<n else sub(x,y)
                if (z in P)!=(j in adj[i]):return False
        return True
    def dfs():
        nonlocal nodes
        nodes+=1
        if len(A)==2*n:return dict(A)
        cand=[]
        for i in range(2*n):
            if i in A:continue
            j=next((j for j in sorted(adj[i]) if j in A),None)
            if j is None:continue
            V=[sub(A[j],p) if i<n else add(A[j],p) for p in sorted(P)]
            V=[x for x in V if admissible(i,x)]
            if not V:return None
            cand.append((len(V),-len(adj[i]),i,V))
        assert cand
        _,_,i,V=min(cand)
        for x in V:
            A[i]=x
            ans=dfs()
            if ans is not None:return ans
            del A[i]
        return None
    ans=dfs()
    return ans,nodes

def construct(n,m,mask):
    assert n>=m+1 and len(mask)==n-m
    # r_i=(1,0) or (0,1); target odd first-coordinate window sum.
    a,b=(1,0),(0,1);r=[b]*n
    for i,status in enumerate(mask):
        r[i+m-1]=a if (sum(x[0] for x in r[i+1:i+m-1])%2)!=status else b
    V=[(0,0)]
    for i in range(1,n):V.append(sub(V[-1],r[i]))
    U=[add(V[0],r[0])]+V[:-1]
    P={a,b,(0,0)}|{(-k,-(m-1-k)) for k in range(1,m,2)}
    assert len(set(U))==len(set(V))==n
    assert {(i,n+j) for i in range(n) for j in range(n) if sub(U[j],V[i]) in P}==graph(n,m,mask)
    return P

if __name__=='__main__':
    edges=graph(8,3,(1,1,0,1,1))
    for P in [((0,0),(1,0),(0,1)),((0,),(1,),(2,)),((0,),(1,),(3,))]:
        ans,nodes=solve(8,edges,P); assert ans is None;print(P,'UNSAT',nodes,'nodes')
    total=0
    for m in range(3,8):
        for n in range(m+1,12):
            for mask in product((0,1),repeat=n-m):
                P=construct(n,m,mask);assert len(P)==3+m//2;total+=1
    print('Upper construction verified on',total,'patterns')
