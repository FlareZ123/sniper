#!/usr/bin/env python3
"""Replay compact complete continuous-shift trees.
All graph energies, orientation branches, interval splits and dual bounds are
checked exactly. SciPy only proposes weights unless --certificate is supplied.
Run without -O. Optional partition checks disjoint leaf-index congruence classes.
"""
from fractions import Fraction as F
from pathlib import Path
from collections import Counter
from graph_pool import pool,orient,energy
from midpoint98 import MidBox
import argparse,base64,hashlib,json,zlib


class Model:
 def __init__(self,TARGET):
  G=pool();assert all(g[0]==(0,0) and g[-1]==(1,0) and energy(g)<=1 for g in G)
  self.anchor=G[0];self.arrays=[orient(g) for g in G[1:]];self.target=TARGET;self.M=2*TARGET;self.D=4*TARGET-1
  assert self.anchor==tuple(sorted((1-x,y) for x,y in self.anchor))
  assert len(self.arrays[0])==2 and self.arrays[0][0]==tuple(sorted((1-x,y) for x,y in self.arrays[0][1]))
 def restrict(self,A):
  L=max([F(0)]+[a for g,o,a,b in A]);R=min([F(0)]+[b for g,o,a,b in A])
  if L-R>self.D:return None
  ans=tuple((g,o,max(a,L-self.D),min(b,R+self.D)) for g,o,a,b in A)
  if any(a>b for g,o,a,b in ans):return None
  return ans
 def children(self,A,kind,p):
  if kind=='split':
   assert type(p) is int and 0<=p<len(A);g,o,a,b=A[p];assert a<b;m=(a+b)/2
   return [A[:p]+((g,o,a,m),)+A[p+1:],A[:p]+((g,o,m,b),)+A[p+1:]]
  assert kind=='add' and type(p) is int and 0<=p<len(self.arrays) and p not in {g for g,o,a,b in A}
  lo=max([F(0)]+[a for g,o,a,b in A])-self.D;hi=min([F(0)]+[b for g,o,a,b in A])+self.D;assert lo<=hi
  if not A:assert p==0;return [((0,0,lo,hi),)]
  return [A+((p,o,lo,hi),) for o in range(len(self.arrays[p]))]

def verify(data,part=0,parts=1,cert=None):
 TARGET=F(data['target']);assert 0<=part<parts and F(1,4)<TARGET<F(1,2) and F(data['norm'])==TARGET
 raw=zlib.decompress(base64.b64decode(data['tree'],validate=True));assert len(raw)==data['nodes'] and hashlib.sha256(raw).hexdigest()==data['sha256']
 T={}
 if cert:
  for line in open(cert):
   p,r=json.loads(line);assert p not in T;T[p]=r
 m=Model(TARGET);stack=[('',())];n=leaves=checked=depth=0;low=F(4);kinds=Counter()
 for token in raw:
  assert stack;path,A=stack.pop();A=m.restrict(A);depth=max(depth,len(path));n+=1;rec=T.pop(path) if cert else None
  if A is None:
   assert token==63 and (rec is None or rec==['empty']);kinds['empty']+=1;continue
  if token==0:
   assert A and (rec is None or rec[0]=='mid');kinds['mid']+=1;idx=leaves;leaves+=1
   if idx%parts!=part:continue
   b=MidBox(m,A)
   if rec is None:
    r,lb,w=b.solve();assert lb is not None,(path,r.fun,lb)
   else:w=rec[1]
   lb=b.dual(w)-2*b.rad*b.H;assert lb>=TARGET,(path,lb);low=min(low,lb);checked+=1
  else:
   assert token!=63;kind,p=('add',token-64) if token>=64 else ('split',token-1)
   assert rec is None or rec==[kind,p];kinds[kind]+=1
   stack.extend(reversed([(path+str(i),a) for i,a in enumerate(m.children(A,kind,p))]))
 assert not stack and not T and n==data['nodes'] and leaves==data['leaves'] and checked==(leaves+parts-1-part)//parts
 print('EXACT SKELETON PASS',f'partition {part}/{parts}',n,'nodes',leaves,'leaves',checked,'checked',depth,'depth','minimum',low,float(low),'kinds',dict(kinds),flush=True)
 return checked,low

if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('fixture',nargs='?',default=str(Path(__file__).with_name('global3615_skeleton.json')));p.add_argument('--certificate');p.add_argument('--part',type=int,default=0);p.add_argument('--parts',type=int,default=1);a=p.parse_args();verify(json.loads(Path(a.fixture).read_text()),a.part,a.parts,a.certificate)
