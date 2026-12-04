#!/usr/bin/env python3
"""Exact finite diagnostic for Agent37's 25-vertex Klein quotient."""
from itertools import combinations

V = [(u, v) for u in range(10) for v in range(5) if (u-v) % 2 == 0]
MOVES = [(2,0), (-2,0), (1,1), (1,-1), (-1,1), (-1,-1)]

def rep(u, v):
    q, r = divmod(v, 5)
    return ((1-u if q % 2 else u) % 10, r)

H = {x: {rep(x[0]+a, x[1]+b) for a,b in MOVES} for x in V}
assert len(V) == 25
assert all(x not in H[x] and len(H[x]) == 6 and
           all(x in H[y] for y in H[x]) for x in V)
assert all(all(b in H[a] for a,b in combinations(H[x]&H[y], 2))
           for x,y in combinations(V,2) if y not in H[x])
E = [(x,y) for x,y in combinations(V,2) if y in H[x]]
T = [(x,y,z) for x,y,z in combinations(V,3) if y in H[x] and z in H[x]&H[y]]
assert len(E) == 75 and len(T) == 50
assert all(not H[x]&H[y]&H[z] for x,y,z in T)
assert all(sum(set(e) <= set(t) for t in T) == 2 for e in E)
ix = {e:i for i,e in enumerate(E)}
D = [[0]*len(T) for e in E]
for j,(x,y,z) in enumerate(T):
    for e,c in [((y,z),1), ((x,z),-1), ((x,y),1)]:
        D[ix[e]][j] = c

def rank(p):
    M = [[c % p for c in row] for row in D]
    r = 0
    for j in range(len(T)):
        k = next((k for k in range(r,len(E)) if M[k][j]),None)
        if k is None:
            continue
        M[r], M[k] = M[k], M[r]
        a = pow(M[r][j], -1, p)
        M[r] = [a*c % p for c in M[r]]
        for k in range(r+1,len(E)):
            a = M[k][j]
            if a:
                M[k] = [(x-a*y) % p for x,y in zip(M[k],M[r])]
        r += 1
    return r

nullities = {p:len(T)-rank(p) for p in (2,3,5,7)}
assert nullities == {2:1,3:0,5:0,7:0}
print("PASS",len(V),len(E),len(T),nullities)
