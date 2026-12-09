#!/usr/bin/env python3
"""Exact PGL(3,3) inversion incidence obstruction."""
from itertools import product
from collections import Counter
q=3
V=list(product(range(q),repeat=3))
P=[v for v in V if any(v) and next(x for x in v if x)==1]
# F27, alpha^3=alpha+1 (X^3-X-1 irreducible)
def mul(a,b):
 c=[0]*5
 for i,x in enumerate(a):
  for j,y in enumerate(b):c[i+j]=(c[i+j]+x*y)%3
 for k in (4,3):c[k-3]=(c[k-3]+c[k])%3;c[k-2]=(c[k-2]+c[k])%3
 return tuple(c[:3])
def dot(a,b):return sum(x*y for x,y in zip(a,b))%3
def norm(a):
 x=next(x for x in a if x);return tuple(x*y%3 for y in a)
I={v:norm(next(w for w in V if mul(v,w)==(1,0,0))) for v in V if any(v)}
assert len(P)==13
def det(M):a,b,c,d,e,f,g,h,i=M;return (a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g))%3
def mv(M,x):return tuple(dot(M[i:i+3],x) for i in (0,3,6))
def ns(A):
 A=[list(a) for a in A]; piv=[];r=0
 for j in range(9):
  k=next((k for k in range(r,len(A)) if A[k][j]),None)
  if k is None:continue
  A[r],A[k]=A[k],A[r];v=A[r][j];A[r]=[v*x%3 for x in A[r]]
  for k in range(len(A)):
   if k==r:continue
   v=A[k][j]
   if v:A[k]=[(x-v*y)%3 for x,y in zip(A[k],A[r])]
  piv.append(j);r+=1
  if r==len(A):break
 free=[j for j in range(9) if j not in piv];B=[]
 for j in free:
  b=[0]*9;b[j]=1
  for k,i in enumerate(piv):b[i]=-A[k][j]%3
  B.append(b)
 return B
C=Counter()
for M in product(range(3),repeat=9):
 if not det(M) or next(x for x in M if x)!=1:continue
 A=[[(a*b)%3 for a in I[mv(M,v)] for b in I[v]] for v in P]
 B=ns(A);C[len(B)]+=1
 for co in product(range(3),repeat=len(B)):
  N=tuple(sum(c*b[i] for c,b in zip(co,B))%3 for i in range(9))
  assert all(dot(row,N)==0 for row in A)
  assert not det(N)
assert C=={0:5577,3:39}
print('counts',C,'no invertible solution; PASS')
