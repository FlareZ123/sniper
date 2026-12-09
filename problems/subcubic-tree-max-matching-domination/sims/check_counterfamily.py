#!/usr/bin/env python3
"""Check finite module certificates and assembled tree/matching validity."""
from itertools import combinations

def check_module(n, tree, matching, ports, protected, optimum, witness):
    E={tuple(sorted(e)) for e in tree}
    P={tuple(sorted(e)) for e in matching}
    assert not E & P
    assert len({v for e in matching for v in e})==2*len(matching)
    N=[{v} for v in range(n)]
    for u,v in E|P:
        N[u].add(v); N[v].add(u)
    assert set(protected).isdisjoint(ports)
    assert all(not set(protected)<=set().union(*(N[v] for v in S))
               for S in combinations(range(n),optimum-1))
    assert set(range(n))<=set().union(*(N[v] for v in witness))
    assert len(witness)==optimum
    return N

A=[(0,1),(1,2),(1,3),(0,4)]
AP=[(0,2),(3,4)]
B=[(1,0),(1,2),(1,4),(0,5),(0,7),(2,3),(5,6)]
BP=[(0,2),(1,5),(3,6),(4,7)]
check_module(5,A,AP,{0,1},{2,3,4},2,(0,1))
check_module(8,B,BP,{3,5},{0,1,2,4,6,7},3,(0,1,3))

for m in (2,4,6,20,100):
    n=13*m+10
    tree=[]; matching=[]
    for i in range(m):
        tree += [(8*i+u,8*i+v) for u,v in B]
        matching += [(8*i+u,8*i+v) for u,v in BP]
    for j in range(m+2):
        o=8*m+5*j
        tree += [(o+u,o+v) for u,v in A]
        matching += [(o+u,o+v) for u,v in AP]
    # Path uses 3 as left/right port; endpoint has one spare 3 port.
    tree += [(8*i+3,8*(i+1)+3) for i in range(m-1)]
    j=0
    for i in range(m):
        for port in ([3,5] if i in (0,m-1) else [5]):
            tree.append((8*i+port,8*m+5*j)); j+=1
    assert j==m+2
    matching += [(8*m+5*j+1,8*m+5*(j+1)+1) for j in range(0,m+2,2)]
    assert len(tree)==n-1 and len(matching)==n//2
    assert len({v for e in matching for v in e})==n
    assert not ({tuple(sorted(e)) for e in tree}&{tuple(sorted(e)) for e in matching})
    N=[set() for _ in range(n)]
    for u,v in tree:
        N[u].add(v); N[v].add(u)
    assert max(map(len,N))<=3
    seen={0}; stack=[0]
    while stack:
        u=stack.pop()
        for v in N[u]-seen: seen.add(v); stack.append(v)
    assert len(seen)==n
    assert 8*(5*m+4)-3*n==m+2
print("PASS: module exact protected bounds, assembly at 5 even parameters")
