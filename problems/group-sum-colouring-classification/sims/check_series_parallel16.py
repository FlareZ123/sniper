#!/usr/bin/env python3
"""Exact raw-signature enumeration and independent literal graph witnesses.
No external libraries. Lean formalizes the recurrence and its completeness.
"""
from itertools import product

EDGE=(0,1,1)

def ser(m,s,x,y):
    c,a,b=x; d,e,f=y; t=m-1
    return (c*d+t*a*e+s*m*b*f,
            c*e+a*d+(t-1)*a*e+s*m*b*f,
            (c+t*a)*f+s*b*(d+t*e))

def par(x,y):
    return tuple(a*b for a,b in zip(x,y))

def layers(m,K):
    # No projective normalization, sign quotient, graph-isomorphism pruning,
    # or unverified pruning. Exact integer triples are deduplicated only.
    B=[set()]; N=[set()]; A=[{EDGE}]; X=[{EDGE}]
    for k in range(1,K+1):
        b={ser(m,s,x,y) for i in range(k) for x in X[i]
           for y in X[k-1-i] for s in (1,-1)}
        n=b|{par(x,y) for i in range(1,k) for x in B[i] for y in N[k-i]}
        a={par(EDGE,x) for x in n}
        B.append(b);N.append(n);A.append(a);X.append(n|a)
    return B,N,A

def signed_subsets(n,edges,marks,h):
    """Inclusion-exclusion over equal-colour edge events; exact signed sum."""
    ans=0
    for mask in range(1<<len(edges)):
        p=list(range(n)); odd=[int(i in marks) for i in range(n)]; count=n
        def find(i):
            while p[i]!=i:i=p[i]
            return i
        for k,(u,v) in enumerate(edges):
            if mask>>k&1:
                u=find(u);v=find(v)
                if u!=v:
                    p[u]=v;odd[v]^=odd[u];count-=1
        if not any(p[i]==i and odd[i] for i in range(n)):
            ans+=(-1 if mask.bit_count()%2 else 1)*h**count
    return ans

def is_two_tree(n,edges):
    g=[set() for _ in range(n)]
    for u,v in edges:g[u].add(v);g[v].add(u)
    live=set(range(n)); order=[]
    while len(live)>2:
        v=next((v for v in sorted(live) if len(g[v])==2 and
                all(b in g[a] for a,b in [tuple(g[v])])),None)
        if v is None:return None
        for u in g[v]:g[u].remove(v)
        live.remove(v);order.append(v)
    return order if len(g[next(iter(live))])==1 else None

W6=[(0,1),(0,2),(0,4),(1,2),(1,3),(1,4),(1,6),(2,3),(4,5),(5,6)]
W8=[(0,1),(0,2),(0,3),(0,5),(0,6),(1,2),(1,5),(1,7),(1,8),(2,4),(3,4),(5,6),(5,7),(7,8)]

for m,K,n,edges,unmarked,completion in [
    (3,4,7,W6,1,(4,6)),(4,6,9,W8,0,(0,4))]:
    B,N,A=layers(m,K)
    counts=[(len(B[k]),len(N[k]),len(A[k])) for k in range(K+1)]
    assert all(c+(m-1)*a not in (m*b,-m*b) for layer in A for c,a,b in layer)
    marks=set(range(n))-{unmarked}
    for p in (2,3,4,5,6,7,8):
        expect=(-16*p*(p-3)*(p-1)**2 if m==3 else
                16*p*(p-4)*(p-1)**2*(2*p-3))
        assert signed_subsets(n,edges,marks,2*p)==expect
    assert signed_subsets(n,edges,marks,2*m)==0
    assert signed_subsets(n+1,edges+[(unmarked,n)],set(range(n+1)),2*m)==0
    order=is_two_tree(n,edges+[completion]);assert order is not None
    # Graphs are nonbipartite: 0,1,2 form a triangle.
    assert all(e in edges for e in [(0,1),(0,2),(1,2)])
    print('m',m,'raw layers',counts,'completion elimination',order,'PASS')
print('PASS: exact lower bounds, fourteen literal polynomial values and both all-marked leaf extensions')
