#!/usr/bin/env python3
"""Exact necessary-and-sufficient K4,4/P3 CNF with all endpoints bijective.
Usage: python3 p3_perm_exact85.py out.cnf [--normalize]
The unnormalized formula has 4472 variables and 42824 clauses.
All geometric cuts follow from the accompanying proof; no middle-table symmetry.
"""
import itertools as I, sys
Q=range(8)
class CNF:
 def __init__(self):self.n=0;self.cl=[]
 def var(self):self.n+=1;return self.n
 def add(self,*l):self.cl.append(l)
 def one(self,v):self.add(*v);self.amo(v)
 def amo(self,v):
  for x,y in I.combinations(v,2):self.add(-x,-y)
 def write(self,p):
  self.cl=list(dict.fromkeys(tuple(sorted(c)) for c in self.cl))
  with open(p,'w') as f:
   print('p cnf',self.n,len(self.cl),file=f)
   for c in self.cl:print(*c,0,file=f)
  print('vars',self.n,'clauses',len(self.cl),flush=True)
def atmost(C,X,k):
 if k>=len(X):return
 if k<0:C.add();return
 if k==0:
  for x in X:C.add(-x)
  return
 s=[]
 for i,v in enumerate(X):
  row=[C.var() for _ in range(min(i+1,k))]
  C.add(-v,row[0])
  for j,w in enumerate(s):
   C.add(-w,row[j])
   if j+1<len(row):C.add(-v,-w,row[j+1])
   else:C.add(-v,-w)
  s=row
def equiv_or(C,z,xs):
 C.add(-z,*xs)
 for x in xs:C.add(z,-x)
def paircuts(C,E,G):
 for h,k in E:
  D=[x for x in Q if x not in (h,k)]
  H={};Clean={};Any={};waste=[]
  for s in (0,2):
   for b in D:
    xs=[]
    for a in D:
     if a==b:continue
     z=C.var();H[s,b,a]=z;xs.append(z);equiv_or(C,z,[G[s,h,b,a],G[s,k,b,a]])
    z=C.var();Any[s,b]=z;equiv_or(C,z,xs)
    t=C.var();Clean[s,b]=t
    for a,c in I.combinations(xs,2):C.add(-a,-c,t)
    for a in xs:C.add(-t,*[c for c in xs if c!=a])
    waste.extend([-z,-t])
   for a in D:C.add(*[H[s,b,a] for b in D if b!=a])
  atmost(C,waste,6)
  # Tight fibres force opposite rows clean.
  for s in (0,2):
   for a in D:
    B=[b for b in D if b!=a]
    for d in B:
     xs=[H[s,b,a] for b in B if b!=d]
     for b in B:
      if b!=d:C.add(*xs,Clean[2-s,b])
  for a,c in I.product(D,repeat=2):
   for B in I.combinations([b for b in D if b not in (a,c)],3):
    C.add(*[H[s,b,a if s==0 else c] for b in B for s in (0,2)])
def build(normalize=False):
 E=[(h,k) for h in range(4) for k in range(4,8)]
 C=CNF();G={}
 for s,h,b in I.product((0,2),Q,Q):
  if h==b:continue
  vs=[]
  for x in Q:
   if x not in (h,b):G[s,h,b,x]=C.var();vs.append(G[s,h,b,x])
  C.one(vs)
 # Exact middle elimination by choosing the whole active shore at each centre.
 for a,c in I.product(Q,repeat=2):
  H=[h for h in Q if h not in (a,c)]
  sel={b:C.var() for b in H}
  for h in H:
   for b,d in I.combinations([b for b in H if b!=h],2):
    C.add(-sel[b] if h<4 else sel[b],-sel[d] if h<4 else sel[d],G[0,h,b,a],G[2,h,b,c],G[0,h,d,a],G[2,h,d,c])
 paircuts(C,E,G)
 # Permutation constraints.
 for s,h,x in I.product((0,2),Q,Q):
  if h!=x:C.one([G[s,h,b,x] for b in Q if b not in (h,x)])
 for h,k in E:
  D=[b for b in Q if b not in (h,k)]
  for s in (0,2):
   for a,b in I.permutations(D,2):C.add(-G[s,h,b,a],-G[s,k,b,a])
  for a in D:C.amo([G[s,u,v,a] for s in (0,2) for u,v in ((h,k),(k,h))])
  # Waste centre belongs to each opposite tight zero set.
  for s in (0,2):
   t=2-s
   for u,v in ((h,k),(k,h)):
    for b in D:
     w=G[s,u,b,v]
     for z,y in ((h,k),(k,h)):
      for a in D:
       if a!=b:C.add(-w,-G[t,z,y,a],G[t,y,b,a])
  # Disjoint tight zero sets.
  for u,v in ((h,k),(k,h)):
   for z,y in ((h,k),(k,h)):
    for a,c in I.permutations(D,2):
     p=G[0,u,v,a];q=G[2,z,y,c]
     C.add(-p,-q,-G[0,v,c,a])
     C.add(-p,-q,-G[2,y,a,c])
     for b in D:
      if b not in (a,c):C.add(-p,-q,-G[0,v,b,a],-G[2,y,b,c])
 if normalize:C.add(G[0,0,1,4]) # optional A58 cross-flow normalization
 return C
if __name__=='__main__':build('--normalize' in sys.argv).write(sys.argv[1])
