#!/usr/bin/env python3
"""Construct the recursive counterexample families and verify witnesses."""
from dataclasses import dataclass
from collections import deque
@dataclass
class G:
    n: int
    edges: list
    centers: set
    matching: list
    ports: tuple
    deleted: tuple  # matching witnesses after deleting respective ports
B=[(1,3),(0,7),(7,5),(2,4),(8,5),(1,6),(6,2),(8,0)]+[(v,9+v//3) for v in range(9)]
M=[(3,1),(2,4),(0,7),(5,8),(6,11)]
D3=[(0,7),(2,4),(8,5),(1,6)]
D4=[(1,3),(0,7),(8,5),(6,2)]
base=G(12,B,{9,10,11},M,(3,4),(D3,D4))
def shift(es,n): return [(a+n,b+n) for a,b in es]
def construct(g, m):
    assert m in (3,4)
    n=m*g.n; c,x,y,z=range(n,n+4)
    E=[]; S={c}; W=[(c,z)]
    for i in range(m):
        a=i*g.n
        E+=shift(g.edges,a)+[(a+g.ports[0],x if i<2 else y)]
        W+=shift(g.matching,a); S.update(a+v for v in g.centers)
    E += [(c,x),(c,y),(c,z)]
    if m==3:E.append((y,z))
    ports=(g.ports[1],g.n+g.ports[1])
    D=[]
    for i in range(2):
        a=i*g.n
        D.append([(c,z)]+sum([shift(g.deleted[1] if j==i else g.matching,j*g.n) for j in range(m)],[]))
    return G(n+4,E,S,W,ports,tuple(D))
def check(g, mindeg):
    n=g.n; A=[set() for _ in range(n)]
    E={tuple(sorted(e)) for e in g.edges}
    assert len(E)==len(g.edges)
    for u,v in E:
        assert 0<=u<v<n;A[u].add(v);A[v].add(u)
    assert max(map(len,A))==3 and min(map(len,A))>=mindeg
    assert all(len(A[p])==2 for p in g.ports)
    q=deque([0]);seen={0}
    while q:
        for v in A[q.popleft()]-seen: seen.add(v);q.append(v)
    assert len(seen)==n
    assert n==4*len(g.centers)
    assert all(not A[v]&g.centers for v in g.centers)
    assert all(sum(v==s or v in A[s] for s in g.centers)==1 for v in range(n))
    def matching(M, removed=None):
        V={v for e in M for v in e}
        assert len(V)==2*len(M)
        assert set(tuple(sorted(e)) for e in M)<=E
        assert removed not in V
        assert all(u==removed or v==removed or u in V or v in V for u,v in E)
        assert all(p==removed or p in V for p in g.ports)
    matching(g.matching)
    for p,D in zip(g.ports,g.deleted):
        assert len(D)==len(g.matching)-1
        matching(D,p)
for m in (3,4):
    g=base
    for h in range(5):
        check(g,2 if m==3 else 1)
        k=len(g.centers);s=len(g.matching)
        assert k==3*m**h+(m**h-1)//(m-1)
        assert s==5*m**h+(m**h-1)//(m-1)
        print(f"m={m} h={h} n={g.n} i={k} s={s} gap={s-(3*k+1)//2} witness PASS")
        g=construct(g,m)
