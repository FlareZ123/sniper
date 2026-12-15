#!/usr/bin/env python3
"""Symbolic exact disjunction solver for A={0,1}, |B|=4, |C|=3,
D=F_p minus {e,f}. Variables s,e,f,z1,z2,z3, and affine constant.
All arithmetic exact over Q (fraction-free) or F_p. Generic elimination
records every exceptional prime at which a division/pruning could fail.
"""
from itertools import combinations
from math import gcd
from functools import reduce
from collections import Counter
import time
V=6
zero=(0,)*(V+1)
def var(i): return tuple(int(i==j) for j in range(V+1))
s,e,f,z1,z2,z3,one=map(var,range(V+1))
def add(a,b): return tuple(x+y for x,y in zip(a,b))
def neg(a): return tuple(-x for x in a)
def sub(a,b): return add(a,neg(b))
def mul(k,a): return tuple(k*x for x in a)
def list0(z):return [zero,z,sub(s,z),sub(s,mul(2,z)),sub(sub(s,z),e),sub(sub(s,z),f)]
def list1(z):return [one,z,sub(sub(s,z),mul(2,one)),sub(sub(s,mul(2,z)),one),sub(sub(sub(s,z),e),one),sub(sub(sub(s,z),f),one)]

class Solver:
 def __init__(self,p=0):
  self.p=p;self.ex=set();self.count=Counter();self.sols=[]
 def record(self,n):
  n=abs(n)
  q=2
  while q*q<=n:
   if n%q==0:
    self.ex.add(q)
    while n%q==0:n//=q
   q+=1
  if n>1:self.ex.add(n)
 def norm(self,r):
  if self.p:
   r=tuple(x%self.p for x in r)
   if any(r):r=mul(pow(next(x for x in r if x),-1,self.p),r);r=tuple(x%self.p for x in r)
   return r
  g=reduce(gcd,r,0)
  if g:
   self.record(g)
   r=tuple(x//g for x in r)
   if next(x for x in r if x)<0:r=neg(r)
  return r
 def reduce(self,r,base):
  if self.p:r=tuple(x%self.p for x in r)
  for i,b in base:
   if r[i]:
    if self.p:r=tuple((x-r[i]*y)%self.p for x,y in zip(r,b))
    else:
     self.record(b[i]);r=self.norm(sub(mul(b[i],r),mul(r[i],b)))
  return self.norm(r)
 def extend(self,base,r):
  # r reduced against base and normalized
  i=next((i for i in range(V) if r[i]),V)
  if i==V:
   if not self.p:self.record(r[V])
   return None
  if not self.p:self.record(r[i])
  # eliminate new pivot from all other rows, maintaining RREF
  out=[]
  for j,b in base:
   if b[i]:
    if self.p:b=tuple((x-b[i]*y)%self.p for x,y in zip(b,r))
    else:b=self.norm(sub(mul(r[i],b),mul(b[i],r)))
   out.append((j,b))
  out.append((i,r));return tuple(sorted(out))
 def search(self,base,cs,ds):
  self.count['nodes']+=1
  if any(self.reduce(d,base)==zero for d in ds):self.count['diseq']+=1;return
  # Each disjunction holds iff at least one of its rows is zero. Select the most constrained.
  best=None; remaining=[]
  for c in cs:
   rr={self.reduce(r,base) for r in c}
   if zero in rr:continue
   rr2=[]
   for r in rr:
    if not any(r[:V]):
     if not self.p:self.record(r[V])
     continue
    rr2.append(r)
   if not rr2:self.count['empty']+=1;return
   remaining.append(tuple(sorted(rr2)))
   if best is None or len(rr2)<len(best):best=remaining[-1]
  if best is None:
   self.count['leaves']+=1
   self.sols.append(base);return
  remaining.remove(best)
  for r in best:
   nb=self.extend(base,r)
   assert nb is not None
   self.search(nb,remaining,ds)
 def run(self):
  for B in combinations(list0(z1),4):
   cs=[]
   for z,lists in ((z1,[list1(z1)]),(z2,[list0(z2),list1(z2)]),(z3,[list0(z3),list1(z3)])):
    for L in lists:
     for b in B:cs.append(tuple(sub(b,c) for c in L))
   ds=[sub(e,f),sub(z1,z2),sub(z1,z3),sub(z2,z3)]+[sub(a,b) for a,b in combinations(B,2)]
   self.search((),cs,ds)
  print('p',self.p,'counts',self.count,'exceptional primes',sorted(self.ex),'first leaf',self.sols[:1],flush=True)
  return self
if __name__=='__main__':
 t=time.time()
 generic=Solver().run()
 assert generic.ex=={2,3,5,7,11,13}
 assert generic.count==Counter(nodes=5419,diseq=2633,empty=1074)
 for p in sorted(generic.ex):
  if p>=11:
   finite=Solver(p).run()
   assert not finite.sols
   assert finite.count=={11:Counter(nodes=5419,diseq=2638,empty=1069),13:Counter(nodes=5419,diseq=2633,empty=1074)}[p]
 print('PASS: all prime characteristics >= 11; seconds',time.time()-t)
