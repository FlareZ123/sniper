#!/usr/bin/env python3
"""Independent set-based checker for the no-internal-demand clean-arc certificate.
See the accompanying proof for the geometric meaning of the pruning rules.
Input is raw certificate bytes or base64-encoded gzip (extension .b64).
"""
from pathlib import Path
from itertools import product
import base64,gzip,sys

def require(c,msg):
 if not c:raise ValueError(msg)

class Checker:
 def __init__(self,data):
  self.data=data;self.pos=0;self.nodes=0;self.branches=0;self.leaves=0;self.roots=0;self.impossible_roots=0;self.depth=0
 def byte(self):
  require(self.pos<len(self.data),'truncated certificate')
  b=self.data[self.pos];self.pos+=1;return b
 def impossible(self,l,bases):
  if any(b<=l for b in bases):return True
  paired=set().union(*(r&l for r in self.X if len(r&l)==2))
  if any(d<=paired for d in self.D):return True
  def assigned(i):return self.A[i]<=l
  if self.s!=0 and assigned(self.s) and 1 in l:return True
  if self.t!=1 and assigned(self.t) and assigned(1):return True
  if any(assigned(i) and l&self.D[i] for i in range(2)):return True
  return False
 def adddep(self,lines,bases,t):
  require(t not in bases,'known basis cannot be a dependent triple')
  L=list(lines);z=t
  while True:
   for i,l in enumerate(L):
    if len(z&l)>=2:z=z|l;del L[i];break
   else:break
  if self.impossible(z,bases):return None
  L.append(z)
  for i in range(2):
   hit=any(self.A[i]<=l and bool(l&self.Y[i]) for l in L)
   common=bool(self.X[i]&self.Y[i]);blocked=0
   for l in L:
    if len(l&self.Y[i])<2:continue
    bad=bool(l&self.A[i]) or (common and bool(l&self.X[i])) or (bool(l&self.X[i]) and not self.D[i]<=l)
    if hit and self.D[i]<=l and bad:return None
    if bad:blocked+=1
   if blocked>=3:return None
  return tuple(L)
 def node(self,lines,bases,depth=0):
  self.nodes+=1;self.depth=max(self.depth,depth)
  head=self.byte();g,p=divmod(head,16)
  require(g in (1,2,3) and 1<=p<=3*g.bit_count(),'invalid node goal/length')
  S=list(self.X);test=[]
  for _ in range(p):
   i,j=divmod(self.byte(),16);a=self.byte();b=self.byte()
   require(0<=i<j<len(S) and a in S[i] and b in S[j],'invalid swap')
   S[i]=(S[i]-{a})|{b};S[j]=(S[j]-{b})|{a}
   for r in (S[i],S[j]):
    require(len(r)==3 and not any(r<=l for l in lines),'path violates forced line')
    test.append(r)
  for i in range(2):
   if g&(1<<i):require(S[i]==self.Y[i],'claimed goal not attained')
  visited=set();kids=0
  for t in test:
   if t in visited:continue
   visited.add(t)
   if t in bases:continue
   child=self.adddep(lines,bases,t)
   if child is not None:
    self.branches+=1;kids+=1;self.node(child,bases.copy(),depth+1)
   bases.add(t)
  if not kids:self.leaves+=1
 def root(self,s,t):
  self.roots+=1;self.s=s;self.t=t;k=max(5,s+1,t+1)
  self.X=[frozenset(range(3*i,3*i+3)) for i in range(k)]
  self.A=[frozenset((3*i,3*i+1)) for i in range(k)]
  self.D=[frozenset((6,9)),frozenset((0,12))]
  self.Y=[self.D[0]|{3*s+2},self.D[1]|{3*t+2}]
  lines=(frozenset((0,1,7,8,10,11)),frozenset((1,2,3,4,13,14)))
  bases=set(self.X+self.Y)
  if any(self.impossible(l,bases) for l in lines):
   require(self.byte()==254,'incorrect impossible root marker');self.impossible_roots+=1
  else:self.node(lines,bases)
 def check(self):
  for s,t in product(range(6),range(7)):
   if s!=t and (t<6 or s==5):self.root(s,t)
  require(self.pos==len(self.data),'unconsumed trailing bytes')
  require(self.nodes-self.branches==self.roots-self.impossible_roots,'tree count mismatch')
  print('PASS',f'roots={self.roots} impossible={self.impossible_roots} nodes={self.nodes} branches={self.branches} leaves={self.leaves} depth={self.depth} bytes={self.pos}')
if __name__=='__main__':
 p=Path(sys.argv[1]);data=p.read_bytes()
 if p.suffix=='.b64':data=gzip.decompress(base64.b64decode(data))
 Checker(data).check()
