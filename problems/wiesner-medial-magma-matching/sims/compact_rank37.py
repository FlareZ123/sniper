#!/usr/bin/env python3
"""Compact exact CNF / one-color rank-profile relaxation for (17,7).
Only standard library. See companion proof for the necessity of all cuts.
"""
import argparse
import itertools as it
import hashlib
from pathlib import Path

A,M,N,R=10,7,17,8
MASKS={432:(7,10,28,41,81,50,100),440:(13,18,38,74,56,97,84),448:(23,10,36,9,56,97,76),456:(23,34,36,24,112,41,74),464:(51,6,5,10,28,100,73),472:(51,66,6,24,84,44,73)}

def mixed(index):
 mask=MASKS[index]
 return [[A-(mask[b].bit_count()-1) if z==b else mask[b]>>z&1 for z in range(M)] for b in range(M)]

def comps(n,m):
 if m==1:
  yield (n,);return
 for k in range(n+1):
  for h in comps(n-k,m-1):yield (k,)+h

def domain_caps(g):
 B=[tuple(v+(M if z==0 else 0) for z,v in enumerate(row)) for row in g]
 cap=[A+sum(row[z]>0 for row in g) for z in range(M)]
 # Every actual A row is compatible with every B row. These bounds are
 # independent of whether the row can be realized by a literal table.
 V=[h for h in comps(N,M) if all(h[z]<=cap[z] for z in range(M)) and all(1<=sum(min(x,y) for x,y in zip(h,b))<=R for b in B)]
 if not V:return None
 return [max(h[z] for h in V) for z in range(M)]

class CNF:
 def __init__(self):self.n=0;self.clauses=[];self.T=self.new();self.F=-self.T;self.clauses.append((self.T,));self.cache={}
 def new(self):self.n+=1;return self.n
 def add(self,*l):
  if self.T in l:return
  s=set(l);s.discard(self.F)
  if any(-x in s for x in s):return
  self.clauses.append(tuple(sorted(s,key=lambda x:(abs(x),x))))
 def AND(self,a,b):
  if a==self.T:return b
  if b==self.T:return a
  if a==self.F or b==self.F or a==-b:return self.F
  if a==b:return a
  key=tuple(sorted((a,b)))
  if key in self.cache:return self.cache[key]
  z=self.new();self.add(-z,a);self.add(-z,b);self.add(z,-a,-b);self.cache[key]=z;return z
 def OR(self,a,b):return -self.AND(-a,-b)
 def any(self,L):
  v=self.F
  for l in L:v=self.OR(v,l)
  return v
 def iff(self,a,b):self.add(-a,b);self.add(a,-b)
 def one(self,L):
  self.add(*L)
  for a,b in it.combinations(L,2):self.add(-a,-b)
 def mono(self,L):
  for a,b in zip(L,L[1:]):self.add(a,-b)
 def u(self,L,k):return self.T if k<=0 else L[k-1] if k<=len(L) else self.F
 def merge(self,L,Q,K):
  """Exact capped totalizer merge, on unary input vectors."""
  L=L[:K];Q=Q[:K]
  if not L:return Q
  if not Q:return L
  # Eliminate constant prefixes/suffixes, which often occur in ranks.
  fixed=L.count(self.T)+Q.count(self.T)
  if fixed>=K:return [self.T]*K
  if fixed or self.F in L or self.F in Q:
   return [self.T]*fixed+self.merge([l for l in L if abs(l)!=self.T],[l for l in Q if abs(l)!=self.T],K-fixed)
  n,m=len(L),len(Q);out=[self.new() for _ in range(min(n+m,K))]
  for i in range(n+1):
   for j in range(m+1):
    s=i+j
    if 1<=s<=len(out):self.add(-self.u(L,i),-self.u(Q,j),self.u(out,s))
    if s+1<=len(out):self.add(self.u(L,i+1),self.u(Q,j+1),-self.u(out,s+1))
  self.mono(out)
  return out
 def sum(self,groups,K):
  """Balanced merge. Each group is unary; duplicates are allowed."""
  if K<=0:return []
  groups=[L[:K] for L in groups if L]
  if not groups:return []
  while len(groups)>1:
   groups=[self.merge(groups[i],groups[i+1],K) if i+1<len(groups) else groups[i] for i in range(0,len(groups),2)]
  return groups[0]
 def exactly(self,groups,k):
  if k<0:self.add();return
  out=self.sum(groups,k+1);self.add(self.u(out,k));self.add(-self.u(out,k+1))
 def bounded(self,groups,k):
  if k<0:self.add();return
  self.add(-self.u(self.sum(groups,k+1),k+1))
 def write(self,path):
  with open(path,'w') as f:
   f.write(f'p cnf {self.n} {len(self.clauses)}\n');f.writelines(' '.join(map(str,c))+' 0\n' for c in self.clauses)

