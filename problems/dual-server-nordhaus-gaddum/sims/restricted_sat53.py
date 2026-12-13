#!/usr/bin/env python3
"""Necessary clauses for common-neighbor property into a prescribed T.

Labels 0..s-1 belong to T, remaining labels outside. Vertex 0 (in) or s
(out) realizes minimum T-degree d. Its T-neighbors are last d T labels
other than itself. Its other edges are unknown. All T-degree >=d.
Threshold a means every valid coloring selecting a T vertex costs >=a.
"""
from itertools import combinations
from functools import lru_cache
from anchor_card53 import CNF as Base
import argparse
class CNF(Base):
 def __init__(self,m,s,d,inside):
  self.order=m;self.s=s;self.d=d;self.interval=False;self.anchor=0 if inside else s
  self.edges={e:i+1 for i,e in enumerate(combinations(range(m),2))};self.n=len(self.edges);self.clauses=[]
  avail=[i for i in range(s) if i!=self.anchor];neighbors=set(avail[-d:]) if d else set()
  self.edgeknown={self.edge(self.anchor,i):i in neighbors for i in avail}
  for v,x in self.edgeknown.items():self.add(v if x else -v)
  self.groups=[tuple(i for i in range(s) if i!=self.anchor and i not in neighbors),tuple(sorted(neighbors)),tuple(i for i in range(s,m) if i!=self.anchor)]
 def canonical(self):
  for G in self.groups:
   for i,j in combinations(G,2):
    v=[k for k in range(self.order) if k not in (i,j,self.anchor)]
    self.lex([self.edge(i,k) for k in v],[self.edge(j,k) for k in v])
 def degrees(self,cutoff):
  for v in range(self.order):
   if v==self.anchor:continue
   q=self.d;flags=[]
   for u in range(self.s):
    if u==v:continue
    l=self.literal(self.edge(u,v))
    if l==0:q-=1
    elif l is not None:flags.append((l,))
   self.atleast(flags,q,cutoff)
 def common(self,t):
  for S in combinations(range(self.order),t):
   flags=[self.miss(1,v,S) for v in range(self.s) if v not in S]
   if 0 not in flags:self.add(*(v for v in flags if v is not None))
 def thresholdT(self,a,small,extra,cutoff):
  n=self.order
  for z in range(max(2,a-1-extra),a):
   for S in combinations(range(n),z):
    if S[0]>=self.s:continue
    W=tuple(v for v in range(n) if v not in S)
    for k in range(1,min(z//2,small)+1):
     for R in combinations(S,k):
      if 2*k==z and S[0] not in R:continue
      B=tuple(v for v in S if v not in R);q=a-z;flags=[]
      for v in W:
       x=self.miss(0,v,R);y=self.miss(0,v,B)
       if x==0 or y==0:q-=1
       elif x is not None or y is not None:flags.append((x,y))
      self.atleast(flags,q,cutoff)
 def exterior(self,B,small,extra,cutoff):
  # Select the deleted common neighborhood X bichromatically. All anchor
  # and T vertices are served. Only vertices outside T may need repair.
  n=self.order
  for z in range(max(0,B-extra),B+1):
   for S in combinations(range(n),z):
    W=tuple(v for v in range(self.s,n) if v not in S)
    for k in range(min(z//2,small)+1):
     for R in combinations(S,k):
      if 2*k==z and z and S[0] not in R:continue
      C=tuple(v for v in S if v not in R);q=B+1-z;flags=[]
      for v in W:
       x=self.miss(0,v,R);y=self.miss(0,v,C)
       if x==0 or y==0:q-=1
       elif x is not None or y is not None:flags.append((x,y))
      self.atleast(flags,q,cutoff)

def main():
 p=argparse.ArgumentParser();p.add_argument('m',type=int);p.add_argument('s',type=int);p.add_argument('d',type=int);p.add_argument('t',type=int);p.add_argument('a',type=int);p.add_argument('inside',type=int);p.add_argument('out');p.add_argument('--exterior',type=int);p.add_argument('--small',type=int,default=3);p.add_argument('--extra',type=int,default=1);p.add_argument('--counter',type=int,default=40);args=p.parse_args()
 assert 1<=args.t<=args.d<args.s<=args.m and (args.inside or args.s<args.m)
 f=CNF(args.m,args.s,args.d,args.inside);f.canonical();f.degrees(args.counter);f.common(args.t);f.thresholdT(args.a,args.small,args.extra,args.counter);
 if args.exterior is not None:f.exterior(args.exterior,args.small,args.extra,args.counter)
 f.write(args.out);print('variables',f.n,'clauses',len(f.clauses))
if __name__=='__main__':main()
