from timing_ideal17 import moves
from functools import lru_cache
from itertools import product
from collections import Counter,defaultdict
from math import factorial
import sys

@lru_cache(None)
def pairs(c):
 return tuple(((d,d2),j,b,b2,y) for d,j,b,z in moves(c)
             for d2,j2,b2,y in moves(z) if j==j2)

def prof(c):
 q=[];x=0
 for a in c:x=max(0,x+a-1);q.append(x)
 return q

def blocks(c):
 q=prof(c);a=None
 for i,v in enumerate(q):
  if v and a is None:a=i
  if not v and a is not None:
   assert (i-a+1)%2==0
   yield a,i
   a=None

@lru_cache(None)
def fibers(c):
 if not any(c):return {():1}
 ans=Counter()
 for d,j,b,b2,y in pairs(c):
  for w,k in fibers(y).items():ans[(d,)+w]+=k
 return ans

@lru_cache(None)
def count(c,w):
 if not w:return int(not any(c))
 return sum(count(y,w[1:]) for d,j,b,b2,y in pairs(c) if d==w[0])

def spine(c,w):
 n=len(c);p=sum(c)-prof(c)[-1];h=(p+1)//2
 initial=c;initialw=w
 charge=defaultdict(list);terminal={};children=[];splits=0;epairs=0
 while any(c) and prof(c)[-1]>0 and w:
  e=prof(c)[-1];E=[];I=[]
  for d,j,b,b2,y in pairs(c):
   if d==w[0] and count(y,w[1:]):
    (E if b>=n else I).append((d,j,b,b2,y))
  assert len(E)<=1
  for d,j,b,b2,y in I:
   B=next(B for B in blocks(c) if B[0]<=j<=B[1])
   children.append((c,w,j,y))
   if E:
    de,je,be,b2e,ye=E[0]
    charge[B].append((e,de,je,b2e))
   else:terminal[B]=1
  if not E:break
  d,j,b,b2,c=E[0];splits+=b2<n;epairs+=1;w=w[1:]
 e=prof(c)[-1] if c else 0;pf=sum(c)-e
 for B in set(charge)|set(terminal):
  a,b=B;z=(b-a+1)//2;K=len(charge[B]);I=terminal.get(B,0)
  assert K+I<=z,(initial,initialw,B,charge[B],e,I,z)
  assert B in set(blocks(c))
  if K and all(k[3]>=n for k in charge[B]):assert K<=z-1
  if any(k[3]<n for k in charge[B]):assert K+e<=z
 if e:
  assert len(children)<=h
  ub=len(children)*factorial(max(h-1,0))
 else:
  if splits:
   assert len(children)<h or h==0
   ub=len(children)*factorial(max(h-1,0))+factorial(pf//2)
  elif h:
   assert len(children)+sum(1 for _ in blocks(c))<=h
   ub=(len(children)+sum(1 for _ in blocks(c)))*factorial(h-1)
  else:ub=1
 assert count(initial,initialw)<=ub<=factorial(h),(initial,initialw,ub,count(initial,initialw),h)
 return len(children),splits,epairs

if __name__=='__main__':
 N=0;S=0;B=0
 for n in range(1,int(sys.argv[1]) + 1 if len(sys.argv)>1 else 10):
  for c in product((0,2),repeat=n):
   p=sum(c)-prof(c)[-1];h=(p+1)//2
   for w,k in fibers(c).items():
    assert k<=factorial(h)
    x,y,z=spine(c,w);N+=1;S+=y;B+=x
  print(n,N,S,B,flush=True)
  fibers.cache_clear();pairs.cache_clear();count.cache_clear();moves.cache_clear()
 for n in range(1,16):
  c=(2,)*n; z=c;w=[]
  for j in range((n-1)//2*2-1 if n%2 else n-1,0,-2):
   d,_,_,_,z=next(x for x in pairs(z) if x[1]==j);w.append(d)
  h=(n+1)//2;w += [(1,0)]*h
  assert count(c,tuple(w))==factorial(h)
 print('PASS sharp words through 15')
