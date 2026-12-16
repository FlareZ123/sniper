#!/usr/bin/env python3
"""Regenerate exact NN_k hitting-set CNF. Run with n k goal output.cnf.
Deletion variables are positive. All matchings use distinct endpoints and
strictly increasing left/right endpoint orders. The LRAT checker is separate.
"""
import itertools as it
import sys
def patterns(k):
 for L in it.combinations(range(2*k),k):
  R=tuple(sorted(set(range(2*k))-set(L)))
  if all(l<r for l,r in zip(L,R)):yield tuple(zip(L,R))
class CNF:
 def __init__(self,n):self.n=n;self.c=[]
 def var(self):self.n+=1;return self.n
 def add(self,*c):self.c.append(c)
 def atmost(self,x,k):
  # s[i,j] means >=j true among x[:i]. Only forward implications
  # are needed: a (k+1)th true literal contradicts the last clause.
  # Conversely the actual truncated prefix counts extend any <=k assignment.
  if k<0:self.add();return
  if k==0:
   for a in x:self.add(-a)
   return
  old=[]
  for a in x:
   new=[self.var() for _ in range(min(k,len(old)+1))]
   self.add(-a,new[0])
   for j,b in enumerate(old):
    self.add(-b,new[j])
    if j+1<len(new):self.add(-a,-b,new[j+1])
    else:self.add(-a,-b)
   old=new
 def write(self,path):
  with open(path,'w') as f:
   f.write(f'p cnf {self.n} {len(self.c)}\n')
   for c in self.c:f.write(' '.join(map(str,c))+' 0\n')
def make(n,k,goal):
 assert n>=2*k and goal>=0
 E=list(it.combinations(range(1,n+1),2));ids={e:i+1 for i,e in enumerate(E)}
 F=CNF(len(E));P=list(patterns(k));c=0
 for v in it.combinations(range(1,n+1),2*k):
  for pat in P:F.add(*(ids[v[a],v[b]] for a,b in pat));c+=1
 F.atmost(list(ids.values()),len(E)-goal)
 return F,c
if __name__=='__main__':
 n,k,g=map(int,sys.argv[1:4]);F,c=make(n,k,g);F.write(sys.argv[4])
 print(n,k,g,F.n,len(F.c),c)
