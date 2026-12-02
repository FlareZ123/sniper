#!/usr/bin/env python3
"""Explicit 2052-vertex, independence-number-six golden-ratio root witness."""
from itertools import combinations, product

N=2052
active=62
adj=[0]*active

def edge(u,v):
    assert u!=v and 0<=u<active and 0<=v<active
    adj[u]|=1<<v
    adj[v]|=1<<u

def join(U,V):
    assert not set(U)&set(V)
    for u,v in product(U,V): edge(u,v)

# Three bipartite factors in the six-clique block.
A,B,C,D,E,F=[list(range(a,b)) for a,b in [(0,3),(3,6),(6,9),(9,12),(12,16),(16,20)]]
join(A,B);join(C,D)
missing={(0,0),(0,1),(1,2),(14,0)}
for i,j in product(range(4),repeat=2):
    if (i,j) not in missing: edge(E[i],F[j])
for X,Y in combinations([A+B,C+D,E+F],2):join(X,Y)

# The four-clique block shares exactly A union E union F with the first block.
R=E+list(range(20,33)); S=F+list(range(33,48))
U=list(range(48,55)); V=A+list(range(55,60))
assert (len(R),len(S),len(U),len(V))==(17,19,7,8)
for i,j in product(range(17),range(19)):
    if (i,j) not in missing:edge(R[i],S[j])
for v in V[:4]:edge(U[0],v)
join(U+V,R+S)

# One partial neighbor is adjacent to a single full attachment; the other is independent.
for w in R[:14]+S[2:]+[U[0]]:edge(60,w)
for w in R[1:]+S:edge(61,w)

# Direct exact enumeration of cliques (one increasing vertex sequence per clique).
counts=[0]*(active+1)
def dfs(P,k):
    counts[k]+=1
    while P:
        l=P&-P;P^=l;v=l.bit_length()-1
        dfs(P&adj[v],k+1)
dfs((1<<active)-1,0)
while not counts[-1]:counts.pop()
assert counts==[1,62,1056,6156,3160,2052,1053]
counts[1]+=N-active
assert counts==[1,2052,1056,6156,3160,2052,1053]
q=[1,N,1053]; f=[1,0,3,0,1]
assert counts==[sum(q[i-j]*v for j,v in enumerate(f) if 0<=i-j<len(q)) for i in range(len(q)+len(f)-1)]
print('PASS: 2052 vertices, alpha=6, exact clique vector',counts)
