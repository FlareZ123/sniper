#!/usr/bin/env python3
"""Integer-only check of the labelled degree-realization obstruction.
This is not a magma counterexample: the degree target cannot be realized.
"""
from itertools import combinations, product

G = (
    (1, 1, 4, 0, 1, 5, 1, 1, 5),
    (1, 1, 0, 1, 9, 1, 2, 3, 1),
    (1, 4, 1, 6, 1, 0, 5, 1, 0),
    (0, 10, 1, 3, 1, 1, 1, 4, 2),
    (3, 5, 5, 0, 6, 0, 1, 1, 2),
    (1, 1, 1, 10, 0, 5, 1, 3, 1),
    (1, 5, 1, 1, 2, 9, 3, 0, 1),
    (1, 0, 9, 6, 2, 1, 0, 1, 3),
    (3, 1, 1, 1, 0, 1, 5, 5, 6),
    (6, 0, 2, 3, 4, 3, 4, 1, 0),
    (1, 2, 3, 1, 3, 3, 0, 9, 1),
    (0, 2, 6, 1, 1, 2, 9, 1, 1),
    (1, 3, 0, 4, 4, 2, 1, 0, 8),
    (0, 0, 0, 0, 1, 0, 1, 11, 0),
    (11, 0, 0, 0, 0, 0, 0, 1, 1),
    (0, 0, 11, 0, 0, 1, 1, 0, 0),
    (0, 0, 0, 1, 0, 11, 0, 1, 0),
    (1, 0, 0, 11, 1, 0, 0, 0, 0),
    (1, 11, 0, 0, 0, 0, 1, 0, 0),
    (0, 0, 0, 0, 1, 1, 0, 0, 11),
    (0, 0, 0, 1, 0, 0, 11, 0, 1),
    (0, 1, 1, 0, 11, 0, 0, 0, 0),
    (0, 2, 2, 2, 0, 0, 0, 2, 2),
)
W = (
    (1, 0, 1, 0, 1, 1, 1, 1, 2),
    (1, 1, 0, 0, 2, 1, 1, 1, 1),
    (1, 1, 1, 2, 0, 0, 1, 0, 0),
    (0, 2, 0, 1, 1, 1, 0, 1, 0),
    (1, 2, 2, 0, 2, 0, 0, 1, 1),
    (1, 0, 0, 2, 0, 1, 1, 1, 1),
    (1, 2, 1, 0, 1, 2, 1, 0, 1),
    (1, 0, 2, 1, 1, 1, 0, 1, 1),
    (1, 1, 1, 0, 0, 1, 1, 1, 1),
    (2, 0, 1, 1, 1, 1, 2, 1, 0),
    (1, 1, 1, 0, 1, 1, 0, 2, 1),
    (0, 1, 1, 1, 1, 1, 2, 1, 1),
    (1, 1, 0, 2, 1, 1, 1, 0, 2),
    (0, 0, 0, 0, 1, 0, 1, 2, 0),
    (2, 0, 0, 0, 0, 0, 0, 1, 1),
    (0, 0, 2, 0, 0, 1, 1, 0, 0),
    (0, 0, 0, 1, 0, 2, 0, 1, 0),
    (1, 0, 0, 2, 0, 0, 0, 0, 0),
    (1, 2, 0, 0, 0, 0, 1, 0, 0),
    (0, 0, 0, 0, 1, 1, 0, 0, 2),
    (0, 0, 0, 1, 0, 0, 2, 0, 1),
    (0, 1, 1, 0, 2, 0, 0, 0, 0),
    (0, 1, 1, 1, 0, 0, 0, 1, 1),
)
n,m,p,a,k,R=23,10,9,13,3,11
C=(tuple(range(k,a)),tuple(range(k)),tuple(range(a,n-1)),(n-1,))
M=((1,1,1,1),(1,0,1,0),(1,1,0,0),(1,0,0,0))
type_of={i:t for t,c in enumerate(C) for i in c}
F=[tuple(j for j in range(n) if M[type_of[i]][type_of[j]]) for i in range(n)]
E=[(i,j)for i in range(n)for j in F[i]if i<=j]
assert len(G)==len(W)==n and all(len(r)==p for r in G+W)
assert all(sum(g)==len(F[i]) and min(g)>=0 for i,g in enumerate(G))
H=[]
for i,g in enumerate(G):
    z=list(g)+( [k+1] if i<k or i==n-1 else [0] )
    if i>=a:z[0]+=p if i==n-1 else m
    H.append(z)
assert all(sum(z)==n for z in H)
assert all(sum(min(x,y)for x,y in zip(H[i],H[j]))<=R for i,j in combinations(range(n),2))
# Individual row Hall for every subset of labels.
for i in range(n):
    for mask in range(1,1<<p):
        L=[l for l in range(p)if mask>>l&1]
        demand=sum(G[i][l]for l in L)
        available=sum(any(G[j][l]>0 for l in L)for j in F[i])
        assert demand<=available,(i,L,demand,available)
# All single-label type-prefix degree cuts (not merely rowwise Hall).
for l in range(p):
    D=[sorted((G[i][l]for i in c),reverse=True)for c in C]
    for s in product(*(range(len(d)+1)for d in D)):
        q=[sum(M[t][v]*s[v]for v in range(4))for t in range(4)]
        lhs=sum(sum(d[:z])for d,z in zip(D,s))
        rhs=sum(z*c+sum(min(x,c)for x in d[z:])for d,z,c in zip(D,s,q))
        assert lhs<=rhs,(l,s,lhs,rhs)
# Universal support-function bound is violated exactly.
value=sum(G[i][l]*W[i][l]for i in range(n)for l in range(p))
cap=sum(max(W[i][l]+(W[j][l]if i!=j else 0)for l in range(p))for i,j in E)
assert (value,cap)==(617,611) and value>cap
print('PASS: overlaps, all individual-row Hall cuts and all singleton type-prefix cuts; exact degree separation 617 > 611')
