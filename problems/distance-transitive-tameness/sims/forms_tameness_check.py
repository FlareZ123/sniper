#!/usr/bin/env python3
"""Exact local rank-metric witness checks; no full graph enumeration.

The general proofs are algebraic; this is a finite independent diagnostic.
Only prime base fields (and their quadratic extensions for Hermitian) here.
"""
from itertools import product,combinations
from functools import lru_cache
from collections import Counter,deque

class Field:
 def __init__(self,p,ext=False):
  self.p=p;self.q=p*p if ext else p;self.ext=ext
  if ext:
   # irreducible x^2+x+1 for p=2, x^2-nonsquare otherwise.
   self.beta=1 if p==2 else next(a for a in range(1,p) if pow(a,(p-1)//2,p)==p-1)
  self.add=tuple(tuple(self._add(a,b) for b in range(self.q)) for a in range(self.q))
  self.neg=tuple(next(b for b in range(self.q) if self.add[a][b]==0) for a in range(self.q))
  self.mul=tuple(tuple(self._mul(a,b) for b in range(self.q)) for a in range(self.q))
  self.inv=(0,)+tuple(next(b for b in range(1,self.q) if self.mul[a][b]==1) for a in range(1,self.q))
  self.conj=tuple(self.pow(a,p) if ext else a for a in range(self.q))
 def _add(self,a,b):
  if not self.ext:return (a+b)%self.p
  p=self.p;return (a%p+b%p)%p+p*((a//p+b//p)%p)
 def _mul(self,a,b):
  p=self.p
  if not self.ext:return a*b%p
  x,y=a%p,a//p;z,w=b%p,b//p
  return (x*z+self.beta*y*w)%p+p*((x*w+y*z+(y*w if p==2 else 0))%p)
 def pow(self,a,n):
  b=1
  while n:
   if n&1:b=self.mul[b][a]
   a=self.mul[a][a];n>>=1
  return b
 def minus(self,a,b):return self.add[a][self.neg[b]]
 def matminus(self,a,b):return tuple(self.minus(x,y) for x,y in zip(a,b))
 def rank(self,a,m,n):
  A=[list(a[i*n:(i+1)*n]) for i in range(m)];r=0
  for j in range(n):
   z=next((i for i in range(r,m) if A[i][j]),None)
   if z is None:continue
   A[r],A[z]=A[z],A[r];v=self.inv[A[r][j]]
   A[r]=[self.mul[v][x] for x in A[r]]
   for i in range(r+1,m):
    z=A[i][j]
    if z:A[i]=[self.minus(x,self.mul[z][y]) for x,y in zip(A[i],A[r])]
   r+=1
   if r==m:break
  return r
 def outer(self,a,b):return tuple(self.mul[x][y] for x in a for y in b)
 def dot(self,a,b):
  z=0
  for x,y in zip(a,b):z=self.add[z][self.mul[x][y]]
  return z

def projective(F,n):
 for i in range(n):
  for v in product(range(F.q),repeat=n-i-1):yield (0,)*i+(1,)+v

def bilinear(F,m,n):
 for a in projective(F,m):
  for b in product(range(F.q),repeat=n):
   if any(b):yield F.outer(a,b),a,b

def alternating(F,n):
 # reduced row-echelon basis for every plane and nonzero scalar multiples.
 for i,j in combinations(range(n),2):
  A=[k for k in range(i+1,n) if k!=j];B=list(range(j+1,n))
  for z in product(range(F.q),repeat=len(A)+len(B)):
   a=[0]*n;b=[0]*n;a[i]=b[j]=1
   for k,v in zip(A,z):a[k]=v
   for k,v in zip(B,z[len(A):]):b[k]=v
   M=F.matminus(F.outer(a,b),F.outer(b,a))
   for c in range(1,F.q):yield tuple(F.mul[c][v] for v in M),tuple(a),tuple(F.mul[c][v] for v in b)

def hermitian(F,n):
 for a in projective(F,n):
  M=F.outer(a,tuple(F.conj[x] for x in a))
  for c in range(1,F.p):yield tuple(F.mul[c][v] for v in M),a,c

def matching(A):
 # L and R represented by same index list, all expected nonisolated.
 n=len(A);L=[-1]*n;R=[-1]*n
 def augment(u,seen):
  for v in A[u]:
   if v in seen:continue
   seen.add(v)
   if R[v]<0 or augment(R[v],seen):L[u]=v;R[v]=u;return True
  return False
 return sum(augment(u,set()) for u in range(n))

def check(kind,p,m,n,d):
 F=Field(p,kind=='H');s=2 if kind=='A' else 1
 if kind=='B':rows=list(bilinear(F,m,n))
 elif kind=='A':rows=list(alternating(F,n))
 else:rows=list(hermitian(F,n))
 assert len(set(M for M,*_ in rows))==len(rows)
 X=[0]*(m*n)
 if kind=='A':
  for i in range(0,2*d,2):X[i*n+i+1]=1;X[(i+1)*n+i]=F.neg[1]
 else:
  for i in range(d):X[i*n+i]=1
 X=tuple(X)
 assert F.rank(X,m,n)==s*d
 rad=[];labels=[]
 for U,a,b in rows:
  assert F.rank(U,m,n)==s
  r=F.rank(F.matminus(X,U),m,n)//s;rad.append(r)
  if kind=='B':
   ia=not any(a[d:]);ib=not any(b[d:]);labels.append((ia,ib,F.dot(a[:d],b[:d]) if ia and ib else None))
  elif kind=='A':
   # outside rank of basis projections determines intersection dimension.
   z=n-2*d;outside=F.rank(tuple(a[2*d:])+tuple(b[2*d:]),2,z) if z else 0
   lam=0
   for i in range(0,2*d,2):lam=F.add[lam][F.minus(F.mul[a[i]][b[i+1]],F.mul[a[i+1]][b[i]])]
   labels.append((outside,lam if outside==0 else None))
  else:
   inside=not any(a[d:]);norm=F.dot(a[:d],tuple(F.conj[x] for x in a[:d]));labels.append((inside,F.mul[b][norm] if inside else None))
 S=[i for i,r in enumerate(rad) if r==d];P=[i for i,r in enumerate(rad) if r==d+1]
 for i in P:
  U=rows[i][0];V=tuple(F.neg[x] for x in U)
  assert F.rank(F.matminus(X,V),m,n)==s*(d+1),(kind,p,m,n,d,i)
 if d==1:
  # Common neighbor identity pairing X-U lies in the same middle set.
  sm={rows[i][0] for i in S}
  assert all(F.matminus(X,rows[i][0]) in sm for i in S)
 else:
  # Verify the analytic same-type witness for EVERY middle vertex, even
  # when a full cross-type matching is not explicitly computed.
  for i in S:
   U=rows[i][0];R=F.matminus(X,U)
   assert any(labels[i]==labels[j] and F.rank(F.matminus(R,rows[j][0]),m,n)==s*(d-1) for j in S),(kind,p,m,n,d,i,labels[i])
 # Literal independent perfect matching if size is moderate.
 if len(S)<=240 and d>=2:
  A=[[j for j,v in enumerate(S) if F.rank(F.matminus(F.matminus(X,rows[u][0]),rows[v][0]),m,n)==s*(d-1)] for u in S]
  assert matching(A)==len(S)
 print(kind,p,m,n,d,'degree',len(rows),'radial',dict(Counter(rad)), 'middle/plus',len(S),len(P),flush=True)

if __name__=='__main__':
 for p,m,n in [(2,2,2),(2,2,4),(2,3,3),(2,3,4),(2,4,4),(3,2,2),(3,2,3),(3,3,3),(5,2,2)]:
  for d in range(1,min(m,n)+1):check('B',p,m,n,d)
 for p,n in [(2,3),(2,4),(2,5),(2,6),(3,4),(3,5),(5,4)]:
  for d in range(1,n//2+1):check('A',p,n,n,d)
 for p,n in [(2,2),(2,3),(2,4),(3,2),(3,3),(5,2)]:
  for d in range(1,n+1):check('H',p,n,n,d)
 print('PASS all exact finite checks')
