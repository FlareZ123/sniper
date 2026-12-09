from itertools import combinations
from functools import lru_cache
from math import comb
from random import Random
import sys
rng=Random(1234567)

@lru_cache(None)
def matchings(n,k):
 if k==0:return [(0,1)]
 pairs=list(combinations(range(n),2)); mon={sum(1<<i for i in c):j for j,c in enumerate(combinations(range(n),k))}
 def rec(av,k):
  if not k:yield [];return
  if len(av)<2*k:return
  u=av[0]
  if len(av)>2*k:yield from rec(av[1:],k)
  for i,v in enumerate(av[1:]):
   for m in rec(av[1:i+1]+av[i+2:],k-1):yield [(u,v)]+m
 ans=[]
 for m in rec(tuple(range(n)),k):
  U=sum((1<<x)|(1<<y) for x,y in m)
  coeff=[0]
  for x,y in m:coeff=[i|(1<<z) for i in coeff for z in [x,y]]
  ans.append((U,sum(1<<mon[i] for i in coeff)))
 return ans

def rankadd(bases,row):
 while row:
  i=row.bit_length()-1
  if i not in bases:bases[i]=row;return 1
  row^=bases[i]
 return 0

def graded(a,r,ns,j):
 b=a+2*r;m=a-2*j;d=r+j
 Ma=matchings(a,j);Mb=matchings(b,d)
 da=comb(a,j)-comb(a,j-1) if j else 1
 db=comb(b,d)-comb(b,d-1) if d else 1
 target=da*db
 # independently compress each coordinate into row basis via reduced echelon
 def coords(ms):
  bases={};out=[]
  for used,p in ms:
   x=p;c=0
   while x:
    i=x.bit_length()-1
    if i not in bases:
     # Store original residual as new coordinate
     bases[i]=(x,1<<len(bases));c^=bases[i][1];break
    z,t=bases[i];x^=z;c^=t
   out.append((used,c))
  return out
 Ma=coords(Ma);Mb=coords(Mb)
 @lru_cache(None)
 def allowed(S,T):
  if not S:return True
  i=(S&-S).bit_length()-1
  y=ns[i]&T
  while y:
   x=y&-y;y-=x
   if allowed(S^(1<<i),T^x):return True
  return False
 bases={};fullA=(1<<a)-1;fullB=(1<<b)-1
 for usedA,p in Ma:
  for usedB,q in Mb:
   if not allowed(fullA^usedA,fullB^usedB):continue
   row=0;z=p
   while z:
    bit=z&-z;z-=bit;row^=q<<((bit.bit_length()-1)*db)
   rankadd(bases,row)
   if len(bases)==target:return target,target
 return len(bases),target

def hall(ns,r):
 n=len(ns);N=[0]*(1<<n)
 for i in range(1,1<<n):
  bit=i&-i;N[i]=N[i^bit]|ns[bit.bit_length()-1]
  if N[i].bit_count()<i.bit_count()+r:return False
 return True

def random_minimal(a,r):
 b=a+2*r
 ns=[(1<<b)-1]*a
 edges=[(u,v) for u in range(a) for v in range(b)];rng.shuffle(edges)
 for u,v in edges:
  ns[u]^=1<<v
  if not hall(ns,r):ns[u]^=1<<v
 return ns

if __name__=='__main__':
 for a,r in [(3,1),(4,1),(5,1),(3,2),(4,2),(5,2),(6,1),(5,3),(7,1)]:
  for i in range(40):
   ns=random_minimal(a,r)
   for j in range(0,a//2+1):
    g,t=graded(a,r,ns,j)
    if g!=t:
     print('FAIL',a,r,j,ns,g,t,flush=True);sys.exit()
  print('PASS',a,r,flush=True)
