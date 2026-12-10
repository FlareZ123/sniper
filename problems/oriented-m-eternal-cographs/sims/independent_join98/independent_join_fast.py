#!/usr/bin/env python3
"""Finite orientation-type game with incomparable two-A guards.
Exact for m>=4 with cap2, or a sound relaxation under fewer fat labels.
"""
from itertools import combinations,product
from collections import Counter

class Model:
 def __init__(self,b,arcs):
  self.b=b;self.types=(1<<b)-2;self.n=b+self.types
  n=self.n;Bmask=(1<<b)-1;Amask=(1<<self.types)-1
  self.Bmask=Bmask;self.Amask=Amask
  out=[0]*n
  for u,v in arcs:out[u]|=1<<v
  for t in range(1,self.types+1):
   a=b+t-1;out[a]=t
   for j in range(b):
    if not(t>>j&1):out[j]|=1<<a
  self.out=out
  self.states=[];self.info=[]
  for s in combinations(range(n),3):
   if s[0]>=b:continue
   if s[1]>=b:
    p,q=s[1]-b+1,s[2]-b+1
    if not(p&~q and q&~p):continue
   occ=sum(1<<v for v in s);dom=out[s[0]]|out[s[1]]|out[s[2]]
   if (occ|dom)&Bmask!=Bmask:continue
   req=occ>>b;allow=(occ|dom)>>b;fatforbid=req&~(dom>>b)
   self.states.append(s);self.info.append((req,allow,fatforbid,occ))
  idx={s:i for i,s in enumerate(self.states)}
  self.rows=[]
  for s in self.states:
   row=[0]*n
   for dst in product(*[[v]+[w for w in range(n) if out[v]>>w&1] for v in s]):
    if len(set(dst))!=3:continue
    j=idx.get(tuple(sorted(dst)))
    if j is None:continue
    for u,v in zip(s,dst):
     # B attack if occupied in target; A attack requires incoming B guard.
     if v<b or u<b:row[v]|=1<<j
   self.rows.append(row)
  self.init_cache={}
 def initial(self,support):
  if support not in self.init_cache:
   self.init_cache[support]=sum(1<<i for i,(req,allow,ff,occ) in enumerate(self.info) if req&~support==0 and support&~allow==0)
  return self.init_cache[support]
 def solve(self,support,fat=0,certificate=False):
  assert fat&~support==0
  alive=self.initial(support)
  if fat:
   alive=sum(1<<i for i in bits(alive) if self.info[i][2]&fat==0)
  init=alive;rounds=0;ranks={}
  while True:
   remove=0
   for i in bits(alive):
    occ=self.info[i][3]
    att=((support<<self.b)|self.Bmask)&~occ | (fat<<self.b)
    for v in bits(att):
     if not self.rows[i][v]&alive:
      remove|=1<<i
      if certificate:ranks[i]=(rounds,v)
      break
   if not remove:break
   alive^=remove;rounds+=1
  if certificate:
   for i,(r,v) in ranks.items():
    assert all(j in ranks and ranks[j][0]<r for j in bits(self.rows[i][v]&init))
  return alive,init.bit_count(),rounds
 def decode(self,alive):return [self.states[i] for i in bits(alive)]

def bits(n):
 while n:
  low=n&-n;yield low.bit_length()-1;n^=low

def min_patterns(b):
 n=(1<<b)-2
 for s in range(1,1<<n):
  if s.bit_count()>=4:yield s,0
  else:
   for i in bits(s):yield s,1<<i

def masks(s):return tuple(i+1 for i in bits(s))

def classify(b,arcs):
 M=Model(b,arcs);wins=[];counts=Counter();states=0;mx=0
 for s,f in min_patterns(b):
  w,n,r=M.solve(s,f,certificate=True);states+=n;mx=max(mx,n);counts[r]+=1
  if w:wins.append((s,f,w))
 print('arcs',arcs,'model states',len(M.states),'cases',sum(counts.values()),'initial states',states,'max',mx,'depths',sorted(counts.items()),'wins',len(wins),flush=True)
 for s,f,w in wins[:20]:print('support',masks(s),'fat',masks(f),'states',M.decode(w),flush=True)
 return M,wins

if __name__=='__main__':
 for arcs in [[(0,1)],[(0,1),(1,2)],[(1,0),(1,2)],[(0,1),(2,1)],[(0,1),(1,2),(2,0)],[(0,1),(0,2),(1,2)],[(0,1),(2,3)]]:
  classify(4,arcs)
