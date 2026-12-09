#!/usr/bin/env python3
"""Four-radius exact-acceptance certificate. HiGHS is a candidate generator only."""
import certify_three_radius_agent75 as C
from functools import lru_cache
from itertools import product
from fractions import Fraction as F
from math import lcm
import time,json,sys
K=4;BETA=F(4,63)

def pathroots(n):return tuple(tuple(sorted(C.arm(j) for j in (i,n-1-i) if j)) for i in range((n+1)//2))
TYPES=tuple(t for s in range(1,6) for t in C.shapes(s))+sum((pathroots(n) for n in (6,7,9,11)),())
SIZES=tuple(map(C.size,TYPES));ZERO=(0,)*len(TYPES)
assert len(TYPES)==35 and len(set(TYPES))==35

def maxpairs(ps):
 out=[]
 for p in sorted(set(ps),key=lambda p:(-p[0].bit_count(),-p[1],p[0])):
  if not any((p[0]&q[0])==p[0] and p[1]<=q[1] for q in out):out.append(p)
 return tuple(out)

@lru_cache(None)
def local_all(t):
 d,dep=C.graph(t);n=len(d);full=(1<<n)-1
 ext=[sum(1<<j for j in range(n) if dep[j]<=p) for p in range(K)]
 us=[]
 for r in range(1,K):
  balls=maxpairs((sum(1<<j for j in range(n) if d[i][j]<=r),r-dep[i]) for i in range(n))
  maxspill=max(p[1] for p in balls)
  u=[((0,-99),)]
  while (full,maxspill) not in u[-1]:
   nxt=maxpairs((x|y,max(e,f)) for x,e in u[-1] for y,f in balls)
   assert nxt!=u[-1];u.append(nxt)
  us.append(u)
 out={(p,e):[] for p in range(K) for e in (-99,*range(K-1))}
 for a in product(*(range(len(u)) for u in us)):
  ps=us[0][a[0]]
  for i in range(1,len(a)):
   ps=maxpairs((x|y,max(e,f)) for x,e in ps for y,f in us[i][a[i]])
  for p,e in out:
   best=max(((x|ext[p]).bit_count() for x,f in ps if f>=e),default=-1)
   if best>=0:out[p,e].append((n-best,)+a)
 return {key:C.pareto(ps) for key,ps in out.items()}

@lru_cache(None)
def best(t,p,e,price):
 ps=local_all(t)[p,e]
 if not ps:return None
 return min(ps,key=lambda v:(sum(x*y for x,y in zip(v,price)),v))
def add(a,b):return tuple(x+y for x,y in zip(a,b))
def mul(n,a):return tuple(n*x for x in a)
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def unit(r):return tuple(int(i==r) for i in range(K))

@lru_cache(None)
def oracle(c,price):
 active=[i for i,n in enumerate(c) if n]
 l={(i,p):best(TYPES[i],p,-99,price) for i in active for p in range(K)}
 base=[]
 for p in range(K):
  v=(0,)*K
  for i in active:v=add(v,mul(c[i],l[i,p]))
  base.append(v)
 profiles=[add(base[p],unit(p)) for p in range(K)]
 for p in range(K-1):
  for i in active:
   without=add(base[p],mul(-1,l[i,p]))
   for q in range(max(1,p)):
    a=best(TYPES[i],q,p,price)
    if a is not None:profiles.append(add(add(without,a),unit(q)) if q else add(without,a))
   for q in range(1,p+1):
    a=best(TYPES[i],q,p,price)
    if a is None:continue
    for j in active:
     if j==i and c[i]<2:continue
     b=best(TYPES[j],p,q,price)
     if b is not None:profiles.append(add(add(add(without,mul(-1,l[j,p])),a),b))
 return min(profiles,key=lambda v:(dot(v,price),v))

def mass(c):return dot(c,SIZES)
def ge(a,b):return all(x>=y for x,y in zip(a,b))
def inc(c,i):return c[:i]+(c[i]+1,)+c[i+1:]
def norm(price):
 f=[F(float(x)).limit_denominator(100000) for x in price];D=lcm(*(x.denominator for x in f));return tuple(int(x*D) for x in f)
def exact_witness(c,m,w):
 target=BETA*m
 assert len(c)==len(TYPES) and all(type(x) is int and x>=0 for x in c)
 assert m in (mass(c),mass(c)+1)
 pp=[];weights=[]
 for price,n,d in w:
  price=tuple(price);assert len(price)==K and all(type(x) is int for x in price)
  p=oracle(c,price);assert len(p)==K and all(type(x) is int and x>=0 for x in p)
  pp.append(p);weights.append(F(n,d))
 assert pp and min(weights)>=0 and sum(weights)==1
 assert all(sum(p[i]*a for p,a in zip(pp,weights))<=target for i in range(K))
 return True

WIT={}
@lru_cache(None)
def test(c,m):
 import numpy as np
 from scipy.optimize import linprog
 target=BETA*m; pp={}
 def query(price):
  v=oracle(c,price)
  if v not in pp:pp[v]=price;return True
  return False
 for p in range(K):query(unit(p))
 query((1,)*K)
 for it in range(100):
  P=list(pp)
  res=linprog([0]*len(P)+[1],A_ub=np.c_[np.array(P).T,-np.ones(K)],b_ub=np.zeros(K),A_eq=[[1]*len(P)+[0]],b_eq=[1],bounds=[(0,None)]*(len(P)+1),method='highs')
  assert res.success
  if res.fun<=float(target)+1e-8:
   f=[F(float(x)).limit_denominator(100000) for x in res.x[:-1]]
   assert sum(f)==1 and min(f)>=0
   w=[(pp[p],a.numerator,a.denominator) for p,a in zip(P,f) if a]
   exact_witness(c,m,w)
   WIT[c,m]=w
   return True
  if not query(norm(-res.ineqlin.marginals)):return False
 raise RuntimeError('column generation limit')

def retained(c):
 return tuple(sorted(t for t,x in zip(TYPES,c) for _ in range(x))) in TYPES

def discover():
 G=[];I=[ZERO];layer={ZERO};tested=0
 for k in range(1,17):
  nxt={inc(c,i) for c in layer for i in range(len(c)) if not any(ge(inc(c,i),g) for g in G)}
  layer=set()
  for c in sorted(nxt):
   if any(ge(c,g) for g in G):continue
   tested+=1
   if test(c,mass(c)):G.append(c)
   else:layer.add(c);I.append(c)
  if not layer:break
 assert not layer and (len(G),len(I),tested)==(788,196,983)
 S=[c for c in I if retained(c)]
 assert len(S)==32
 for c in I:
  if c not in S:assert test(c,mass(c)+1),c
 for r in S:
  for g in G:
   c=add(r,g);assert test(c,mass(c)+1),(r,g)
 return G,I,S

def verify(G,I,S,W):
 assert len(G)==788 and len(I)==196 and len(S)==32
 assert len(set(G))==len(G) and len(set(I))==len(I)
 assert set(S)=={c for c in I if retained(c)}
 # Independent closure check: every one-branch extension of every irreducible
 # is either another irreducible or contains a certified removable group.
 IS=set(I);assert ZERO in IS
 for c in I:
  for j in range(len(TYPES)):
   e=inc(c,j);assert e in IS or any(ge(e,g) for g in G)
 for g in G:assert (g,mass(g)) in W
 for c in I:
  if c not in S:assert (c,mass(c)+1) in W
 M=[add(r,g) for r in S for g in G]
 assert len(M)==25216
 for c in M:assert (c,mass(c)+1) in W
 for c in G+I+M:
  assert mass(c)<=74
  assert sum(x for x,t in zip(c,TYPES) if max(C.graph(t)[1])>4)<=5
 for (c,m),w in W.items():exact_witness(c,m,w)
 print('PASS: 788 removable groups, 196 irreducibles, 32 exceptions, 25216 absorptions; '+str(len(W))+' exact witnesses; jobs <=75 vertices, <=11 radius-four repair balls')

if __name__=='__main__':
 if len(sys.argv)>1 and sys.argv[1]=='--verify':
  with open(sys.argv[2]) as f:D=json.load(f)
  G,I,S=[list(map(tuple,D[key])) for key in ('groups','irreducible','special')]
  W={(tuple(c),m):w for c,m,w in D['witnesses']}
  verify(G,I,S,W)
 else:
  G,I,S=discover();verify(G,I,S,WIT)
  if len(sys.argv)>1:
   with open(sys.argv[1],'w') as f:json.dump({'groups':G,'irreducible':I,'special':S,'witnesses':[(c,m,w) for (c,m),w in WIT.items()]},f,separators=(',',':'))
