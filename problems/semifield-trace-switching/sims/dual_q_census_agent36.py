#!/usr/bin/env python3
from itertools import product,combinations
from collections import defaultdict,Counter
from math import comb

def modpoly(a,b,q):
 a=list(a)
 while len(a)>=len(b):
  c=a[-1]*pow(b[-1],-1,q)%q
  d=len(a)-len(b)
  for i,t in enumerate(b): a[i+d]=(a[i+d]-c*t)%q
  while a and not a[-1]: a.pop()
 return tuple(a)

def findmod(q,n):
 for tail in product(range(q),repeat=n):
  if not tail[0]:continue
  f=tail+(1,)
  if all(modpoly(f,g+(1,),q) for d in range(1,n//2+1) for g in product(range(q),repeat=d)):
   return f
 raise ValueError

class Field:
 def __init__(self,q,n):
  self.q=q;self.n=n;self.Q=q**n;self.mod=findmod(q,n)
  self.vec=[tuple(a//q**i%q for i in range(n)) for a in range(self.Q)]
  self.powers=[q**i for i in range(n)]
  self.scal=[[self.enc(tuple(c*x%q for x in v)) for v in self.vec] for c in range(q)]
  self.norm=[0]+[self.scal[pow(next(x for x in v if x),-1,q)][a] for a,v in enumerate(self.vec[1:],1)]
  self.points=[a for a in range(1,self.Q) if self.norm[a]==a]
  self.inverse={a:self.norm[self.pow(a,self.Q-2)] for a in self.points}
  print('field',q,n,self.mod,'points',len(self.points),flush=True)
 def enc(self,v):return sum(x*p for x,p in zip(v,self.powers))
 def add(self,a,b):return self.enc(tuple((x+y)%self.q for x,y in zip(self.vec[a],self.vec[b])))
 def mul(self,a,b):
  q,n=self.q,self.n
  va,vb=self.vec[a],self.vec[b];p=[0]*(2*n-1)
  for i,x in enumerate(va):
   if x:
    for j,y in enumerate(vb):p[i+j]=(p[i+j]+x*y)%q
  for i in range(2*n-2,n-1,-1):
   if p[i]:
    for j in range(n):p[i-n+j]=(p[i-n+j]-p[i]*self.mod[j])%q
  return self.enc(p[:n])
 def pow(self,a,k):
  r=1
  while k:
   if k&1:r=self.mul(r,a)
   a=self.mul(a,a);k>>=1
  return r
 def basis(self,vs):
  q=self.q;mat=[list(self.vec[x]) for x in vs];m=len(mat);r=0
  for j in range(self.n):
   p=next((i for i in range(r,m) if mat[i][j]),None)
   if p is None:continue
   mat[r],mat[p]=mat[p],mat[r]
   s=pow(mat[r][j],-1,q);mat[r]=[x*s%q for x in mat[r]]
   for i in range(m):
    if i!=r and mat[i][j]:
     s=mat[i][j];mat[i]=[(a-s*b)%q for a,b in zip(mat[i],mat[r])]
   r+=1
   if r==m:break
  return tuple(self.enc(v) for v in mat[:r])
 def plane(self,bs):
  a,b,c=bs;out=[]
  for s in range(self.q):
   for t in range(self.q):out.append(self.norm[self.add(a,self.add(self.scal[s][b],self.scal[t][c]))])
  for t in range(self.q):out.append(self.norm[self.add(b,self.scal[t][c])])
  out.append(self.norm[c]);return tuple(sorted(out))

def rref2(q,m):
 for i,j in combinations(range(m),2):
  coords=[(0,k) for k in range(i+1,m) if k!=j]+[(1,k) for k in range(j+1,m)]
  for vals in product(range(q),repeat=len(coords)):
   a=[[0]*m for _ in range(2)];a[0][i]=a[1][j]=1
   for (u,v),x in zip(coords,vals):a[u][v]=x
   yield a

def n5(q):
 F=Field(q,5);seen=set();orbits=0;total=0;hist=Counter();rep_hist=Counter();nonprog=[]
 for a,b in rref2(q,4):
  U=F.plane([1,F.enc([0]+a),F.enc([0]+b)])
  if U in seen:continue
  orbits+=1
  orbit={tuple(sorted(F.norm[F.mul(x,F.inverse[u])] for x in U)) for u in U}
  assert len(orbit)==q*q+q+1
  seen.update(orbit)
  I=[F.inverse[u] for u in U];d=defaultdict(set)
  for triple in combinations(I,3):
   bs=F.basis(triple)
   if len(bs)==3:d[bs].update(triple)
  counts=Counter(len(s) for s in d.values());hist.update(counts)
  assert all(3 <= k <= 6 for k in counts)
  num=sum(comb(k,6)*v for k,v in counts.items() if k>=6)
  rep_hist[num]+=1;total+=num
  if num!=comb(q+1,4):nonprog.append((U,num,dict(counts)))
 assert orbits==q*q+1
 assert len(seen)==(q*q+1)*(q*q+q+1)
 expected={3:1210,5:343640,7:17926400}
 if q in expected:assert total*len(F.points)==expected[q]
 print('n5',q,'orbits',orbits,'normalized counts',rep_hist,'intersection hist',hist,'total supports',total*len(F.points),'common-progression predicted',len(F.points)*(q*q+1)*comb(q+1,4),'nonprog examples',nonprog[:2],flush=True)

if __name__=='__main__':
 import sys
 for q in map(int,sys.argv[1:] or [3,5,7]):n5(q)
