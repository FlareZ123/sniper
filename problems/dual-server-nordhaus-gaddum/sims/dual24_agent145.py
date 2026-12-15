#!/usr/bin/env python3
"""Independent exact arithmetic for the order-24 triple-common dual-server theorem.
No external modules, optimizer, or graph census. Mathematical interpretation:
../im-results/order24-global-agent145.md. All comparisons are rational/integer.
"""
from functools import lru_cache as cache
from math import comb
from fractions import Fraction as Q

def C(n,k):return comb(n,k) if 0<=k<=n else 0

def miss(n,k,h):return Q(C(n-h,k),C(n,k))

def both_miss(n,k,h):
 return miss(n,k//2,h)+miss(n,(k+1)//2,h)-miss(n,k,h)

def sample(n,d,l,k):
 return k+(n-1-d)*both_miss(d,k,l)+((d-k)*both_miss(d-1,k,l) if k<d else 0)

def global_sample(n,d,k):return k+(n-k)*both_miss(n-1,k,d)

def union(x,p,q,D):
 return Q(C(D,p),C(x,p))+Q(C(D,q),C(x,q))-Q(C(D,p+q),C(x,p+q))

@cache(None)
def lower(M,x,b,o,h,d,l,g):
 # M white candidates, x white deficits of the color with h existing seeds,
 # o opposite seeds; gamma(H)>=g. D = largest closed coverage of x.
 for D in range(1,x+1):
  ok=True
  for k in range(1,min(x,max(g-1,2))+1):
   z=max(d if k==1 else l if k==2 else 0,g-k)-o
   if z>0 and (M-x)*C(D,k)+x*C(D-1,k)<z*C(x,k):ok=False;break
  if not ok:continue
  # Also include up to h existing same-color seeds in the common-set test.
  for k in range(2,max(g-1,2)+1):
   z=max(l if k==2 else 0,g-k)-o
   if z<=0:continue
   for a in range(1,min(h,k-1)+1):
    p=k-a
    if p<=x and (M-x)*C(D,p)<z*C(x,p):ok=False;break
   if not ok:break
  if not ok:continue
  # H coloring of two disjoint defect subsets, with a extra old seeds,
  # one per color; o opposite G seeds are allowed as exceptions.
  for a in range(min(h,2)+1):
   for k in range(2,min(x,b-o-a-1)+1):
    z=b-o-a-k
    for p in range(1,k//2+1):
     q=k-p
     bound=(M-x)*union(x,p,q,D)
     if x>k:
      if a==0:bound+=(x-k)*union(x-1,p,q,D-1)
      elif a==1:bound+=(x-k)*Q(C(D-1,q),C(x-1,q))
     if bound<z:ok=False;break
    if not ok:break
   if not ok:break
  if ok:return D
 return x+1 # impossible state

@cache(None)
def advance(M,x,b,o,h,d,l,g):
 out=0
 for j in range(1,min(M,x)+1):
  z=lower(M,j,b,o,h,d,l,g)
  if z<=j:out=max(out,j-z)
 return out

@cache(None)
def cost(n,b,r,s,x,y,d,l,g):
 M=n-r-s;x=min(x,M);y=min(y,M)
 if (r,x)>(s,y):return cost(n,b,s,r,y,x,d,l,g)
 if not x and not y:return 0
 if M<=1:return M
 z=min(M,x+y)
 if x:z=min(z,1+cost(n,b,r+1,s,advance(M,x,b,s,r,d,l,g),min(y,M-1),d,l,g))
 if y:z=min(z,1+cost(n,b,r,s+1,min(x,M-1),advance(M,y,b,r,s,d,l,g),d,l,g))
 return z

def degree_path(M,x,c,steps):
 a=[x]
 for _ in range(steps):
  x=max(0,x-(x*min(c,M)+M-1)//M);M-=1;a.append(x)
 return a

def verify():
 # All sampling-only rows and the d>=11 global threshold.
 rows=[(4,3,4),(5,3,5),(6,3,6),(7,3,7),
       (5,4,4),(6,4,6),(7,4,6),(8,4,6),(9,4,8),(10,5,6)]
 for d,l,k in rows:
  z=sample(24,d,l,k);assert z<10;print('sample',d,l,k,z)
 z=global_sample(24,11,8);assert z<10;print('global minimum degree >=11',z)
 # Degree-only greedy paths, including the Fano structural branch.
 for M,x,c,K in [(21,16,6,6),(20,14,7,5),(20,12,6,5)]:
  path=degree_path(M,x,c,K);assert path[-1]==0;print('degree path',M,c,path)
 # Distinct pair traces at degree 5/6: exact all-cap repair paths.
 M,x=21,13;a=[x]
 for h in range(1,7):
  x=advance(M,x,7,2,h,5,2,4);M-=1;a.append(x)
 assert x==0;print('low degree pair path',a)
 # d10,l4: choose disjoint red 2 and blue 3 from the 10-neighborhood.
 d,l,r,s=10,4,2,3;M=24-r-s
 def ex(k):
  return (23-d)*miss(d,k,l)+(d-r-s)*miss(d-1,k,l)
 X,Y=ex(r),ex(s)
 assert (X,Y)==(Q(103,18),Q(58,21))
 a,b=Q(1,10),Q(3,20)
 z=a*X+b*Y;assert z==Q(1243,1260)<1
 failed=[]
 for x in range(M+1):
  for y in range(M+1):
   if cost(24,7,r,s,x,y,d,l,4)>4:
    assert a*x+b*y>=1,(x,y)
    failed.append((x,y))
 front=[(x,y) for x,y in failed if not any((u,v)!=(x,y) and u<=x and v<=y for u,v in failed)]
 assert front==[(1,12),(2,11),(3,6),(4,4),(6,3),(7,2),(11,1)],front
 print('degree 10 pair-common 4:',len(failed),'failure states; frontier',front,'score',z)
 # Exact split-count identities used by the Fano classification.
 assert C(8,4)//2==35 and C(5,1)==5
 assert 13*5+2<70 and 14*5+1==71 and 15*5==75
 assert sum(C(3,2) for _ in range(7))==C(7,2)==21
 print('PASS independent order-24 arithmetic')

if __name__=='__main__':verify()
