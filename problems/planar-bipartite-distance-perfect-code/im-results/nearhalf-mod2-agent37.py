"""Exact GF(2) local-law rank and forbidden three-pole tests for near-half states.
No external dependencies. All rank tests use Python integer bitsets.
"""
from itertools import product, permutations, combinations
from math import comb
from collections import Counter


def local(h):
 return [(0,0,0)]+[p for r in range(1,h+1) for p in sorted(set(permutations((r,-r,-r))))]


def mate(h,x):return (h-x+h)%(2*h+1)-h


def law_rank(h,k):
 b=2*h+1;D=b**k;L=local(h);basis={}
 def vec(x):return sum((a+h)*b**i for i,a in enumerate(x))
 def add(w):
  while w:
   i=w.bit_length()-1
   if i in basis:w^=basis[i]
   else:basis[i]=w;break
 for rr in product(L,repeat=k):
  vs=list(zip(*rr));u=0;v=0
  for x in vs:
   u^=1<<vec(x);v^=1<<vec(tuple(mate(h,a) for a in x))
  add(u);add(v)
 return D-len(basis)


def basis_mask(h,k,x):
 """Values of all unary/pair grid potentials on one cell, packed as bits."""
 U=tuple(abs(a) for a in x);S=[i for i,a in enumerate(x) if a<0]
 def pot(v):
  z=0
  for i,a in enumerate(v):
   if a:z^=1<<(i*h+a-1)
  for n,(i,j) in enumerate(combinations(range(k),2)):
   a,b=v[i],v[j]
   if a and b:z^=1<<(k*h+n*h*h+(a-1)*h+b-1)
  return z
 z=0
 for i in S:
  V=list(U);V[i]-=1;z^=pot(U)^pot(V)
 return z


def check_local(h,k):
 L=local(h);F={x:basis_mask(h,k,x) for x in product(range(-h,h+1),repeat=k)};n=0
 for rr in product(L,repeat=k):
  vs=list(zip(*rr));a=b=0
  for x in vs:a^=F[x];b^=F[tuple(mate(h,t) for t in x)]
  assert a==b==0,(h,k,rr,a,b)
  n+=1
 return n


def compatible(h,a,b):
 """Real spectral compatibility from Agent 21 theorem 2."""
 def neg(x):
  if min(x)>=0:return None
  j=next(i for i,v in enumerate(x) if v>=0);return j,x[j],-min(x)
 x,y=neg(a),neg(b)
 if x is None and y is None:return sum(a)==sum(b) and any(i==j for i,j in zip(a,b))
 if x is None:a,b,x,y=b,a,y,x
 j,p,r=x;d=p-r
 if y is None:
  z=[0,0,0] if d>=0 else [h,h,h];z[j]=d if d>=0 else h+d+1;return tuple(z)==b
 k,q,s=y
 return d==q-s and (j==k or d in (0,-1) or r==s)


def check_pairs(h):
 R=list(product(range(h+1),repeat=3))+sorted({p for r in range(1,h+1) for q in range(h+1) for p in permutations((q,-r,-r))});F={x:basis_mask(h,2,x) for x in product(range(-h,h+1),repeat=2)};tested=excluded=0
 for a,b in combinations(R,2):
  if not compatible(h,a,b):continue
  val=0
  for x in zip(a,b):val^=F[x]
  forbidden=(min(a)<0 and min(b)<0 and max(a)+min(a) not in (0,-1)
             and next(i for i,v in enumerate(a) if v>=0)!=next(i for i,v in enumerate(b) if v>=0))
  assert bool(val)==forbidden,(h,a,b,val,forbidden)
  tested+=1;excluded+=forbidden
 return tested,excluded

if __name__=='__main__':
 total=0
 for h,k in [(h,k) for k,maxh in ((1,12),(2,10),(3,5),(4,3),(5,2)) for h in range(1,maxh+1)]:
  got=law_rank(h,k);want=k*h+comb(k,2)*h*h
  assert got==want,(h,k,got,want)
  n=check_local(h,k);total+=n
  print('rank',h,k,got,'local tuples',n,flush=True)
 stats=[check_pairs(h) for h in range(1,13)]
 print('total local tuples',total,'pair tests',sum(x for x,y in stats),'new exclusions',sum(y for x,y in stats),flush=True)
 print('h2 pair tests/exclusions',stats[1],flush=True)
