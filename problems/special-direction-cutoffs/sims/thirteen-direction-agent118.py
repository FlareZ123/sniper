#!/usr/bin/env python3
"""Exact direct certificate for T_13 >= 67 (Agent 118)."""
from collections import Counter
from math import comb
P,N,K=67,33,13
D=(67,0,1,6,26,36,39,42,48,56,62,64,65)
A=(60,65,65,9,57,51,2,16,5,51,7,65,9)
C=(33,33,33,33,0,33,33,33,33,33,33,33,33)
V=(44,44,44,44,242,132,44,132,132,132,44,44,44)
def ell(t,x,y): return y if t==P else (x+t*y)%P
def R(i,u): return (A[i]*pow(u,11,P)+C[i])%P
assert len(set(D))==K and sum(C)==12*N
assert Counter(pow(x,11,P) for x in range(1,P))=={x:11 for x in (1,29,30,37,38,66)}
for i in range(K):
    r=[R(i,u) for u in range(P)]
    assert sum(r)==P*N and sum((z-N)**2 for z in r)==P*V[i]
assert sum(V)==N*(P-N)
for j in range(12):
    assert (sum(a*comb(11,j)*pow(t,j,P) for a,t in zip(A[1:],D[1:]))+(A[0] if j==11 else 0))%P==0
W={(x,y):sum(R(i,ell(t,x,y)) for i,t in enumerate(D)) for x in range(P) for y in range(P)}
assert Counter(W.values())=={396:2278,463:2211}
S={z for z,w in W.items() if w==463}
assert len(S)==P*N
special=[]
for t in range(P+1):
    h=[0]*P
    for x,y in S: h[ell(t,x,y)]+=1
    assert h==([R(D.index(t),u) for u in range(P)] if t in D else [N]*P)
    if len(set(h))>1:special.append(t)
assert set(special)==set(D)
print('T13>=67 certificate PASS:',len(S),'points, special',special)
