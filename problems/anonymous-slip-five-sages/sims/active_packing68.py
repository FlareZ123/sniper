#!/usr/bin/env python3
"""Pure and zero-type packing constraints when one sage uses a fixed slip.
Sage 0 contributes no active slip. Pure mode is exact for induced packings
with active-view closure; zero mode is necessary for any valid full rule.
"""
from itertools import permutations, combinations, product
from pathlib import Path
from collections import Counter
import argparse
P=list(permutations(range(5)))
V=[tuple((-1 if j==0 else p[j-1],p[j],-1 if j==4 else p[j+1]) for j in range(5)) for p in P]
views=sorted(set(sum(V,())))
I={v:i for i,v in enumerate(views) if v[1]}
A=[tuple(v for v in x if v[1]) for x in V]
O={v:[s for s,p in enumerate(V) if v in p] for v in views}
C=sorted(set(tuple(sorted(pair)) for ss in O.values() for pair in combinations(ss,2)))
class CNF:
 def __init__(self): self.n=0;self.cl=[]
 def var(self):self.n+=1;return self.n
 def add(self,*a):
  if any(x is True for x in a):return
  a=tuple(dict.fromkeys(x for x in a if x is not False))
  if any(-l in a for l in a):return
  self.cl.append(a)
 def one(self,x):
  self.add(*x)
  for a,b in combinations(x,2):self.add(-a,-b)
 def neg(self,x):return not x if isinstance(x,bool) else -x
 def at_least(self,x,k):
  if k<=0:return
  if k>len(x):self.add();return
  # Direct equivalence to the unary prefix counter.
  old=[True]+[False]*k
  for i,t in enumerate(x,1):
   new=[True]+[False]*k
   for j in range(1,min(i,k)+1):
    z=self.var();a,b=old[j],old[j-1];new[j]=z
    self.add(self.neg(a),z);self.add(self.neg(b),-t,z)
    self.add(-z,a,b);self.add(-z,a,t)
   old=new
  self.add(old[k])
 def write(self,path):
  with open(path,'w') as f:
   f.write(f'p cnf {self.n} {len(self.cl)}\n');f.writelines(' '.join(map(str,c))+' 0\n' for c in self.cl)

def pure(k,anchor=None):
 q=CNF();X={v:q.var() for v in I};Y=[q.var() for s in P]
 for s,U in enumerate(A):
  for v in U:q.add(-Y[s],X[v])
  q.add(Y[s],*(-X[v] for v in U))
 # Restrict X to the covered union. Every induced packing has this assignment.
 for v in I:q.add(-X[v],*(Y[s] for s in O[v]))
 for s,t in C:q.add(-Y[s],-Y[t])
 if anchor is not None:q.add(Y[anchor])
 q.at_least(Y,k);return q,X,Y

def zero(k,a,anchor=None,purecap=None):
 # 0/1 active colors; 2 omitted. Exact histogram t=(a,4-a,0).
 q=CNF();X={v:tuple(q.var() for _ in range(3)) for v in I};Y=[]
 for x in X.values():q.one(x)
 for s,U in enumerate(A):
  ys=[q.var() for _ in range(5)];Y.append(ys)
  for a0,y in enumerate(ys):
   for W in combinations(U,a0):
    q.add(y,*(-X[v][0] for v in W),*(-X[v][1] for v in U if v not in W))
   for v in U:q.add(-y,-X[v][2])
   # exact a0 count if y true, using both directions of cardinality.
   if a0<4:
    for W in combinations(U,a0+1):q.add(-y,*(-X[v][0] for v in W))
   if a0>0:
    for W in combinations(U,5-a0):q.add(-y,*(-X[v][1] for v in W))
  for y,z in combinations(ys,2):q.add(-y,-z)
 # If all views of a seat avoid 2 then it has one of the five types.
 # This follows from the color-assignment implications, so no further clause needed.
 for s,t in C:
  for j in range(5):q.add(-Y[s][j],-Y[t][j])
 Z=[ys[a] for ys in Y]
 # Require colors 0 and 1 only on union of selected class: any valid rule
 # restricts its coloring to that union, recoloring all other views to 2.
 for v in I:q.add(X[v][2],*(Z[s] for s in O[v]))
 if purecap is not None:
  for j in (0,4):q.at_least([-ys[j] for ys in Y],120-purecap)
 if anchor is not None:q.add(Z[anchor])
 q.at_least(Z,k);return q,X,Z

def main():
 p=argparse.ArgumentParser();p.add_argument('k',type=int);p.add_argument('out');p.add_argument('--split',type=int);p.add_argument('--anchor',type=int,choices=(0,1,2));p.add_argument('--purecap',type=int);p.add_argument('--model');a=p.parse_args()
 anchor=None if a.anchor is None else P.index(tuple(list(range(1,5))[:a.anchor]+[0]+list(range(1,5))[a.anchor:]))
 q,X,Y=pure(a.k,anchor) if a.split is None else zero(a.k,a.split,anchor,a.purecap);q.write(a.out);print(q.n,len(q.cl),'anchor',anchor,flush=True)
 if a.model:
  s=set(int(v) for l in Path(a.model).read_text().splitlines() if l.startswith('v ') for v in l.split()[1:] if int(v)>0)
  picked=[i for i,y in enumerate(Y) if y in s]
  cov=set(v for i in picked for v in A[i]);assert all(not(i in picked and j in picked) for i,j in C)
  if a.split is None:assert [i for i,U in enumerate(A) if set(U)<=cov]==picked
  else:
   col={v:next(c for c,x in enumerate(X[v]) if x in s) for v in X}
   H=[tuple(sorted(col[v] for v in U)) for U in A]
   assert all(H[i]!=H[j] or 2 in H[i] for i,j in C)
   assert picked==[i for i,h in enumerate(H) if h.count(0)==a.split and 2 not in h]
  print('VERIFIED',len(picked),'seats',','.join(map(str,picked)))
if __name__=='__main__':main()
