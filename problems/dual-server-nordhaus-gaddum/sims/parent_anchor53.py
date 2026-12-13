#!/usr/bin/env python3
"""Combine prescribed-T residual constraints with actual parent complement seeds."""
from itertools import combinations
from restricted_sat53 import CNF as Restricted
import argparse
class CNF(Restricted):
 def parent(self,c,cutoff):
  m=self.order;self.u=m;self.X=tuple(range(m+1,m+c+1));self.order=m+c+1;self.c=c
  for i,j in combinations(range(self.order),2):
   if j<m:continue
   e=self.fresh();self.edges[i,j]=e
   if i==m:known=True
   elif j==m:known=False
   elif i<self.s:known=True
   else:known=None
   if known is not None:self.edgeknown[e]=known;self.add(e if known else -e)
  for v in range(self.s,m):self.add(*(-self.edge(v,x) for x in self.X))
  for i,j in combinations(self.X,2):
   v=tuple(range(self.s,m))+tuple(k for k in self.X if k not in (i,j))
   self.lex([self.edge(i,k) for k in v],[self.edge(j,k) for k in v])
  for v in range(self.order):
   if v==m:continue
   for h in range(2):
    q=c;flags=[]
    for u in range(self.order):
     if u==v:continue
     l=self.literal(self.edge(u,v)*(-1 if h else 1))
     if l==0:q-=1
     elif l is not None:flags.append((l,))
    self.atleast(flags,q,cutoff)
 def actual_exterior(self,a,cutoff):
  # Select all X, one red and the rest blue; omit u and serve all T.
  # For c=2 this covers both colors on X exactly modulo color exchange.
  m=self.u;z=a-1-self.c
  if z<0 or z>m:return
  for S in combinations(range(m),z):
   W=tuple(v for v in range(self.s,m) if v not in S)
   for k in range(z+1):
    for R in combinations(S,k):
     B=tuple(v for v in S if v not in R);RR=R+(self.X[0],);BB=B+self.X[1:];flags=[];q=1
     for v in W:
      x=self.miss(0,v,RR);y=self.miss(0,v,BB)
      if x==0 or y==0:q-=1
      elif x is not None or y is not None:flags.append((x,y))
     self.atleast(flags,q,cutoff)

def main():
 p=argparse.ArgumentParser();p.add_argument('m',type=int);p.add_argument('s',type=int);p.add_argument('d',type=int);p.add_argument('a',type=int);p.add_argument('b',type=int);p.add_argument('c',type=int);p.add_argument('inside',type=int);p.add_argument('out');p.add_argument('--gsmall',type=int,default=0);p.add_argument('--extra',type=int,default=0);p.add_argument('--counter',type=int,default=40);args=p.parse_args()
 f=CNF(args.m,args.s,args.d,args.inside);f.canonical();f.degrees(args.counter);f.common(args.b-args.c-2);f.thresholdT(args.a-1,3,args.extra,args.counter)
 if args.c>=2:f.exterior(args.a-1-args.c,3,args.extra,args.counter)
 f.parent(args.c,args.counter);f.threshold(1,args.b,3,args.extra,args.counter,False)
 if args.c>=2:f.actual_exterior(args.a,args.counter)
 if args.gsmall:f.threshold(0,args.a,args.gsmall,0,args.counter,False)
 f.write(args.out);print('variables',f.n,'clauses',len(f.clauses))
if __name__=='__main__':main()
