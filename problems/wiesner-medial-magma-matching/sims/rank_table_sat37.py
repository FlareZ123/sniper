#!/usr/bin/env python3
"""Rank-coupled CNF for the literal 17x17 image-square-collapse table.
No external package dependencies.  A=10 rows; B=7 mixed columns, BB=0.
All auxiliary gates have their exact Boolean semantics.  The additional
rank-cost budget is necessary by the diagonal/off-diagonal rank theorem.
"""
import argparse, itertools as it
from pathlib import Path

MASKS={432:(7,10,28,41,81,50,100),440:(13,18,38,74,56,97,84),448:(23,10,36,9,56,97,76),456:(23,34,36,24,112,41,74),464:(51,6,5,10,28,100,73),472:(51,66,6,24,84,44,73)}
A=10; M=7; R=8
class CNF:
 def __init__(self):self.n=0;self.clauses=[];self.T=self.new();self.add(self.T);self.F=-self.T
 def new(self):self.n+=1;return self.n
 def add(self,*l):
  # constant folding except when setting the initial T variable
  if self.clauses:
   if self.T in l:return
   l=tuple(x for x in l if x!=self.F)
  s=set(l)
  if any(-x in s for x in s):return
  self.clauses.append(tuple(dict.fromkeys(l)))
 def AND(self,a,b):
  if a==self.T:return b
  if b==self.T:return a
  if a==self.F or b==self.F or a==-b:return self.F
  if a==b:return a
  z=self.new();self.add(-z,a);self.add(-z,b);self.add(z,-a,-b);return z
 def OR(self,a,b):return -self.AND(-a,-b)
 def ite_or(self,a,b,c):return self.OR(a,self.AND(b,c))
 def one(self,L):
  self.add(*L)
  for a,b in it.combinations(L,2):self.add(-a,-b)
 def tally(self,ls,K):
  # thresholds sum >= 1..K via exact DP; weighted literals allowed
  prev=[self.T]+[self.F]*K
  for l,w in ls:
   if w<=0:continue
   prev=[self.T]+[self.ite_or(prev[k],l,prev[max(0,k-w)]) for k in range(1,K+1)]
  return prev
 def atmost(self,L,k):
  if k<0:self.add();return
  if len(L)<=k:return
  self.add(-self.tally([(x,1) for x in L],k+1)[-1])
 def exact(self,L,k):
  if k<0 or k>len(L):self.add();return
  if k==0:
   for x in L:self.add(-x)
  elif k==len(L):
   for x in L:self.add(x)
  elif k>len(L)//2:self.exact([-x for x in L],len(L)-k)
  else:
   S=self.tally([(x,1) for x in L],k+1);self.add(S[k]);self.add(-S[k+1])
 def write(self,path):
  with open(path,'w') as f:
   f.write(f'p cnf {self.n} {len(self.clauses)}\n');f.writelines(' '.join(map(str,c))+' 0\n' for c in self.clauses)

