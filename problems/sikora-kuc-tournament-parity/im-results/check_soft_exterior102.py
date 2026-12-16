#!/usr/bin/env python3
"""Exact tests of bivariate soft exterior parity."""
from itertools import combinations
import random

def mat(n,mask):
 a=[0]*n
 for k,(i,j) in enumerate(combinations(range(n),2)):
  if mask>>k&1:a[i]|=1<<j
  else:a[j]|=1<<i
 return a

def polys(A,t):
 n=len(A);ans=[{},{}]
 for x in range(1<<n):
  k=x.bit_count();y=sum(((r&x).bit_count()%2)<<i for i,r in enumerate(A));j=((y^t)&~x&((1<<n)-1)).bit_count();h=(k,j)
  ans[k%2][h]=ans[k%2].get(h,0)+1
 return ans

def val(f,n,u,q,d):return sum(c*u**k*q**j*d**(n-k-j) for (k,j),c in f.items())

def target(n,u,q,d):
 a,b,c,e=1,0,0,1
 for _ in range(n):a,b,c,e=d*a+u*b,u*a+q*b,d*c+u*e,u*c+q*e
 return a,a+e

def code(A,t,b):
 n=len(A);full=(1<<n)-1;out=[]
 for x in range(1<<n):
  if x.bit_count()%2!=b:continue
  y=sum(((r&x).bit_count()%2)<<i for i,r in enumerate(A))^t
  for c in (0,full):out.append((y^c)|((y^x^c)<<n))
 return out

def joint(f,g,n,u,q,d):return val(f,n,u,q,d)+val(g,n,u,q,d)

def dual(A,t,b,f,g,u,q,d):
 n=len(A);full=(1<<n)-1;C=code(A,0,0);coset=code(A,t,b);v0=coset[0]
 assert len(set(C))==1<<n and set(c^v0 for c in C)==set(coset)
 assert all((c&v).bit_count()%2==0 for c in C for v in C)
 D=d+2*u+q;U=d-q;Q=d-2*u+q;rhs=0
 for v in C:
  x=v&full;y=v>>n;k=(x^y).bit_count();j=(x&y).bit_count()
  rhs+=(-1 if (v&v0).bit_count()%2 else 1)*U**k*Q**j*D**(n-k-j)
 assert rhs==(1<<n)*joint(f,g,n,u,q,d)

def thin(A,t,b,f,g,u,q,d):
 n=len(A);total=0
 for R in range(1<<n):
  ids=[i for i in range(n) if (R>>i)&1];a=[sum(((A[i]>>j)&1)<<h for h,j in enumerate(ids)) for i in ids];tt=sum(((t>>j)&1)<<h for h,j in enumerate(ids));h=len(a)
  ff=polys(a,tt)[b];gg=polys(a,tt^((1<<h)-1))[b]
  total+=q**(n-h)*joint(ff,gg,h,u,0,d-q)
 assert total==joint(f,g,n,u,q,d)

def switch(A,s):
 n=len(A);full=(1<<n)-1
 return [r^(full^s if s>>i&1 else s) for i,r in enumerate(A)]

def main():
 rng=random.Random(1021214);cases=hosts=checks=0
 activities=[(1,0,4),(2,0,4),(1,2,4),(2,2,4),(3,2,4),(1,3,4),(3,3,4),(7,6,8),(2,4,4),(4,4,4),(0,1,4)]
 for n in range(1,9):
  N=1<<(n*(n-1)//2);masks=range(N) if n<=5 else rng.sample(range(N),600)
  for mask in masks:
   A=mat(n,mask);hosts+=1
   for t in (0,rng.randrange(1<<n)):
    f=polys(A,t);g=polys(A,t^((1<<n)-1))
    for b in (0,1):
     for u,q,d in activities:
      P,C=target(n,u,q,d);v=val(f[b],n,u,q,d);w=v+val(g[b],n,u,q,d)
      assert w<=C,(n,mask,t,b,u,q,d)
      if 2*u<=d-q:assert v<=P
      cases+=1
      if n<=4:
       dual(A,t,b,f[b],g[b],u,q,d);thin(A,t,b,f[b],g[b],u,q,d);checks+=1
  tr=mat(n,N-1)
  for _ in range(30):
   A=switch(tr,rng.randrange(1<<n));f=polys(A,0);g=polys(A,(1<<n)-1)
   for u,q,d in activities:assert joint(f[0],g[0],n,u,q,d)==target(n,u,q,d)[1]
  print('n',n,'hosts',hosts,'bounds',cases,flush=True)
 for n in (11,21,41,81,161):
  A=mat(n,(1<<(n*(n-1)//2))-1);order=list(range(n));rng.shuffle(order)
  for i,j in zip(order[::2],order[1::2]):A[i]^=1<<j;A[j]^=1<<i
  c=(n-1)//2%2;s=sum(((r.bit_count()%2)^c)<<i for i,r in enumerate(A));A=switch(A,s)
  assert all(r.bit_count()%2==c for r in A)
  ds=[]
  for i,j in combinations(range(n),2):
   v=sum((((r>>i)^(r>>j))&1) for h,r in enumerate(A) if h not in (i,j));ds.append(min(v,n-2-v))
  assert sum(d<=2 for d in ds)>=n
  print('successful flipped n',n,'exact twins',ds.count(0),'distance <= 2',sum(d<=2 for d in ds),flush=True)
 print('PASS',hosts,'hosts',cases,'bounds',checks,'Fourier and thinning pairs')
if __name__=='__main__':main()
