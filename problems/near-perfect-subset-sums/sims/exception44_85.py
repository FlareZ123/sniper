#!/usr/bin/env python3
"""Exact independent odd-primary row certificates for exceptional central r39 C44."""
from math import gcd,comb
from itertools import product
N=comb(78,39);D=44;R=39
# CRT-indexed array: index 4*x+s corresponds to cyclic y=x mod 11, y=s mod 4.
A=[2,2,3,1,2,1,2,2,2,2,2,1,2,1,2,2,2,2,2,1,3,1,2,1,3,1,2,1,2,2,2,1,2,1,2,2,2,2,2,1,2,1,2,2]
counts=[A[4*(i%11)+i%4] for i in range(D)]
T=[[1,25,41],[7,25,35],[11,21,35],[11,25,31],[15,21,31]]
Q=[25,49,23,41,43,47,53,59,61,67,71,73]
assert sum(counts)==78 and all(counts[i]==1 for t in T for i in t)
assert len({tuple(t) for t in T})==5 and len({sum(t)%44 for t in T})==1
assert N==44*4*__import__('math').prod(Q)
f=[[0]*D for _ in range(R+1)];f[0][0]=1
for x,c in enumerate(counts):
 for _ in range(c):
  for k in range(R,0,-1):
   f[k]=[f[k][y]+f[k-1][(y-x)%D] for y in range(D)]
assert f[R]==[N//D]*D
columns=[]
for x in range(D):
 a=f[0][:]
 for k in range(1,R):a=[f[k][y]-a[(y-x)%D] for y in range(D)]
 columns.append([a[(y-x)%D] for y in range(D)])
M=[list(x) for x in zip(*columns)]

def solve(q,target):
 # Row difference y minus y=0. Track literal row combinations.
 A=[[(M[i][j]-M[0][j])%q for j in range(D)] for i in range(1,D)]
 W=[[int(i==j) for j in range(D-1)] for i in range(D-1)]
 t=[v%q for v in target];ans=[0]*(D-1)
 k=0
 while k<D-1:
  ps=[(gcd(A[i][j],q),i,j) for i in range(k,D-1) for j in range(k,D) if A[i][j]]
  if not ps:break
  d,i,j=min(ps);A[k],A[i]=A[i],A[k];W[k],W[i]=W[i],W[k]
  for a in A:a[k],a[j]=a[j],a[k]
  t[k],t[j]=t[j],t[k]
  unit=A[k][k]//d
  u=pow(unit,-1,q)
  A[k]=[v*u%q for v in A[k]];W[k]=[v*u%q for v in W[k]]
  assert A[k][k]==d
  assert t[k]%d==0
  h=t[k]//d;t=[(a-h*b)%q for a,b in zip(t,A[k])];ans=[(a+h*b)%q for a,b in zip(ans,W[k])]
  for i in range(k+1,D-1):
   assert A[i][k]%d==0
   h=A[i][k]//d;A[i]=[(a-h*b)%q for a,b in zip(A[i],A[k])];W[i]=[(a-h*b)%q for a,b in zip(W[i],W[k])]
  k+=1
 assert not any(t)
 ans=[-sum(ans)%q]+ans
 assert sum(ans)%q==0
 assert [sum(ans[y]*M[y][x] for y in range(D))%q for x in range(D)]==[a%q for a in target]
 return ans

def encode(a,b):return sum(x*b**i for i,x in enumerate(a))
if __name__=='__main__':
 print('counts',counts)
 for q in Q:
  code=[]
  for t in T[1:]:
   v=[int(x in t)-int(x in T[0]) for x in range(D)]
   code.append(encode(solve(q,v),q))
  print(q,code)
 print('PASS 48 literal full-row modular witnesses; five distinct indexed triples')
