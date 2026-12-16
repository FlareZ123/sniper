from itertools import combinations_with_replacement
from collections import Counter
from functools import lru_cache,reduce
from operator import xor
Elist=[(4,5,6,8),(4,5,8,10),(4,5,8,12),(4,5,8,14),(4,5,8,9),(4,5,6,7)]
@lru_cache(None)
def bitmasks(n):
 return [(1<<i, int.from_bytes(bytes(sum((1<<j) for j in range(8) if ((k*8+j)>>i)&1==0) for k in range((1<<n)//8)), 'little')) for i in range(n)]
@lru_cache(None)
def ball(n):
 return sum(1<<x for x in range(1<<n) if x.bit_count()<=4)
@lru_cache(None)
def translate(n,w):
 b=ball(n)
 for i,(sh,mask) in enumerate(bitmasks(n)):
  if (w>>i)&1: b=((b&mask)<<sh)|((b>>sh)&mask)
 return b
@lru_cache(None)
def covered(E,B):
 U=tuple(g for g in range(4,16) if g not in E)
 T=U+B;n=len(T)
 cv=0
 for w in range(16):
  x=sum(((w&g).bit_count()%2)<<j for j,g in enumerate(T));cv|=translate(n,x)
 return cv
@lru_cache(None)
def evenmask(n):return sum(1<<x for x in range(1<<n) if x.bit_count()%2==0)
def covers(E,B,even=False):
 n=8+len(B);cv=covered(E,B)
 if even:return cv&evenmask(n)==evenmask(n)
 return cv==(1<<(1<<n))-1
if __name__=='__main__':
 for E in Elist:
  print('E',E,flush=True)
  prev=[()]
  for k in range(1,7):
   safe=[]; full=[]
   for P in prev:
    for v in range(P[-1] if P else 0,16):
     B=P+(v,)
     if k>1 and not all(covers(E,B[:i]+B[i+1:]) for i in range(k) if i==0 or B[i]!=B[i-1]):continue
     if covers(E,B):safe.append(B)
     if not reduce(xor,E+B) and covers(E,B,True):full.append(B)
   print(k,'proper',len(safe),'full',len(full),'zero mults',Counter(b.count(0) for b in safe), 'full zero mults',Counter(b.count(0) for b in full),flush=True)
   if k>=3:print('full samples',full[:20],flush=True)
   prev=safe