def encode(index,rank=True,cost=True,channel=True,local=True):
 c=CNF();mask=MASKS[index];g=[[((A-(mask[b].bit_count()-1)) if z==b else (mask[b]>>z&1)) for z in range(M)] for b in range(M)]
 # C(x,y,z), y in A or B. For AA store only unordered cells.
 C={}
 for x in range(A):
  for y in range(x,A+M):
   Z=range(M) if y<A else [z for z in range(M) if g[y-A][z]]
   L=[]
   for z in Z:
    C[x,y,z]=c.new();L.append(C[x,y,z])
   c.one(L)
 def col(x,y,z):
  if x>y:x,y=y,x
  return C.get((x,y,z),c.F)
 for b in range(M):
  for z in range(M):
   if g[b][z]:c.exact([col(x,A+b,z) for x in range(A)],g[b][z])
 # Full A histogram unary thresholds. Mixed B histogram is g[b]+7 e0.
 H={};maxh={}
 for x in range(A):
  for z in range(M):
   L=[col(x,y,z) for y in range(A+M) if col(x,y,z)!=c.F]
   K=len(L);maxh[z]=K;T=c.tally([(l,1) for l in L],K)
   for k in range(1,K+1):H[x,z,k]=T[k]
 def h(x,z,k):return c.T if k==0 else H.get((x,z,k),c.F)
 for x in range(A):
  for b in range(M):
   L=[h(x,z,k) for z in range(M) for k in range(1,g[b][z]+(M if z==0 else 0)+1) if h(x,z,k)!=c.F]
   c.atmost(L,R)
 for x,y in it.combinations(range(A),2):
  L=[c.AND(h(x,z,k),h(y,z,k)) for z in range(M) for k in range(1,maxh[z]+1)]
  c.atmost(L,R)
 # Fix the order of the rows by decreasing star count.  This is without loss.
 for x in range(A-1):
  for k in range(1,maxh[0]+1):c.add(-h(x+1,0,k),h(x,0,k))
 if not rank:return c
 # P[z,x,r] exact rank permutation for every color. Color zero uses identity.
 P={}
 for z in range(M):
  for x in range(A):
   for r in range(A):P[z,x,r]=(c.T if x==r else c.F) if z==0 else c.new()
  if z:
   for x in range(A):c.one([P[z,x,r] for r in range(A)])
   for r in range(A):c.one([P[z,x,r] for x in range(A)])
 # E[z,r,s]: color-z AA cell at rank positions r,s; Bz[z,b,r]: mixed cell.
 E={};Bz={};costs=[];S0=R*A*(A-1)//2-137-sum(g[b][z]*(g[b][z]-1)//2 for b in range(M) for z in range(M))
 def costterm(l,w,cut):
  if w<cut:costs.append((-l,cut-w))
  elif w>cut:costs.append((l,w-cut))
 for z in range(M):
  for r in range(A):
   for s in range(r,A):
    E[z,r,s]=col(r,s,z) if z==0 else c.new()
    costterm(E[z,r,s],r if r==s else r+s,1 if r==s else 5)
  for b in range(M):
   for r in range(A):
    Bz[z,b,r]=col(r,A+b,z) if z==0 else (c.new() if g[b][z] else c.F)
    if g[b][z]:costterm(Bz[z,b,r],r,g[b][z])
  if z:
   for r in range(A):
    for x in range(A):
     pr=P[z,x,r];xx=col(x,x,z);e=E[z,r,r];c.add(-pr,-xx,e);c.add(-pr,xx,-e)
     for b in range(M):
      if not g[b][z]:continue
      xx=col(x,A+b,z);e=Bz[z,b,r];c.add(-pr,-xx,e);c.add(-pr,xx,-e)
     for s in range(r+1,A):
      e=E[z,r,s]
      for y in range(A):
       if y==x:continue
       ps=P[z,y,s];xx=col(x,y,z);c.add(-pr,-ps,-xx,e);c.add(-pr,-ps,xx,-e)
   for b in range(M):
    if g[b][z]:c.exact([Bz[z,b,r] for r in range(A)],g[b][z])
 # D: full degree of each rank position, both table and rank-local graph channels.
 D={}
 for z in range(M):
  for r in range(A):
   L=[E[z,min(r,s),max(r,s)] for s in range(A)]+[Bz[z,b,r] for b in range(M) if g[b][z]]
   T=c.tally([(l,1) for l in L],len(L)) if z else None
   for k in range(1,maxh[z]+1):
    d=h(r,z,k) if z==0 else T[k];D[z,r,k]=d
    if channel and z:
     for x in range(A):
      pr=P[z,x,r];hh=h(x,z,k);c.add(-pr,-hh,d);c.add(-pr,hh,-d)
  # Sorted degrees. Rank tie-break by increasing row index.
  for r in range(A-1):
   dif=[]
   for k in range(1,maxh[z]+1):
    a,b=D[z,r,k],D[z,r+1,k];c.add(-b,a);dif.append(c.AND(a,-b))
   if z:
    st=c.F
    for d in dif:st=c.OR(st,d)
    for x in range(A):
     for y in range(x):c.add(-P[z,x,r],-P[z,y,r+1],st)
 # Rank-resource cardinalities: redundant in the exact table, improve propagation.
 if local:
  c.exact([E[z,r,r] for z in range(M) for r in range(A)],A)
  c.exact([E[z,r,s] for z in range(M) for r in range(A) for s in range(r+1,A)],A*(A-1)//2)
 if cost:
  fixed=sum(w for l,w in costs if l==c.T);costs=[(l,w) for l,w in costs if abs(l)!=c.T];budget=S0-fixed
  # most expensive contributions first; exact nonnegative-weight recurrence.
  costs.sort(key=lambda t:(-t[1],t[0]))
  c.add(-c.tally(costs,budget+1)[-1])
 return c
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('index',type=int);p.add_argument('cnf');p.add_argument('--no-rank',action='store_true');p.add_argument('--no-cost',action='store_true');p.add_argument('--no-channel',action='store_true');p.add_argument('--no-local',action='store_true');a=p.parse_args();c=encode(a.index,not a.no_rank,not a.no_cost,not a.no_channel,not a.no_local);c.write(a.cnf);print(a.index,c.n,len(c.clauses))
