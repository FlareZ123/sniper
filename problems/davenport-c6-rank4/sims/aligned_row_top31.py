"""Exact good-top product obstruction for mutually aligned 333 and 331/322."""
from itertools import product
from collections import defaultdict
from functools import lru_cache

def dec(i):return tuple((i//5**k)%5 for k in (3,2,1,0))
def add(a,b):return tuple((x+y)%5 for x,y in zip(a,b))
@lru_cache(None)
def pol(v,n):
 p={(0,0,0,0):1}
 for i in range(n):p=times(p,{tuple(int(j==k) for j in range(4)):x for k,x in enumerate(v) if x})
 return p

def times(p,q):
 out=defaultdict(int)
 for a,x in p.items():
  for b,y in q.items():
   c=tuple(i+j for i,j in zip(a,b))
   if max(c)<5:out[c]=(out[c]+x*y)%5
 return {a:x for a,x in out.items() if x}

def products(v,mu,k):
 out=[]
 for r in product(*(range(n+1) for n in mu)):
  if sum(r)!=k:continue
  p={(0,0,0,0):1}
  for x,n in zip(v,r):p=times(p,pol(x,n))
  out.append(p)
 return out

def check(g,h,ks):
 # Linear system for a functional taking value 1 on each product.
 basis={}
 for p in g:
  for q in h:
   pq=times(p,q)
   for s in ks:
    x=times(pq,s);x[(-1,-1,-1,-1)]=1
    while True:
     keys=[k for k in x if k[0]>=0 and x[k]]
     if not keys:
      if x.get((-1,-1,-1,-1),0):return False
      break
     k=min(keys); c=x[k]
     if k not in basis:
      basis[k]={a:b*pow(c,-1,5)%5 for a,b in x.items()};break
     for a,b in basis[k].items():x[a]=(x.get(a,0)-c*b)%5
 return True

# Joint good profiles for four same-row types, with common exterior baseline.
def consistent(ps):
 basis={}
 for x in ps:
  x=dict(x);x[(-1,-1,-1,-1)]=1
  while True:
   keys=[k for k in x if k[0]>=0 and x[k]]
   if not keys:
    if x.get((-1,-1,-1,-1),0):return False
    break
   k=min(keys);c=x[k]
   if k not in basis:
    basis[k]={a:b*pow(c,-1,5)%5 for a,b in x.items()};break
   for a,b in basis[k].items():x[a]=(x.get(a,0)-c*b)%5
 return True
for j,H in product((145,525),range(2)):
 gv=[(1,0,0,0),(0,1,0,0),(0,0,1,0)];hv=[(0,0,0,1),add((0,0,0,1),dec(45)),add((0,0,0,1),dec(j))];mu=(3,3,1)if H==0 else (3,2,2)
 g5=products(gv,(3,3,3),5);g4=products(gv,(3,3,3),4);h4=products(hv,mu,4);h3=products(hv,mu,3)
 P=[times(p,q)for p in g5 for q in h4];Q=[times(p,q)for p in g5 for q in h3]+[times(p,q)for p in g4 for q in h4]
 good=[]
 for i in range(1,625):
  z=dec(i)
  if sum(z[:3])%5==0 and z[3]:continue
  if consistent([times(p,pol(z,1))for p in P]+[times(p,pol(z,2))for p in Q]):good.append(i)
 assert not good
 print(j,H,len(good),good,flush=True)
