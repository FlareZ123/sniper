#!/usr/bin/env python3
from itertools import product
Q=16; L=8
def mul(a,b):
 z=0
 while b:
  if b&1:z^=a
  b>>=1;a<<=1
  if a&16:a^=0x13
 return z
M=[[mul(a,b) for b in range(Q)] for a in range(Q)]
S=[M[a][a] for a in range(Q)]
I=[0]+[M[a].index(1) for a in range(1,Q)]
assert set(S)==set(range(Q))
def trace(x):
 s=0
 for _ in range(4):s^=x;x=S[x]
 return s
assert {a for a in range(Q) if trace(a)==0}==set(range(L))
SUB={a for a in range(Q) if S[S[a]]==a}
assert SUB=={0,1,6,7}
def lin(c,i):
 z=0
 for j,a in enumerate(c):
  if i>>j&1:z^=a
 return z
Es=[tuple(lin(c,i) for i in range(L)) for c in product(range(1,L),repeat=3) if len({lin(c,i) for i in range(L)})==L]
assert len(Es)==168
counts={}
for lam in range(1,Q):
 forbidden=[{M[M[b][M[lam][S[S[b]]]]][I[x]]>>1 for b in range(Q)} for x in range(1,L)]
 counts[lam]=sum(all(E[x] not in f for x,f in enumerate(forbidden,1)) for E in Es)
assert counts=={a:(16 if a in SUB else 0) for a in range(1,Q)}
print('PASS: 15 scalar-conjugation projections x 168 invertible E; compatible lambda=1,6,7, each with 16 E')
