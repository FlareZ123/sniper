#!/usr/bin/env python3
"""Exact Poisson-shift certificate for elementary cores and marked profiles.
Run python3 poisson_core_certificate_agent65.py 25 all (or 23 all, 24 high).
all: nonlinear marks >=2; high: only marks >=3.
Requires sibling stirling_e_certificate_agent65.py; standard library only.
"""
from functools import lru_cache
from collections import Counter
from math import comb
import sys,time
from stirling_e_certificate_agent65 import parts,conj,c,basis

@lru_cache(None)
def index(n):return {p:i for i,p in enumerate(parts(n))}
@lru_cache(None)
def elementary(v,r):
 if r<0 or r>len(v):return 0
 if r==0:return 1
 t=[1]+[0]*r
 for x in v:
  for i in range(r,0,-1):t[i]+=x*t[i-1]
 return t[r]

@lru_cache(None)
def trans(n,r,k):
 # coefficient m_nu in [z^k]e_r(D_i+z*y_i)m_mu
 src=index(n); rows=[]
 for nu in parts(n+k):
  ar=list(Counter(nu).items()); row={}
  def go(i,left,res,unraised,ways):
   if i==len(ar):
    if left:return
    coef=ways*elementary(tuple(unraised),r-k)
    if coef:
     mu=tuple(sorted(res,reverse=True));j=src[mu]
     row[j]=row.get(j,0)+coef
    return
   a,m=ar[i]
   for q in range(max(0,left-sum(mm for _,mm in ar[i+1:])),min(m,left)+1):
    go(i+1,left-q,res+[a]*(m-q)+([a-1]*q if a>1 else []),unraised+[a]*(m-q),ways*comb(m,q))
  if len(nu)>=r:go(0,k,[],[],1)
  rows.append(tuple(row.items()))
 return tuple(rows)

def advance(F,C,r):
 G=[[0]*len(parts(C+d)) for d in range(len(F)+r)]
 for d,v in enumerate(F):
  if not any(v):continue
  for k in range(r+1):
   w=G[d+k]
   for i,row in enumerate(trans(C+d,r,k)):
    w[i]+=sum(coef*v[j] for j,coef in row)
 return G

@lru_cache(None)
def K(lam,mu):
 if not mu:return int(not lam)
 if not lam:return 0
 s=t=0
 for i,x in enumerate(mu):
  s+=x;t+=lam[i] if i<len(lam) else 0
  if s>t:return 0
 if len(mu)==1:return int(len(lam)==1)
 n=sum(lam)-mu[0]
 # Remove the last label of multiplicity mu[0], using content symmetry:
 # remaining partition interlaces lam, i.e. a horizontal strip.
 def go(i,left,res):
  if i==len(lam):return K(tuple(res),mu[1:]) if left==0 else 0
  lo=lam[i+1] if i+1<len(lam) else 0; hi=min(lam[i],left)
  return sum(go(i+1,left-x,res+[x] if x else res) for x in range(lo,hi+1))
 return go(0,n,[])
@lru_cache(None)
def sbasis(n):
 ps=parts(n)
 return tuple(tuple((j,z) for j in range(i,len(ps)) if (z:=K(lam,ps[j]))) for i,lam in enumerate(ps))

def positive(v,cols):
 w=v.copy()
 for i,col in enumerate(cols):
  a=w[i]
  if a<0:return False
  if a:
   assert col[0]==(i,1)
   for j,x in col[1:]:w[j]-=a*x
 return True

def check(F,C):
 E=True
 for d,v in enumerate(F):
  if not any(v):continue
  n=C+d
  if not positive(v,basis(n)[1]):
   E=False
   if not positive(v,sbasis(n)):return False,False,d
 return E,True,None

def verify(B,kind):
 counts=[0,0,0,0]; start=time.time(); exceptions=Counter(); short_count=0
 for C in range(3,B-5):
  for core in parts(C):
   if not core or core[-1]<2:continue
   F0=[[c(mu,core) for mu in parts(C)]]
   minr=3 if kind=='high' else 2
   def walk(F,prof,R):
    nonlocal short_count
    if sum(r>=3 for r in prof)>=2:
     E,S,d=check(F,C);counts[0]+=1;counts[1]+=E;counts[2]+=S;counts[3]+=sum(len(v) for v in F)
     if not S:raise AssertionError(('NEG SCHUR',core,prof,d))
     if len(core)<=2:
      short_count+=1
      if not E:raise AssertionError(('NEG ELEMENTARY SHORT CORE',core,prof))
     if not E:exceptions[len(core)]+=1
    rem=B-C-R
    for r in range(min(prof[-1] if prof else rem,rem),minr-1,-1):
     if sum(x>=3 for x in prof+(r,))<2 and (r<3 or rem-r<3):continue
     walk(advance(F,C,r),prof+(r,),R+r)
   walk(F0,(),0)
  print('CORE',C,'counts',counts,'elapsed',round(time.time()-start,1),flush=True)
 print('PASS',B,kind,counts,'short-core cases',short_count,'exceptions by core length',dict(sorted(exceptions.items())),flush=True)
 return counts

if __name__=='__main__':
 B=int(sys.argv[1]);kind=sys.argv[2] if len(sys.argv)>2 else 'all'
 assert kind in ('all','high')
 verify(B,kind)
