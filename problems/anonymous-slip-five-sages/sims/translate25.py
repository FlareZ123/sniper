#!/usr/bin/env python3
"""Exact histogram sum channels with shared marked-star translations."""
from replay25 import CNF as Base,MARKS,WI,word,transform_rows
from geometry107 import P,V,SV,VS,TV,FF,ACT,COL,PR,permutations,combinations,product,census
import numpy as np
import argparse
from pathlib import Path

def H(n):return [(a,b,n-a-b) for a in range(n+1) for b in range(n-a+1)]
def plus(a,b):return tuple(x+y for x,y in zip(a,b))
def count(w):return tuple(w.count(c) for c in range(3))
class CNF(Base):
 def channel(self,vs,known):
  free=[v for v in vs if v not in known];base=count([known[v] for v in vs if v in known]);D={plus(base,h):self.var() for h in H(len(free))};self.one(list(D.values()))
  for w in product(range(3),repeat=len(free)):
   self.add(*[-self.x(v,c) for v,c in zip(free,w)],D[plus(base,count(w))])
  # Reverse support: the histogram forces a possible count of each color.
  for h,z in D.items():
   for c in range(3):
    n=h[c]-base[c];x=[self.x(v,c) for v in free];self.exactsmall(x,n,z)
  return D
 def exactsmall(self,x,k,z):
  for s in combinations(x,k+1):self.add(-z,*(-a for a in s))
  for s in combinations(x,len(x)-k+1):self.add(-z,*s)
 def build(self,orbit,mode='translate'):
  for v in V:self.one([self.var() for c in range(3)])
  known={v:(orbit//3**i)%3 for v,i in zip(WI,range(len(WI)-1,-1,-1))}
  for v,c in known.items():self.add(self.x(v,c))
  marked={s:m for m in MARKS for s in VS[m]};assert len(marked)==12
  EP={};starE={m:{h:self.var() for h in H(2)} for m in MARKS};starT={m:{h:self.var() for h in H(3)} for m in MARKS}
  for m in MARKS:
   self.one(list(starE[m].values()));self.one(list(starT[m].values()))
   for h,e in starE[m].items():
    for c in range(3):self.add(-e,-self.x(m,c),starT[m][plus(h,count([c]))])
   for h,t in starT[m].items():
    for e,g in starE[m].items():
     d=tuple(x-y for x,y in zip(h,e));self.add(-t,-g,*([self.x(m,d.index(1))] if sorted(d)==[0,0,1] else []))
  for s,w in enumerate(SV):
   a,b=w[0],w[4]
   if s in marked:D=starE[marked[s]]
   else:D={h:self.var() for h in H(2)};self.one(list(D.values()))
   EP[s]=D
   for c,d in product(range(3),repeat=2):self.add(-self.x(a,c),-self.x(b,d),D[count([c,d])])
   for h,e in D.items():
    for c in range(3):self.exactsmall([self.x(a,c),self.x(b,c)],h[c],e)
  for m in TV:
   if m not in MARKS:
    for h in H(2):self.add(*(-EP[s][h] for s in VS[m]))
  Z={};Qs={}
  for s,w in enumerate(SV):
   if s in marked:
    m=marked[s];other=[v for v in w[1:4] if v!=m];assert all(v in known for v in other);r=count([known[v] for v in other]);Z[s]={plus(h,r):t for h,t in starT[m].items()};Qs[s]={plus(r,count([c])):self.x(m,c) for c in range(3)}
   else:
    Q=self.channel(w[1:4],known);Qs[s]=Q;D={plus(e,h):None for e in EP[s] for h in Q};D={h:self.var() for h in sorted(D)};self.one(list(D.values()));Z[s]=D
    for e,a in EP[s].items():
     for h,b in Q.items():self.add(-a,-b,D[plus(e,h)])
    if mode!='forward':
     for z,c in D.items():
      for e,a in EP[s].items():
       h=tuple(x-y for x,y in zip(z,e));self.add(-c,-a,*([Q[h]] if h in Q else []))
      for h,b in Q.items():
       e=tuple(x-y for x,y in zip(z,h));self.add(-c,-b,*([EP[s][e]] if e in EP[s] else []))
  for a,b in FF:
   for h in sorted(Z[a].keys()&Z[b].keys()):self.add(-Z[a][h],-Z[b][h])
  if mode=='hybrid':
   for A,B in PR:
    if len(A)==3:self.neqhist(A,B)
  self.Z=Z;self.Q=Qs;self.EP=EP
  return self

def main():
 p=argparse.ArgumentParser();p.add_argument('orbit',type=int);p.add_argument('out');p.add_argument('--mode',choices=['translate','forward','hybrid'],default='translate');a=p.parse_args();q=CNF().build(a.orbit,a.mode);q.write(a.out);print(a.orbit,a.mode,q.n,len(q.cl),flush=True)
if __name__=='__main__':main()
