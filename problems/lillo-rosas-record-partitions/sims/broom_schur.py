#!/usr/bin/env python3
"""Exact Schur expansion of a path of k vertices ending in m leaves."""
from collections import Counter
from functools import lru_cache
from math import comb
from schur import partitions

@lru_cache(None)
def add(mu):
 return tuple(mu[:i]+(mu[i]+1,)+mu[i+1:] for i in range(len(mu)) if i==0 or mu[i-1]>mu[i])+(mu+(1,),)

def p1(a):
 b=Counter()
 for mu,v in a.items():
  if v:
   for nu in add(mu):b[nu]+=v
 return b

@lru_cache(None)
def p_times_h(a,b):
 # Add a border strip of size a to the row b. If b=0 this is p_a.
 # Any connected border strip off a row must have mu_3<=1, and if
 # there are cells both in top-row extension and below, mu_2=b+1;
 # otherwise a disconnected strip or a 2x2 appears. For mu with top
 # row exactly b, lower part must be a hook. We generate the possibilities.
 out=Counter(); n=a+b
 out[(n,)]+=1
 if b==0:
  for l in range(1,a):out[(a-l,)+(1,)*l]+=(-1)**l
 else:
  # no extension of first row: lower cells form hook (x,1^l)
  for x in range(1,min(b,a)+1):
   l=a-x;out[(b,x)+(1,)*l]+=(-1)**l
  # first row extends, lower row must reach b+1, no 2x2 overlap.
  for l in range(a):
   x=a-b-1-l
   if x>=1 and b+x>=b+1:
    out[(b+x,b+1)+(1,)*l]+=(-1)**(l+1)
 return dict(out)

def S(k,m):
 c=Counter()
 for r in range(1,k+1):c.update(p_times_h(m+r,k-r))
 return c

def main():
 import argparse
 pa=argparse.ArgumentParser();pa.add_argument('--n',type=int,default=30);pa.add_argument('--k',type=int,default=12);a=pa.parse_args()
 for k in range(1,a.k+1):
  c=S(k,0); assert c[(k,)]==k and all(v==0 for p,v in c.items() if p!=(k,))
  good=[];obs=[]
  for m in range(1,a.n-k+1):
   c=p1(c); w=comb(k+m-1,m)
   for mu,v in S(k,m).items():c[mu]+=w*v
   bad=[(v,mu) for mu,v in c.items() if v<0]
   if not bad:good.append(m)
   elif m<=10:obs.append((m,min(bad)[1]))
  print('k',k,'positive m',good,'small witnesses',obs,flush=True)
if __name__=='__main__':main()
