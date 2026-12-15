#!/usr/bin/env python3
"""Search multiplicative dependencies among exact record-count PGFs.
Uses integer permutation-count recurrence; unique-factor peeling before exact
rational kernel on the remaining incidence matrix. No numeric factor tests.
"""
from collections import Counter, defaultdict
from functools import lru_cache
from math import factorial, gcd
import argparse, sympy as sp
from check import size, trees

def mul(a,b):
 c=[0]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  for j,y in enumerate(b):c[i+j]+=x*y
 return c

@lru_cache(None)
def pruned(t):
 c=Counter({None:1})
 for i,ch in enumerate(t):
  for u,v in pruned(ch).items():
   x=t[:i]+t[i+1:]+(() if u is None else (u,))
   c[tuple(sorted(x))]+=v
 return c

@lru_cache(None)
def counts(t):
 n=size(t); r=[0]*(n+1); d=factorial(n-1)
 for u,k in pruned(t).items():
  p=(1,) if u is None else counts(u)
  scale=d//factorial(len(p)-1)*k
  for i,v in enumerate(p):r[i+1]+=scale*v
 assert sum(r)==factorial(n)
 return tuple(r)

@lru_cache(None)
def factors(t):
 a=counts(t); g=gcd(*a); a=tuple(v//g for v in a)
 c,fs=sp.Poly.from_list(a[::-1],gens=sp.Symbol('z'),domain=sp.ZZ).factor_list()
 return Counter({tuple(int(i) for i in p.all_coeffs()):int(e) for p,e in fs})

def check_relation(ts,ker):
 from math import lcm
 d=lcm(*(x.q for x in ker)); v=[int(x*d) for x in ker]; g=gcd(*v);v=[x//g for x in v]
 a,b=(1,),(1,);na=nb=0
 for t,k in zip(ts,v):
  for i in range(abs(k)):
   if k>0:a=mul(a,counts(t));na+=size(t)
   elif k<0:b=mul(b,counts(t));nb+=size(t)
 sa=sum(a);sb=sum(b)
 assert na==nb and len(a)==len(b) and all(x*sb==y*sa for x,y in zip(a,b))
 return na,[(t,k) for t,k in zip(ts,v) if k]

def main():
 pa=argparse.ArgumentParser();pa.add_argument('--n',type=int,default=13);args=pa.parse_args()
 fs={};inv=defaultdict(set)
 for n in range(1,args.n+1):
  for t in trees(n):
   p=factors(t);fs[t]=p
   for q in p:inv[q].add(t)
  alive=set(fs); users={q:len(ts) for q,ts in inv.items()};stack=[q for q,c in users.items() if c==1]
  while stack:
   q=stack.pop()
   if users[q]!=1:continue
   t=next(t for t in inv[q] if t in alive);alive.remove(t)
   for f in fs[t]:
    users[f]-=1
    if users[f]==1:stack.append(f)
  ts=sorted(alive);qs=sorted(q for q,v in users.items() if v)
  print('n',n,'trees',len(fs),'factors',len(inv),'surviving',len(ts),'rows',len(qs),flush=True)
  if ts:
   m=sp.Matrix([[fs[t].get(q,0) for t in ts] for q in qs]);ks=m.nullspace()
   print('  nullity',len(ks),flush=True)
   if ks:
    for k in ks[:10]:print('  EXACT COLLISION',check_relation(ts,k),flush=True)
    break
if __name__=='__main__':main()
