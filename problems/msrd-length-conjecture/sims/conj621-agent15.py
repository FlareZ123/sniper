#!/usr/bin/env python3
"""Exact all-subspace/all-singleton-selection verification of the F32 counterexample.
K=F2[t]/(t^5+t^2+1). Integer a encodes polynomial coefficient bits.
"""
from itertools import combinations
from collections import Counter
m=5;Q=1<<m;f=0b100101

def mul(a,b):
 c=0
 while b:
  if b&1:c^=a
  b>>=1;a<<=1
  if a&Q:a^=f
 return c
M=[[mul(a,b) for b in range(Q)] for a in range(Q)]
I=[0]+[next(b for b in range(1,Q) if M[a][b]==1) for a in range(1,Q)]
def power(a,n):
 r=1
 while n:
  if n&1:r=M[r][a]
  a=M[a][a];n>>=1
 return r
assert all(power(a,31)==1 for a in range(1,Q))
G=tuple(tuple(power(1<<j,1<<s) for j in range(m)) for s in range(m)) # singleton columns

def binary_basis(vs):
 B=[]
 for w in vs:
  for v in B:w=min(w,w^v)
  if w:B.append(w);B.sort(reverse=True)
 return tuple(B)

def rref_space(B):
 S={0}
 for v in B:S|={v^u for u in S}
 return tuple(sorted(S))
# Enumerate all binary subspaces via independent extension, deduplicating by full sets.
spaces=[{(0,):()}]
for d in range(1,m+1):
 out={}
 for S,B in spaces[-1].items():
  for v in range(1,Q):
   if v in S:continue
   C=binary_basis(B+(v,));assert len(C)==d
   T=rref_space(C);out[T]=C
 spaces.append(out)
assert [len(x) for x in spaces]==[1,31,155,155,31,1]

def rank(vs):
 B=[]
 for w in vs:
  w=list(w)
  for i,v in B:
   a=w[i]
   if a:w=[x^M[a][y] for x,y in zip(w,v)]
  if not any(w):continue
  i=next(i for i,a in enumerate(w) if a);B.append((i,[M[I[w[i]]][a] for a in w]))
 return len(B)

def vec(v):return tuple((v>>j)&1 for j in range(m))
counts=Counter()
for d,ss in enumerate(spaces):
 for B in ss.values():
  for S in combinations(range(m),m-d):
   cols=tuple(vec(v) for v in B)+tuple(G[s] for s in S)
   assert rank(cols)==m,(B,S,cols)
   counts[d]+=1
print('F32 singleton-column matrix:')
for j in range(m):print([G[s][j] for s in range(m)])
print('all binary subspaces by dimension:',[len(x) for x in spaces])
print('exact full selection determinants by full-block rank:',dict(sorted(counts.items())))
print('total',sum(counts.values()),'PASS')
print('profile (5,1,1,1,1,1), N=10,k=5,kappa=5, point sum 36 > Q+1=33')
# Directly test the minimum-length counterexample after shortening singleton 0
# and puncturing singleton 4. The quotient map eliminates the first coordinate.
def project(v):return tuple(v[j]^M[v[0]][G[0][j]] for j in range(1,m))
assert all(any(project(vec(v))) for v in range(1,Q))
short=Counter()
for d in range(1,5):
 for B in spaces[d].values():
  for S in combinations(range(1,4),4-d):
   cols=tuple(project(vec(v)) for v in B)+tuple(project(G[s]) for s in S)
   assert rank(cols)==4,(B,S,cols)
   short[d]+=1
print('shortened/punctured exact full selection determinants by full-block rank:',dict(sorted(short.items())))
print('total',sum(short.values()),'PASS')
print('profile (5,1,1,1), N=8,k=4,kappa=4, point sum 34 > Q+1=33')
print('projected generator columns:')
for j in range(4):print([project(vec(1<<l))[j] for l in range(5)]+[project(G[s])[j] for s in range(1,4)])
