#!/usr/bin/env python3
"""Exact direct mapping-torus certificate; analytic proof covers all parameters."""
from collections import defaultdict
from itertools import combinations

def check(n,m):
    assert m>=2 and n>=max(5,m+2)
    L=n*m
    B=lambda i:i%n
    A=lambda i:n+i%L
    C=lambda r,i:n+L+r*n+i%n
    F=[]
    for i in range(L):
        F.extend([(B(i),B(i+1),A(i)),(A(i),B(i+1),A(i+1))])
    for j in range(n):
        for t in range(m):
            i=m*j+t
            F.append((A(i),A(i+1),C(0,j)))
        F.append((A(m*(j+1)),C(0,j+1),C(0,j)))
    for r in range(3):
        D=lambda i:C(r,i)
        E=(lambda i:C(r+1,i)) if r+1<3 else B
        for i in range(n):
            F.extend([(D(i),D(i+1),E(i)),(E(i),D(i+1),E(i+1))])
    N=n*(m+4)
    edges={tuple(sorted(e)) for f in F for e in combinations(f,2)}
    adj=[set() for _ in range(N)]
    for a,b in edges:
        assert 0<=a<b<N
        adj[a].add(b);adj[b].add(a)
    for a,b in combinations(range(N),2):
        if b not in adj[a]:
            assert all(y in adj[x] for x,y in combinations(adj[a]&adj[b],2)),(a,b)
    tri={tuple(sorted((a,b,c))) for a,b in edges for c in adj[a]&adj[b]}
    assert tri=={tuple(sorted(f)) for f in F}
    assert len(tri)==len(F)
    assert all(not adj[a]&adj[b]&adj[c] for a,b,c in tri)
    target={tuple(sorted((B(i),B(i+1)))):(m-1)*(1 if B(i)<B(i+1) else -1) for i in range(n)}
    inc=defaultdict(list)
    for j,f in enumerate(F):
        for a,b in zip(f,f[1:]+f[:1]):
            inc[tuple(sorted((a,b)))].append((j,1 if a<b else -1))
    assert set(inc)==edges
    G=[set() for f in F]
    for e,cs in inc.items():
        if e in target:
            assert len(cs)==m+1 and sum(s for _,s in cs)==target[e],(e,cs,target[e])
        else:
            assert len(cs)==2 and cs[0][1]+cs[1][1]==0,(e,cs)
            a,b=[j for j,s in cs];G[a].add(b);G[b].add(a)
    seen={0};todo=[0]
    while todo:
        v=todo.pop()
        for w in G[v]-seen:seen.add(w);todo.append(w)
    assert len(seen)==len(F)
    assert (len(edges),len(F))==(n*(4*m+11),n*(3*m+7))
    return N,len(edges),len(F)

if __name__=='__main__':
    print('30-vertex witness:',check(5,2))
    count=0
    for m in range(2,13):
        for n in range(max(5,m+2),max(5,m+2)+5):
            check(n,m);count+=1
    print('PASS:',count,'exact graph and signed incidence checks')
