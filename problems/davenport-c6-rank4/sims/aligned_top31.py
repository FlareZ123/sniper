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

for j,H in product((145,525),range(2)):
 g=products([(1,0,0,0),(0,1,0,0),(0,0,1,0)],(3,3,3),5)
 h=products([(0,0,0,1),add((0,0,0,1),dec(45)),add((0,0,0,1),dec(j))],(3,3,1)if H==0 else (3,2,2),4)
 good={z for z in range(1,625) if check(g,h,[pol(dec(z),1)])}
 bad=set(range(1,625))-good
 assert bad=={z for z in range(1,625) if sum(dec(z)[:3])%5==0 and dec(z)[3]!=0}
 print(j,H,"excluded",len(bad),"survive",len(good),flush=True)
