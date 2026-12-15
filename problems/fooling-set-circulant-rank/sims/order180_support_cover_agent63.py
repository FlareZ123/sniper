#!/usr/bin/env python3
"""Exhaustive exact Galois-orbit difference-cover bound for n=180."""
from math import gcd
N=180
D=[d for d in range(1,N+1) if N%d==0]
B={d:[((N//d)*u)%N for u in range(1,d+1) if gcd(u,d)==1] for d in D}
W=[len(B[d]) for d in D]
FULL=(1<<N)-1
DIFF=[[0]*len(D) for _ in D]
for i,d in enumerate(D):
 for j,e in enumerate(D):
  bits=0
  for a in B[d]:
   for b in B[e]: bits |= 1<<((a-b)%N)
  DIFF[i][j]=bits
best=N+1
mins=[]
for mask in range(1,1<<len(D)):
 ids=[i for i in range(len(D)) if mask>>i&1]
 weight=sum(W[i] for i in ids)
 if weight>best: continue
 cover=0
 for i in ids:
  for j in ids: cover |= DIFF[i][j]
  if cover==FULL: break
 if cover==FULL:
  if weight<best: best,mins=weight,[]
  if weight==best: mins.append(tuple(D[i] for i in ids))
expected={
 (2,3,4,5,9,10,20),(1,4,5,6,9,10,20),(2,5,9,10,12,20),
 (2,3,4,5,10,18,20),(1,4,5,6,10,18,20),(1,5,10,12,18,20)}
assert best==27 and set(mins)==expected,(best,mins)
print(f"PASS n={N}, divisors={len(D)}, masks={(1<<len(D))-1}")
print(f"PASS minimum cover weight={best}, minimizers={len(mins)}")
for x in sorted(mins): print("MIN",",".join(map(str,x)))