def encode(index,mode='literal',lex=True,coupled=True):
 c=CNF();g=mixed(index);caps=domain_caps(g)
 if caps is None:c.add();return c,{}
 S0=R*A*(A-1)//2-137-sum(k*(k-1)//2 for row in g for k in row)
 if S0<0:c.add();return c,{}
 # In profile mode only mixed cells have original row identities; AA cells
 # will be represented in independent sorted color rank graphs.
 X={}
 for x in range(A):
  for y in range(x if mode!='profile' else A,A+M):
   Z=range(M) if y<A else [z for z in range(M) if g[y-A][z]]
   L=[]
   for z in Z:X[x,y,z]=c.new();L.append(X[x,y,z])
   c.one(L)
 def cell(x,y,z):
  if x>y:x,y=y,x
  return X.get((x,y,z),c.F)
 for b in range(M):
  for z in range(M):
   if g[b][z]:c.exactly([[cell(x,A+b,z)] for x in range(A)],g[b][z])
 H={}
 for x in range(A):
  for z in range(M):
   if mode=='profile':
    L=[c.new() for _ in range(caps[z])];c.mono(L)
    Q=c.sum([[cell(x,A+b,z)] for b in range(M)],M)
    for k in range(1,len(Q)+1):c.add(-c.u(Q,k),c.u(L,k))
   else:
    Q=c.sum([[cell(x,y,z)] for y in range(A+M) if cell(x,y,z)!=c.F],caps[z]+1)
    c.add(-c.u(Q,caps[z]+1));L=Q[:caps[z]]
   H[x,z]=L
  if mode=='profile':c.exactly([H[x,z] for z in range(M)],N)
  for b in range(M):
   S=c.sum([H[x,z][:g[b][z]+(M if z==0 else 0)] for z in range(M)],R+1)
   c.add(c.u(S,1));c.add(-c.u(S,R+1))
 # Pair overlap and pair deficits. D_xy is unary for R-O_xy.
 deficits=[]
 for x,y in it.combinations(range(A),2):
  S=c.sum([[c.AND(u,v) for u,v in zip(H[x,z],H[y,z])] for z in range(M)],R+1)
  c.add(c.u(S,1));c.add(-c.u(S,R+1));deficits.append([-c.u(S,k) for k in range(R,0,-1)])
 c.bounded(deficits,S0)
 # Pairwise greater-than comparator. Ties in the ranking are resolved by
 # increasing original A index. Full lex order is a valid A relabeling.
 GT={}
 def gt(x,y,z):
  key=(x,y,z)
  if key not in GT:GT[key]=c.any([c.AND(u,-v) for u,v in zip(H[x,z],H[y,z])])
  return GT[key]
 for x in range(A-1):
  y=x+1;pre=c.T
  for z in range(M if lex else 1):
   c.add(-pre,-gt(y,x,z));pre=c.AND(pre,-gt(x,y,z))
 if mode=='plain':return c,X
 # Compute rank thresholds: rank r_z(x) counts rows higher in the total order.
 # No rank permutation variables or pairwise position channels are required.
 Rank={}
 for z in range(M):
  for x in range(A):
   Rank[x,z]=[c.T]*x+[c.F]*(A-1-x) if z==0 else c.sum([[gt(y,x,z) if y>x else -gt(x,y,z)] for y in range(A) if y!=x],A-1)
 # Unary regret cost for resource with selection indicator l, rank weight W,
 # cutoff q. Exactly max(W-q,0) if selected, max(q-W,0) otherwise.
 costs=[]
 def regret(l,W,q,maxw):
  costs.append([c.OR(c.AND(l,c.u(W,q+k)),c.AND(-l,-c.u(W,q-k+1))) for k in range(1,max(q,maxw-q)+1)])
 if mode=='literal':
  for z in range(M):
   for x in range(A):
    regret(cell(x,x,z),Rank[x,z],1,A-1)
    for y in range(x+1,A):regret(cell(x,y,z),c.merge(Rank[x,z],Rank[y,z],2*(A-1)),5,2*(A-1))
    for b in range(M):
     if g[b][z]:regret(cell(x,A+b,z),Rank[x,z],g[b][z],A-1)
 else:
  E={};Y={};diags=[];off=[]
  for z in range(M):
   for r in range(A):
    for s in range(r,A):
     l=c.new();E[z,r,s]=l
     (diags if r==s else off).append([l]);w=r if r==s else r+s;q=1 if r==s else 5
     if w!=q:costs.append([l if w>q else -l]*abs(w-q))
   for b in range(M):
    if not g[b][z]:continue
    for r in range(A):
     l=c.new();Y[z,b,r]=l;q=g[b][z]
     if r!=q:costs.append([l if r>q else -l]*abs(r-q))
    c.exactly([[Y[z,b,r]] for r in range(A)],q)
   # kth threshold in sorted position r is true exactly when >r rows
   # attain threshold k.  This makes rank profile constraints literal.
   D={k:c.sum([[c.u(H[x,z],k)] for x in range(A)],A) for k in range(1,caps[z]+1)}
   for r in range(A):
    L=[[E[z,min(r,s),max(r,s)]] for s in range(A)]+[[Y[z,b,r]] for b in range(M) if g[b][z]]
    T=c.sum(L,caps[z]+1);c.add(-c.u(T,caps[z]+1))
    for k in range(1,caps[z]+1):c.iff(c.u(T,k),c.u(D[k],r+1))
    if coupled:
     for x in range(A):
      # Rank r iff Rank>=r and not Rank>=r+1.
      p=c.AND(c.u(Rank[x,z],r),-c.u(Rank[x,z],r+1))
      for b in range(M):
       if g[b][z]:
        u=Y[z,b,r];v=cell(x,A+b,z);c.add(-p,-u,v);c.add(-p,u,-v)
  c.exactly(diags,A);c.exactly(off,A*(A-1)//2)
 # Sum regret + sum of all pair deficits is exactly S0. This includes
 # the information lost when these two bounds are imposed separately.
 c.exactly(costs+deficits,S0)
 return c,X

if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('index',type=int,choices=MASKS);p.add_argument('cnf',type=Path);p.add_argument('--mode',choices=['literal','profile','plain'],default='literal');p.add_argument('--no-lex',action='store_true');p.add_argument('--uncoupled',action='store_true');a=p.parse_args();c,X=encode(a.index,a.mode,not a.no_lex,not a.uncoupled);c.write(a.cnf);print(a.index,a.mode,c.n,len(c.clauses),hashlib.sha256(a.cnf.read_bytes()).hexdigest(),flush=True)
