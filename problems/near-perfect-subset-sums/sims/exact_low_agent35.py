#!/usr/bin/env python3
"""Exact r=7,8,10,13,15,17,19 certificates. Run in sims/; no external Python deps."""
from collections import Counter
from fractions import Fraction as F
from itertools import product
from math import comb,isqrt,gcd
from pathlib import Path
from subprocess import run
from tempfile import TemporaryDirectory
from prime_quotient_digit_lift_agent52 import digit_lift,moment_initial,poly
RADS=(7,8,10,13,15,17,19)
P=[p for p in range(2,5893) if all(p%d for d in range(2,isqrt(p)+1))]
MRES=[(7,343),(8,16),(8,56),(8,105),(13,260),(13,546),(15,216),(15,351),(15,495),(15,540),(15,1000),(17,210),(19,342),(19,855)]
C=lambda n,k:comb(n,k) if 0<=k<=n else 0

def first(m,r,p,d):
 return next((k for k in range(1,p) if sum((-1)**l*comb(m//d,l)*pow(r-l*d,k-1,p) for l in range(r//d+1))%p==0),p)
def scalar(m,r,p):
 j=m%p
 return next((k for k in range(j+1,p-1) if sum((-1)**l*comb(j,l)*pow(r-l,k-1,p) for l in range(j+1))%p==0),p-1)
def witness(m,r,extra=()):
 N=comb(m,r);ts=[]
 for t in range(2,gcd(m,N)+1):
  if m%t or N%t or gcd(r,t)!=1:continue
  ds=[d for d in range(2,t+1) if t%d==0]
  if all(d in extra or any(d%l==0 and comb(m//d-1,r//d)%l for l in P if l<=d) for d in ds):ts.append((t,ds))
 cache={}
 for p in P:
  if p<=r or p>m or N%p or N%(p*p)==0:continue
  c,j=divmod(m,p)
  if not(1<=c<p and 1<=j<r):continue
  A=scalar(m,r,p)
  for t,ds in reversed(ts):
   if t%p==0:continue
   M=m//t
   weighted=(A==p-1 and c+j<p and (j==1 or 2*j*m<t*p*(p-j)) and t*(p-j)*(c*pow(t,-1,p)%p)>m)
   if M>=p and not weighted:continue
   for d in ds:
    if (p,d) not in cache:cache[p,d]=first(m,r,p,d)
   B=min(cache[p,d] for d in ds)
   if not (B==p or (M<p and B>M)):continue
   if M+j-1<p-1 and A>M+j-1:return (m,p,t,'sparse',A,B)
   if weighted:return (m,p,t,'weighted',A,B)
 return None

def fourier(m,r):
 for U in range(1,6*r+1):
  a,b=1,U
  for n in range(2,r+1):
   a,b=b,(U+n-1)*b-2*U*(n-1)*a
   if b<=0:break
  else:break
 else:raise AssertionError('no Newton certificate')
 p=lambda j,d:F(C(m-2*d,j-d),C(m,j))
 for k in range(1,r):
  q=lambda d:p(k,d)/p(r,d)
  qh=max(q(d) for d in range(r//2+1,r+1))
  beta=qh+max([F(0)]+[(q(d)-qh)*4**d*p(r,d) for d in range(1,r//2+1)])
  if (1-beta)*C(m,k)>C(U+k-1,k)**2:return U,k
 return None

def c3(m,r):
 # Exact in the basis 1,w,w^2 (w^3=1); equality of coefficients iff all three agree.
 out=[];N=comb(m,r)
 for c in range(m//3+1):
  for b in range(c,(m-c)//2+1):
   a=m-b-c;A=a-c;B=b-c
   vals=[0,0,0]
   for k in range(min(c,r//3)+1):
    s=r-3*k;T=C(c,k)
    for j in range(max(0,s-A),min(s,B)+1):vals[j%3]+=T*C(A,s-j)*C(B,j)
   if vals[0]==vals[1]==vals[2]:out.append((a,b,c))
 return out

def build_matrix(n,r):
 q=len(n);labels=[x for x,v in enumerate(n) if v]
 rows=[]
 for x in labels:
  v=list(n);v[x]-=1
  rows.append(poly(v,q,r-1,comb(sum(n),r)+1)[r-1])
 return labels,[[D[(y-x)%q] for x,D in zip(labels,rows)] for y in range(q)]

def echelon(rows,q,p):
 A=[[x%q for x in row] for row in rows];piv=[];i=0
 for j in range(len(A[0])):
  k=next((k for k in range(i,len(A)) if A[k][j]%p),None)
  if k is None:continue
  A[i],A[k]=A[k],A[i];v=pow(A[i][j],-1,q);A[i]=[x*v%q for x in A[i]]
  for k in range(len(A)):
   if k==i:continue
   v=A[k][j];A[k]=[(x-v*y)%q for x,y in zip(A[k],A[i])]
  piv.append(j);i+=1
 return A,piv

def null(rows,q):
 A,piv=echelon(rows,q,q);free=[j for j in range(len(rows[0])) if j not in piv];out=[]
 for f in free:
  b=[0]*len(rows[0]);b[f]=1
  for i,j in enumerate(piv):b[j]=-A[i][f]%q
  out.append(b)
 return out

def null9(rows):
 A,piv=echelon(rows,9,3);i=len(piv);free=[j for j in range(len(rows[0])) if j not in piv]
 assert all(A[k][j]%3==0 for k in range(i,len(A)) for j in free)
 L=[[A[k][j]//3 for j in free] for k in range(i,len(A))] or [[0]*len(free)]
 out=[]
 for v in null(L,3)+[[3*(j==f) for j in range(len(free))] for f in range(len(free))]:
  b=[0]*len(rows[0])
  for j,x in zip(free,v):b[j]=x
  for k,j in enumerate(piv):b[j]=-sum(A[k][h]*b[h] for h in free)%9
  assert all(sum(x*y for x,y in zip(row,b))%9==0 for row in rows);out.append(b)
 return out

def joint26(profiles):
 N=comb(16,8);out=[];counts=[]
 for n in profiles:
  labels,D=build_matrix(n,8);assert labels==list(range(13))
  masks=[sum((v%2)<<x for x,v in enumerate(row)) for row in D]
  count=[0,0,0]
  for b in product(*(range(v+1) for v in n)):
   if sum(b)>8 or sum(b)%2!=1:continue
   count[0]+=1;mask=sum((v%2)<<x for x,v in enumerate(b))
   if not all((mask&row).bit_count()%2==N//26%2 for row in masks):continue
   count[1]+=1
   v=tuple(b[i%13] if i%2 else n[i%13]-b[i%13] for i in range(26))
   if all(x==N//26 for x in poly(v,26,8,N+1)[8]):out.append(v);count[2]+=1
  counts.append(count)
 assert counts==[[5120,320,64],[6144,96,4],[6912,432,50],[6912,108,4],[6912,104,4]],counts
 assert len(out)==126
 return out

def full_collision(n):
 labels,D=build_matrix(n,8);M=[[a-b for a,b in zip(row,D[0])] for row in D[1:]]
 Bs=[(9,null9(M)),(5,null(M,5)),(11,null(M,11))]
 seen={}
 for mask in range(1,1<<len(labels)):
  idx=[i for i in range(len(labels)) if mask>>i&1];k=sum(n[labels[i]] for i in idx)
  if k>8:continue
  sig=(k,sum(n[labels[i]]*labels[i] for i in idx)%26,tuple(tuple(sum(b[i] for i in idx)%q for b in B) for q,B in Bs))
  if sig in seen:
   return tuple(labels[i] for i in seen[sig]),tuple(labels[i] for i in idx)
  seen[sig]=idx
 return None

def main():
 here=Path(__file__).resolve().parent
 with TemporaryDirectory() as d:
  d=Path(d);exe=d/'global';run(['g++','-O3','-std=c++17',str(here/'global_radius_sieve_agent35.cpp'),'-o',str(exe)],check=True)
  rows=[tuple(map(int,l.split())) for l in run([str(exe),'7','19'],check=True,text=True,capture_output=True).stdout.splitlines()]
  rows=[(r,m,b) for m,r,b in rows if r in RADS];assert Counter(r for r,m,b in rows)=={7:13,8:8,10:2,13:25,15:14,17:43,19:36}
  left=[]
  for r,m,b in sorted(rows):
   w=witness(m,r,(2,) if b else ())
   if w:print('mixed',r,w)
   else:left.append((r,m,b))
  assert [(r,m) for r,m,b in left]==MRES
  B=[]
  for r,m,b in left:
   f=fourier(m,r)
   if f:print('Fourier',r,m,f)
   else:B.append((r,m,b))
  assert [(r,m) for r,m,b in B]==[x for x in MRES if x not in [(7,343),(15,1000)]]
  left=[]
  for r,m,b in B:
   ex={2} if b else set()
   if comb(m,r)%3==0:
    C3=c3(m,r);print('C3',r,m,C3)
    if not C3:continue
    if C3==[(m//3,)*3]:ex.add(3)
   w=witness(m,r,ex)
   if w:print('mixed3',r,w)
   else:left.append((r,m,ex))
  assert [(r,m) for r,m,b in left]==[(8,16),(8,105),(13,260)]
  for r,m,ex in left[1:]:
   s,st=digit_lift(m,r,5,initial=moment_initial(m,r,5));assert s=={(m//5,)*5}
   w=witness(m,r,ex|{5});assert w;print('mixed5',r,w)
  # Central final case: exact quotient C13 profiles and C26 lifts.
  exe=d/'central';run(['g++','-O3','-std=c++17',str(here/'exact_low_central_agent35.cpp'),'-o',str(exe)],check=True)
  profiles=[tuple(map(int,l.split())) for l in run([str(exe),'13'],check=True,text=True,capture_output=True).stdout.splitlines()]
  assert profiles==[(1,)*12+(4,),(1,)*11+(2,3),(1,)*10+(2,2,2),(1,)*9+(2,1,2,2),(1,)*8+(2,1,1,2,2)]
  for n in joint26(profiles):
   w=full_collision(n);assert w,n;print('central collision',n,w)
 print('PASS: all seven effective radii',RADS,'excluded')
if __name__=='__main__':main()
