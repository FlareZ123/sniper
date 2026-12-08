#!/usr/bin/env python3
"""Independent geometric mass for progression-core partners. q odd prime (q=5 default).
P2-compatible splitting spaces B correspond to length-six Z off the standard
conic, no rational support and no conic containing Z. Counts punctual ideals
and subtracts conic incidences, correcting the multiple-conic line locus.
"""
from itertools import product
from math import comb
from collections import Counter
from functools import lru_cache
import sys
q=int(sys.argv[1]) if len(sys.argv)>1 else 5
assert q in (3,5,7,11)
D=(2,3,4,6)
def closed_counts(vals):
 a={}
 for i in range(1,7):
  k=vals(i)-sum(j*a[j] for j in range(1,i) if i%j==0)
  assert k%i==0
  a[i]=k//i
 return {d:a[d] for d in D}
def proj(n):
 for i in range(n):
  for v in product(range(q),repeat=i):yield (*v,1,*([0]*(n-i-1)))
def trim(a):
 a=list(a)
 while a and a[-1]==0:a.pop()
 return tuple(a)
def rem(a,b):
 a=list(a);b=trim(b)
 while len(a)>=len(b):
  t=a[-1]*pow(b[-1],-1,q)%q;sh=len(a)-len(b)
  for i,v in enumerate(b):a[sh+i]=(a[sh+i]-t*v)%q
  a=list(trim(a))
 return tuple(a)
irrs={}
for d in range(1,5):
 irrs[d]=[]
 for v in product(range(q),repeat=d):
  f=(*v,1)
  if all(rem(f,g) for k in range(1,d//2+1) for g in irrs[k]):irrs[d].append(f)
@lru_cache(None)
def removed(f):
 f=trim(f);assert f
 return {d:sum(not rem(f,g) for g in irrs[d]) if len(f)>d else 0 for d in (2,3,4)} | {6:0}
def Z_count(n,kind):
 a,b,c,d=(n[i] for i in D)
 if kind=='surface':u2=q*q+1;u3=q*q*(q*q+1)+1;v2=q**3+1
 elif kind=='double':u2=q*q+1;u3=q*q+1;v2=q**3+1
 else:u2=u3=v2=1
 return d+c*a+comb(b,2)+b*v2+comb(a,3)+a*(a-1)*u2+a*u3
N=closed_counts(lambda n:q**(2*n));T=Z_count(N,'surface')
base={
 'smooth':closed_counts(lambda n:q**n+1),
 'split':closed_counts(lambda n:2*q**n+1),
 'nonsplit':closed_counts(lambda n:2*q**n+1 if n%2==0 else 1),
 'double':closed_counts(lambda n:q**n+1),
}
pts=list(proj(3))
def rank(a):
 a=[list(r) for r in a];r=0
 for j in range(len(a[0])):
  i=next((i for i in range(r,len(a)) if a[i][j]),None)
  if i is None:continue
  a[r],a[i]=a[i],a[r];s=pow(a[r][j],-1,q);a[r]=[v*s%q for v in a[r]]
  for i in range(r+1,len(a)):
   s=a[i][j];a[i]=[(u-s*v)%q for u,v in zip(a[i],a[r])]
  r+=1
 return r
I=0;counts=Counter();sums=Counter();distribution=Counter()
for a,b,c,d,e,f in proj(6):
 rest=(a,b,(c+d)%q,e,f)
 if not any(rest):counts['fixed']+=1;continue
 r=rank(((2*a%q,b,c),(b,2*d%q,e),(c,e,2*f%q)))
 if r==3:kind='smooth'
 elif r==1:kind='double'
 else:
  k=sum((a*x*x+b*x*y+c*x*z+d*y*y+e*y*z+f*z*z)%q==0 for x,y,z in pts)
  assert k in (1,2*q+1);kind='split' if k==2*q+1 else 'nonsplit'
 n={d:base[kind][d]-removed(rest)[d] for d in D}
 assert min(n.values())>=0
 z=Z_count(n,kind);I+=z;counts[kind]+=1;sums[kind]+=z
 distribution[(kind,removed(rest)[2],removed(rest)[3],removed(rest)[4])]+=1
S=0
for u,v,w in proj(3):
 n={d:base['smooth'][d]-removed((u,v,w))[d] for d in D};S+=Z_count(n,'smooth')
answer=T-I+(q*q+q)*S
print('q',q,'closed points P2 minus conic',N,'surface total',T)
print('conics',dict(counts),'incidences',dict(sums),'I',I,'line schemes',S)
print('mass',answer,'splitting total',q**12)
print('restriction types',sorted(distribution.items()))
if q==5:assert answer==67851450
