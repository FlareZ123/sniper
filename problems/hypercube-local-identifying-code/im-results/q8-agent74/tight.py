#!/usr/bin/env python3
"""Shared exact and upper-bound prefix-threshold CNF encoder for checked
one-parity relaxations. The experimental full-graph solver is not needed.
"""
import itertools as I, sys
P=[x for x in range(256) if x.bit_count()%2==0]; Q=[x for x in range(256) if x.bit_count()%2==1]
N={x:{x^(1<<i) for i in range(8)} for x in range(256)}
class CNF:
 def __init__(self,n):self.nv=n;self.cls=[]
 def fresh(self):self.nv+=1;return self.nv
 def add(self,*ls):self.cls.append(list(ls))
 def count(self,xs,k,exact=False):
  if k<0 or (exact and k>len(xs)):self.add();return
  if k>=len(xs):
   if exact:
    for x in xs:self.add(x)
   return
  if k==0:
   for x in xs:self.add(-x)
   return
  # Prefix thresholds (positive implications always; reverse if exact).
  prev=[]
  for x in xs:
   cur=[self.fresh() for _ in range(min(len(prev)+1,k+1))]
   self.add(-x,cur[0]);
   if prev:
    self.add(-prev[0],cur[0])
    if exact:self.add(-cur[0],prev[0],x)
   elif exact:self.add(-cur[0],x)
   for i in range(1,len(cur)):
    self.add(-x,-prev[i-1],cur[i]);
    if i<len(prev):
     self.add(-prev[i],cur[i])
     if exact:self.add(-cur[i],prev[i],x);self.add(-cur[i],prev[i],prev[i-1])
    elif exact:self.add(-cur[i],x);self.add(-cur[i],prev[i-1])
   prev=cur
  self.add(-prev[k]);
  if exact:self.add(prev[k-1])
 def atmost(self,xs,k):self.count(xs,k)
 def exactly(self,xs,k):self.count(xs,k,True)
 def output(self,path):
  with open(path,'w') as f:
   f.write(f'p cnf {self.nv} {len(self.cls)}\n');f.writelines(' '.join(map(str,c))+' 0\n' for c in self.cls)
# S fixed on even parity.
