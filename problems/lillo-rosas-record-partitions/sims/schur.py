#!/usr/bin/env python3
"""Exact Schur coefficients using weighted peelings and Murnaghan-Nakayama."""
from collections import Counter
from functools import lru_cache
from math import factorial
from check import size, trees, parts
from factors import pruned

@lru_cache(None)
def joint(t):
 if t is None:return {():1}
 n=size(t); r=Counter(); d=factorial(n-1)
 for u,k in pruned(t).items():
  s=0 if u is None else size(u)
  for p,v in joint(u).items():r[tuple(sorted(p+(n-s,),reverse=True))]+=d//factorial(s)*k*v
 assert sum(r.values())==factorial(n)
 return dict(r)

@lru_cache(None)
def partitions(n):return tuple(tuple(reversed(p)) for p in parts(n))

@lru_cache(None)
def strips(mu,k):
 n=sum(mu);q=[]
 for nu in partitions(n-k):
  if len(nu)>len(mu) or any(x>y for x,y in zip(nu,mu)):continue
  rem={(i,j) for i,a in enumerate(mu) for j in range(nu[i] if i<len(nu) else 0,a)}
  if any((i+1,j) in rem and (i,j+1) in rem and (i+1,j+1) in rem for i,j in rem):continue
  hit={next(iter(rem))}; todo=list(hit)
  while todo:
   i,j=todo.pop()
   for v in [(i+1,j),(i-1,j),(i,j+1),(i,j-1)]:
    if v in rem and v not in hit:hit.add(v);todo.append(v)
  if hit!=rem:continue
  q.append((nu,(-1)**(len({i for i,j in rem})-1)))
 return tuple(q)

@lru_cache(None)
def char(mu,lam):
 if not lam:return int(not mu)
 return sum(s*char(nu,lam[1:]) for nu,s in strips(mu,lam[0]))

def coeff(t,mu):return sum(v*char(mu,p) for p,v in joint(t).items())

def main():
 import argparse
 pa=argparse.ArgumentParser();pa.add_argument('--n',type=int,default=10);a=pa.parse_args()
 for n in range(1,a.n+1):
  positive=[];obstructions=Counter()
  ps=partitions(n)
  for t in trees(n):
   cs=[coeff(t,mu) for mu in ps];bad=[mu for mu,c in zip(ps,cs) if c<0]
   if not bad:positive.append(t)
   else:obstructions.update(bad)
  print('n',n,'positive',len(positive),'of',len(trees(n)),flush=True)
  print('  shapes',positive,flush=True)
  print('  top obstructions',obstructions.most_common(5),flush=True)
if __name__=='__main__':main()
