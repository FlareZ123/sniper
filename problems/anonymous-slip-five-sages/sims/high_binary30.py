#!/usr/bin/env python3
"""Exact binary completion of high-multiplicity zero-type packing projection."""
from itertools import combinations, product, permutations
from pathlib import Path
import sys
P=list(permutations(range(5)))
W=[tuple(((-1,)+p+(-1,))[i:i+3]) for p in P for i in range(5)]
V=sorted(set(W)); vi={v:i for i,v in enumerate(V)}
SV=[set(vi[v] for v in W[5*s:5*s+5]) for s in range(120)]
VS=[[s for s in range(120) if v in SV[s]] for v in range(100)]
E=[(a,b) for a in range(120) for b in range(a) if SV[a]&SV[b]]
assert len(E)==1260 and len(V)==100 and all(len(s)==6 for s in VS)
class CNF:
 def __init__(self):self.n=0;self.cl=[]
 def var(self):self.n+=1;return self.n
 def add(self,*a):
  if any(x is True for x in a):return
  a=tuple(dict.fromkeys(x for x in a if x is not False))
  if any(-x in a for x in a):return
  self.cl.append(a)
 def one(self,x):
  self.add(*x)
  for a,b in combinations(x,2):self.add(-a,-b)
 def count(self,X,k,guard=None):
  G=[] if guard is None else [-guard]
  for w in combinations(X,k+1):self.add(*G,*(-x for x in w))
  for w in combinations(X,len(X)-k+1):self.add(*G,*w)
 def atmost(self,x,k):
  if k>=len(x):return
  if k<0:self.add();return
  if not k:
   for v in x:self.add(-v)
   return
  # Forward unary counter; root kth threshold forbidden. Every assignment
  # with <=k true inputs extends by the actual prefix counts.
  A=[]
  for v in x:
   B=[self.var() for _ in range(min(k+1,len(A)+1))]
   self.add(-v,B[0])
   for j,a in enumerate(A):
    self.add(-a,B[j])
    if j+1<len(B):self.add(-a,-v,B[j+1])
   A=B
  self.add(-A[k])
 def write(self,path):
  with open(path,'w') as f:
   print('p cnf',self.n,len(self.cl),file=f)
   for c in self.cl:print(*c,0,file=f)

def cases(path):
 for l in open(path):
  x=l.split();o,k,a,m,mb=map(int,x[:5]);P=tuple(map(int,x[5].strip(',').split(',')));H=frozenset(map(int,x[6].strip(',').split(',')))
  assert len(P)==k and len(H)==m
  yield o,k,a,m,mb,P,H

def cnf(case, path, use_pack=True):
 o,k,a,m,mb,P,H=case;PS=set(P);C=set().union(*(SV[s] for s in P));assert len(C)==5*k and not C&H
 f=CNF();X={v:f.var() for v in range(100) if v not in H}
 h=[len(s&H) for s in SV];S=[sorted(X[v] for v in s-H) for s in SV];Y=[[f.var() for _ in range(len(s)+1)] for s in S]
 for s in range(120):
  f.one(Y[s])
  for j,y in enumerate(Y[s]):f.count(S[s],j,y)
  if use_pack:
   if s in PS:f.add(Y[s][a])
   elif h[s]==0:f.add(-Y[s][a])
 for u,v in E:
  if h[u]!=h[v]:continue
  for x,y in zip(Y[u],Y[v]):f.add(-x,-y)
  A=sorted(set(S[u])-set(S[v]));B=sorted(set(S[v])-set(S[u]));assert len(A)==len(B)
  # Exact direct binary inequality, cancelling common views.
  for j in range(len(A)+1):
   for A1 in combinations(A,j):
    for B1 in combinations(B,j):f.add(*(x if x not in A1 else -x for x in A),*(x if x not in B1 else -x for x in B))
 # Local conditional Hall clauses for all-different count slots.
 for v,ss in enumerate(VS):
  for j in range(6):
   L=[s for s in ss if h[s]==j];n=5-j
   if not L:continue
   for b in ([2] if v in H else [0,1]):
    G=[] if b==2 else [X[v] if b==0 else -X[v]]
    allowed=list(range(n+1)) if b==2 else list(range(b,n+b))
    LL=L[:]
    if use_pack and j==0:
     LL=[s for s in LL if s not in PS]
     if a in allowed:allowed.remove(a)
    if len(LL)>len(allowed):f.add(*G);continue
    for s in LL:
     for x in range(n+1):
      if x not in allowed:f.add(*G,-Y[s][x])
    if LL:
     for w in combinations(allowed,len(allowed)-len(LL)+1):f.add(*G,*(Y[s][x] for s in LL for x in w))
 if use_pack:
  outside=sorted(X[v] for v in set(X)-C);f.count(outside,mb-a*k)
  md=100-m-mb
  for j in range(6):
   L=[s for s in range(120) if h[s]==j]
   for x in range(6-j):
    y=5-j-x;cap=20 # integer capacity below
    for u,z in [(j,m),(x,mb),(y,md)]:
     if u:cap=min(cap,z//u)
    if max(j,x,y)==5:cap=min(cap,12)
    f.atmost([Y[s][x] for s in L],cap)
 else:
  # b/d exchange is allowed when no pack or size constraint is fixed.
  f.add(-X[min(X)])
 f.write(path)
 return f.n,len(f.cl)
if __name__=='__main__':
 cs=list(cases(sys.argv[1]));i=int(sys.argv[2]);print(i,*cnf(cs[i],sys.argv[3],use_pack=('--no-pack' not in sys.argv)))
